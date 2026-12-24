# Changelog

All notable changes will be documented in this file.

## [1.8.4](https://github.com/jger/disastron/compare/v1.8.3...v1.8.4) (2026-12-24)


### Bug Fixes

* include GlobalMaterialLocalizations delegates and add locale switching tests ([8795014](https://github.com/jger/disastron/commit/87950149d5e8aef744515045ba09811f18f53fd0))

## [1.8.3](https://github.com/jger/disastron/compare/v1.8.2...v1.8.3) (2026-11-30)


### Bug Fixes

* upgrade Flutter SDK to 3.50.1 and update dependencies ([a386bba](https://github.com/jger/disastron/commit/a386bbaa5edbc34a2b844c66d41fa49b11ea6238))

## [1.8.2](https://github.com/jger/disastron/compare/v1.8.1...v1.8.2) (2026-11-28)


### Bug Fixes

* improve shell script robustness and security in secret scan and model prep workflows ([9432382](https://github.com/jger/disastron/commit/94323823424b33a1b40218f045a36c2c49d1b62d))

## [1.8.1](https://github.com/jger/disastron/compare/v1.8.0...v1.8.1) (2026-10-19)


### Bug Fixes

* **release:** change directory to dist before computing apk checksum ([437fa1c](https://github.com/jger/disastron/commit/437fa1c396ac2dc7ff62d7742205737885e9f3de))
* **release:** fix yaml indentation for key properties in release workflow ([4a593d9](https://github.com/jger/disastron/commit/4a593d98d41f1640754fe787991cc2622492db64))
* resolve invalid secrets syntax in release workflow and support sha256sum ([9e7ba5c](https://github.com/jger/disastron/commit/9e7ba5c194229fc26a371886df1f10c7113949aa))

# [1.8.0](https://github.com/jger/disastron/compare/v1.7.0...v1.8.0) (2026-10-19)


### Bug Fixes

* **chat:** add native checklist tool support and update translations ([f10a4f8](https://github.com/jger/disastron/commit/f10a4f8460b8a0772580b4bc5865b6f0a63b0469))
* prevent duplicate chat initialization and improve model loading robustness and patrol tests ([94f6628](https://github.com/jger/disastron/commit/94f66281245b7f755b9871afaba9d15ebb819cb7))


### Features

* add detailed loading progress stages and UI for chat model initialization ([0fb4552](https://github.com/jger/disastron/commit/0fb4552cc81b9241b0b1e9a8a91a08685eb83913))
* add internationalization support and reliability keys for translations and prompts ([4313a58](https://github.com/jger/disastron/commit/4313a584dc388c21fc83a4f10543d76af92dca9f))

# [1.7.0](https://github.com/jger/disastron/compare/v1.6.2...v1.7.0) (2026-10-11)


### Bug Fixes

* **android:** pin kotlinx-serialization compiler plugin to Kotlin 2.3.20 ([66c0b97](https://github.com/jger/disastron/commit/66c0b978eefed52d05a6f3e48dd069f5f84ed838))
* **chat:** recreate wedged litertlm session after stopping generation ([1e39ad3](https://github.com/jger/disastron/commit/1e39ad31a5b3e7b7b4672e8253451d510a188796))
* **inference:** handle builtIn ModelFileType in backend mapping ([10d92f9](https://github.com/jger/disastron/commit/10d92f9625950a256045545ec70c4945fd216987))
* **main:** change theme mode from dark to light in MyApp widget ([45e1009](https://github.com/jger/disastron/commit/45e1009fbafec1202fb11d4527c65828afd0dfc9))


### Features

* **chat:** enhance chat feature with new dashboard and runtime capabilities ([4b8ccbd](https://github.com/jger/disastron/commit/4b8ccbd69e9813334159a9301a78bd693257f141))
* integrate Patrol for automated end-to-end testing with model seeding and native instrumentation support ([cfa9f39](https://github.com/jger/disastron/commit/cfa9f39343615bbc534aacbefa6bdba1e09861fc))
* several fixes for patrol ([8105b61](https://github.com/jger/disastron/commit/8105b61ce2d2446a88e5a79e5384fd7402ef29cb))

## [1.6.2](https://github.com/jger/disastron/compare/v1.6.1...v1.6.2) (2026-07-10)


### Bug Fixes

* **chat:** enhance chat runtime with model type handling and session limits ([3cc6f87](https://github.com/jger/disastron/commit/3cc6f875962aa708660b807e9ed62d0b0093aef6))

## [1.6.1](https://github.com/jger/disastron/compare/v1.6.0...v1.6.1) (2026-07-09)


### Bug Fixes

* camera crashed the app ([94b9801](https://github.com/jger/disastron/commit/94b980153844ab76b5851caacd3d9b1d167b4ba9))

# [1.6.0](https://github.com/jger/disastron/compare/v1.5.1...v1.6.0) (2026-07-09)


### Bug Fixes

* **ios:** raise deployment target to 16.0 and commit SPM integration ([1e122e8](https://github.com/jger/disastron/commit/1e122e8b8a33f73f726317dd3c253a2b84649096))


### Features

* **inference:** migrate to flutter_gemma 1.2.2 at behavior parity ([8bbdbbc](https://github.com/jger/disastron/commit/8bbdbbc1de7721e8c097cb72cddc35e23c441a39))

## [1.5.1](https://github.com/jger/disastron/compare/v1.5.0...v1.5.1) (2026-06-11)


### Bug Fixes

* implement terms and conditions dialog and acceptance flow upon app initialization ([e1356d1](https://github.com/jger/disastron/commit/e1356d1a0460aebc675e5420975b67a24f05c24f))
* simplify termsAccepted variable assignment in locale provider ([61a5253](https://github.com/jger/disastron/commit/61a52532cef9257f5ffa10594e71166558e02809))

# [1.5.0](https://github.com/jger/disastron/compare/v1.4.0...v1.5.0) (2026-06-09)


### Bug Fixes

* Chat warning banner ([51d3439](https://github.com/jger/disastron/commit/51d34397b704aa0ef942770ee00b64e7a98e876d))
* chatResetProvider ([ec6edb1](https://github.com/jger/disastron/commit/ec6edb1a097e04155bf5cb6bdc71709e366a8f0a))
* Fix uncomplete todo jsons ([73cfe70](https://github.com/jger/disastron/commit/73cfe7051d660d5b10a9232c33f9e7fe9c8962d4))


### Features

* add LoRA adapter management system with registry, providers, and UI sheets ([29e07cd](https://github.com/jger/disastron/commit/29e07cd7166ae066050f086aea7f6e63551d26c0))

# [1.4.0](https://github.com/jger/disastron/compare/v1.3.0...v1.4.0) (2026-06-07)


### Bug Fixes

* add Hugging Face token input field and save logic to model setup widget ([b853439](https://github.com/jger/disastron/commit/b853439c39a5fc5e251ece57ed17a548e6c77da7))
* allow http links ([0da46b7](https://github.com/jger/disastron/commit/0da46b7c9a9ac416edc71dd2b084e1774babcdb9))


### Features

* add stop generation functionality and UI indicator to GemmaInputField ([9c8216c](https://github.com/jger/disastron/commit/9c8216c780b8974cc49f02b122e276a17353d000))

# [1.3.0](https://github.com/jger/disastron/compare/v1.2.1...v1.3.0) (2026-06-06)


### Features

* add offline wiki viewing and downloading capability with WebView support ([96cff6d](https://github.com/jger/disastron/commit/96cff6d06ef2879adf91f268908e4d101ce69143))
* expand wiki content, add persistent offline availability banner, and implement associated parsing tests ([e5eb6c4](https://github.com/jger/disastron/commit/e5eb6c4c5f926d1a6987f53f7606090ef0c8cd54))

## [1.2.1](https://github.com/jger/disastron/compare/v1.2.0...v1.2.1) (2026-06-05)


### Bug Fixes

* **ios:** launch icons ([d0450a3](https://github.com/jger/disastron/commit/d0450a3f7951014df5062669c8767edc3ec29464))

# [1.2.0](https://github.com/jger/disastron/compare/v1.1.1...v1.2.0) (2026-06-04)


### Features

* enhance tool layout customization and update translations; remove outdated wiki packs ([9f1735e](https://github.com/jger/disastron/commit/9f1735e9a1226d06444559b5e28b2c36d2ba9348))
* **i18n:** localize model setup, SOS, and location errors ([d28b165](https://github.com/jger/disastron/commit/d28b165342ca6b2dab4842aead0ecab5f1042c5e))

## [1.1.1](https://github.com/jger/disastron/compare/v1.1.0...v1.1.1) (2026-05-21)


### Bug Fixes

* add cancelStaleTask method to handle zombie download tasks and improve progress handling ([fdbcecb](https://github.com/jger/disastron/commit/fdbcecbaff47c1e86145d43dbdc5f2dd48fec083))
* download resume function with background_downloader ([d89f6d8](https://github.com/jger/disastron/commit/d89f6d87b18e6039ac9614c8e5710780889f7ac6))

# [1.1.0](https://github.com/jger/disastron/compare/v1.0.1...v1.1.0) (2026-05-21)


### Features

* open-source preparation ([8fd3392](https://github.com/jger/disastron/commit/8fd33922c56857cb784c784a478e9c308ff9df3b))

## [1.0.1](https://github.com/jger/disastron/compare/v1.0.0...v1.0.1) (2026-05-20)


### Bug Fixes

* add version to drawer ([b8a56b1](https://github.com/jger/disastron/commit/b8a56b131b2a806b80a5e7ae5e745b437c746434))

# 1.0.0 (2026-05-20)


### Bug Fixes

* add gemma ([345a126](https://github.com/jger/disastron/commit/345a1262231ef68c5e149aefdc267e84105497ba))
* dart format . ([c78cb88](https://github.com/jger/disastron/commit/c78cb88a2ef303344c9d62e1bfd5c6d0989c2aee))
* download model ([3144c27](https://github.com/jger/disastron/commit/3144c274d87c0fb95b220408388ca39405198997))
* general fixes ([4b19816](https://github.com/jger/disastron/commit/4b19816dd34b0c43b48bb90d055d44e5e91f5381))
* launcher ([1aa076d](https://github.com/jger/disastron/commit/1aa076dd135da50ad17dfc238221130c22b96ab1))
* logos ([7f060db](https://github.com/jger/disastron/commit/7f060dbf124301eaf7a6c1c1dd7a508c444810ec))
* logos ([a39f4ef](https://github.com/jger/disastron/commit/a39f4ef2fc829b38ede5a51a07da88916e476a1e))
* logos ([b86bc64](https://github.com/jger/disastron/commit/b86bc64b05132d77fed48e0be99b6bfa02bcac97))
* logos ([3d50bb1](https://github.com/jger/disastron/commit/3d50bb1091fda4470f357d20f0cf1b983e6ec942))
* trailing commas ([b0f25aa](https://github.com/jger/disastron/commit/b0f25aac125743f6e1524b532901f4fd89395b56))


### Features

* add model export functionality and UI enhancements ([4ddccbb](https://github.com/jger/disastron/commit/4ddccbb7d13d6d4562f3df056e9b1dedab870c4d))
* add multimodal chat support with image attachment functionality ([4eed06a](https://github.com/jger/disastron/commit/4eed06aab1c907919ba93fb80d527fb49de28783))
* add new offline model sharing features and communication enhancements ([9dbeee5](https://github.com/jger/disastron/commit/9dbeee5fd509af81ebc8bcaccf50cf6018d592e1))
* add SOS alarm functionality with audio and vibration alerts ([d6ae47e](https://github.com/jger/disastron/commit/d6ae47e703d8542033179f60b5813158ac1dc6c9))
* enhance chat and todos integration with badge notifications and UI updates ([8ff440f](https://github.com/jger/disastron/commit/8ff440f9216a1c76111c99704d36010ee3e84cce))
* enhance chat functionality with dashboard context integration and navigation improvements ([e6a6f83](https://github.com/jger/disastron/commit/e6a6f831f2539d97aa599f028020d3cb01a4b608))
* enhance emergency app with new features and updates ([8eb6c13](https://github.com/jger/disastron/commit/8eb6c13ac0f4ff305ae54aaa4f306e38ec23c60a))
* enhance model installation and chat service with new features and UI improvements ([2c615b1](https://github.com/jger/disastron/commit/2c615b15d2b43943ba6a9e3168d6b24956203f71))
* enhance model installation and UI for improved user experience ([8d83019](https://github.com/jger/disastron/commit/8d8301976a74a885d7472830d5af3510d37b049c))
* enhance model installation and UI with cancel functionality ([bab0b6f](https://github.com/jger/disastron/commit/bab0b6ff7e054e39d25617630fe1a3801c90c10c))
* enhance model installation flow and UI updates for offline models ([642776a](https://github.com/jger/disastron/commit/642776aebe85c5bdbdd6e6ec24e53a396803d4a9))
* enhance model installation UI and status feedback ([4d8f0b5](https://github.com/jger/disastron/commit/4d8f0b5a556308a8c394a568f45495c36c1dd90c))
* enhance model management and UI in emergency app ([d7f286e](https://github.com/jger/disastron/commit/d7f286e1c3a937664b142a61bf48992fb9158ed0))
* enhance model setup and installation flow with token management and UI updates ([ade884d](https://github.com/jger/disastron/commit/ade884ded261518579b30fda6732877552cbca07))
* enhance SOS overlay with Morse code functionality and UI improvements ([84e1a1e](https://github.com/jger/disastron/commit/84e1a1ed27f1b23fb5866d6b3011614bd217de16))
* enhance SOS overlay with new Morse audio assets and improved playback handling ([1e74c39](https://github.com/jger/disastron/commit/1e74c39c1a50418607669e47c47dc6f6ab438d8c))
* enhance user experience with new translations and UI improvements ([0ed9b4a](https://github.com/jger/disastron/commit/0ed9b4a8f4d3ec67768e73c22eabe2eafb066e9d))
* implement chat reset functionality and enhance SOS overlay with light alerts ([4a69aec](https://github.com/jger/disastron/commit/4a69aec9a38c818017f3943274a92d83c7da72d5))
* improve chat image attachment support and error handling ([9faaea7](https://github.com/jger/disastron/commit/9faaea768f1ab22f9499dcb9283414905f1b17e6))
* integrate audio session management for SOS Morse tone playback ([cff6c43](https://github.com/jger/disastron/commit/cff6c43bfe2cbbcd3c4d4905d19bddd8db596215))
* integrate Hugging Face token management for model downloads ([523ba7b](https://github.com/jger/disastron/commit/523ba7b5b15d650ceb8e73318278c5616b8b9b14))
* integrate semantic-release and enhance project structure ([942e7e1](https://github.com/jger/disastron/commit/942e7e127f581f5ef33192e3b98a7404fe788b1c))
* make it work again ([64eb8c3](https://github.com/jger/disastron/commit/64eb8c3e61473c48702629f3c2b4f650b71e4b7c))
* refactor SOS overlay to utilize SoLoud for Morse tone playback and remove audio session dependencies ([0156585](https://github.com/jger/disastron/commit/01565858982b7ec93833e0f4854a5f9754b5f18e))
* refine SOS overlay with enhanced Morse code handling and UI updates ([739559a](https://github.com/jger/disastron/commit/739559a6d1a22173ac9b018e0fac35bc01c79061))
* update app bar with new logo and enhance SOS overlay speed control ([bef42d8](https://github.com/jger/disastron/commit/bef42d8d04d5b62caa0005387999519b44d8bc41))
* update UI and enhance wiki content for improved user guidance ([761d0b6](https://github.com/jger/disastron/commit/761d0b6b1db5425fb1cac0f937e9192eca44750a))
