// SPDX-License-Identifier: MIT
// Copyright (c) 2024-2026 Jannis Gerardis

import 'dart:async';

import 'package:disastron/features/chat/data/chat_runtime_gateway.dart';
import 'package:flutter_edge_ai/flutter_edge_ai.dart';

/// Stand-in for [InferenceChat] that records queries and replays a scripted
/// response stream. Implements [InferenceChat] directly so `@nonVirtual`
/// engine hooks on the real class do not block test doubles.
class FakeInferenceChat implements InferenceChat {
  FakeInferenceChat();

  /// Messages handed to [addQuery], in order.
  final List<Message> queries = <Message>[];

  /// Replayed by [generateChatResponseAsync].
  List<ModelResponse> scriptedResponses = <ModelResponse>[];

  /// When set, [generateChatResponseWithTools] invokes this then appends
  /// [scriptedResponsesAfterTool].
  Future<Map<String, dynamic>> Function(FunctionCallResponse call)?
  onToolCallScript;

  List<ModelResponse> scriptedResponsesAfterTool = <ModelResponse>[];

  bool closed = false;

  int clearHistoryCallCount = 0;

  List<Message>? lastClearHistoryReplay;

  @override
  List<Message> get fullHistory => List<Message>.unmodifiable(queries);

  @override
  Future<void> addQuery(Message message) async => queries.add(message);

  @override
  Stream<ModelResponse> generateChatResponseAsync() =>
      Stream<ModelResponse>.fromIterable(scriptedResponses);

  @override
  Stream<ModelResponse> generateChatResponseWithTools({
    required FutureOr<Map<String, dynamic>> Function(FunctionCallResponse call)
    onToolCall,
    int maxToolTurns = 8,
    bool Function()? isCancelled,
    void Function()? onMaxToolTurns,
  }) async* {
    for (final ModelResponse r in scriptedResponses) {
      if (r is FunctionCallResponse) {
        await onToolCall(r);
        yield* Stream<ModelResponse>.fromIterable(scriptedResponsesAfterTool);
        return;
      }
      yield r;
    }
    if (onToolCallScript != null) {
      const FunctionCallResponse synthetic = FunctionCallResponse(
        name: 'update_checklist',
        args: <String, dynamic>{
          'ops': <Map<String, dynamic>>[
            <String, dynamic>{'op': 'add', 'title': 'test'},
          ],
        },
      );
      await onToolCall(synthetic);
      yield* Stream<ModelResponse>.fromIterable(scriptedResponsesAfterTool);
    }
  }

  @override
  Future<void> clearHistory({List<Message>? replayHistory}) async {
    clearHistoryCallCount++;
    lastClearHistoryReplay = replayHistory;
  }

  @override
  Future<void> close() async => closed = true;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Stand-in for [InferenceModel]. Implements [InferenceModel] directly so
/// [openChat] can be recorded without opening a real engine session.
class FakeInferenceModel implements InferenceModel {
  FakeInferenceModel({this.fileType = ModelFileType.litertlm});

  /// Arguments of every [openChat] call, in order.
  final List<
    ({
      String? systemInstruction,
      bool? supportImage,
      String? loraPath,
      ModelType? modelType,
      List<Tool> tools,
      bool? supportsFunctionCalls,
      bool enableThinking,
      int? maxOutputTokens,
    })
  >
  openChatCalls =
      <
        ({
          String? systemInstruction,
          bool? supportImage,
          String? loraPath,
          ModelType? modelType,
          List<Tool> tools,
          bool? supportsFunctionCalls,
          bool enableThinking,
          int? maxOutputTokens,
        })
      >[];

  /// Chats handed out by [openChat], in order.
  final List<FakeInferenceChat> chats = <FakeInferenceChat>[];

  final List<void Function()> _closeListeners = <void Function()>[];

  int closeCount = 0;

  @override
  final ModelFileType fileType;

  @override
  int get maxTokens => 2048;

  @override
  PreferredBackend? get activeBackend => null;

  /// Core registers a listener here to reset its singleton bookkeeping when an
  /// engine-built model closes. Fired by [close].
  @override
  void addCloseListener(void Function() listener) =>
      _closeListeners.add(listener);

  @override
  Future<InferenceChat> openChat({
    double? temperature,
    int? randomSeed,
    int? topK,
    double? topP,
    int tokenBuffer = 256,
    String? loraPath,
    bool? supportImage,
    bool? supportAudio,
    List<Tool> tools = const <Tool>[],
    bool? supportsFunctionCalls,
    bool enableThinking = false,
    ModelType? modelType,
    ToolChoice toolChoice = ToolChoice.auto,
    int? maxFunctionBufferLength,
    String? systemInstruction,
    int? maxOutputTokens,
    ResponseFormat? responseFormat,
  }) async {
    openChatCalls.add((
      systemInstruction: systemInstruction,
      supportImage: supportImage,
      loraPath: loraPath,
      modelType: modelType,
      tools: tools,
      supportsFunctionCalls: supportsFunctionCalls,
      enableThinking: enableThinking,
      maxOutputTokens: maxOutputTokens,
    ));
    final FakeInferenceChat created = FakeInferenceChat();
    chats.add(created);
    return created;
  }

  @override
  Future<void> close() async {
    closeCount++;
    for (final void Function() listener in _closeListeners) {
      listener();
    }
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Stand-in for [ChatRuntimeGateway]. Hands out a fresh [FakeInferenceModel]
/// per [getActiveModel] call so callers can assert how often weights reload.
class FakeChatRuntimeGateway implements ChatRuntimeGateway {
  /// Models handed out by [getActiveModel], in order.
  final List<FakeInferenceModel> models = <FakeInferenceModel>[];

  /// Arguments of every [getActiveModel] call, in order.
  final List<
    ({
      int maxTokens,
      bool supportImage,
      int? maxNumImages,
      int? maxConcurrentSessions,
    })
  >
  calls =
      <
        ({
          int maxTokens,
          bool supportImage,
          int? maxNumImages,
          int? maxConcurrentSessions,
        })
      >[];

  ModelFileType fakeFileType = ModelFileType.litertlm;

  @override
  Future<InferenceModel> getActiveModel({
    required int maxTokens,
    bool supportImage = false,
    int? maxNumImages,
    int? maxConcurrentSessions,
  }) async {
    calls.add((
      maxTokens: maxTokens,
      supportImage: supportImage,
      maxNumImages: maxNumImages,
      maxConcurrentSessions: maxConcurrentSessions,
    ));
    final FakeInferenceModel created = FakeInferenceModel(
      fileType: fakeFileType,
    );
    models.add(created);
    return created;
  }

  /// Returned by [activeModelType]; mirrors the real gateway reading the
  /// plugin's active [InferenceModelSpec].
  ModelType? activeType = ModelType.gemma4;

  @override
  ModelType? activeModelType() => activeType;
}
