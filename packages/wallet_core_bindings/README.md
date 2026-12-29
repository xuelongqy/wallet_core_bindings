# wallet_core_bindings
[![License](https://img.shields.io/badge/license-AGPLv3-blue)](https://pub.dev/packages/wallet_core_bindings)

Dart bindings for [Trust Wallet Core](https://github.com/trustwallet/wallet-core), used in Flutter and Dart.

## Packages
|             Package              |                                                                Pub                                                                 |
|:--------------------------------:|:----------------------------------------------------------------------------------------------------------------------------------:|
|       wallet_core_bindings       |             [![Pub](https://img.shields.io/pub/v/wallet_core_bindings)](https://pub.dev/packages/wallet_core_bindings)             |
|   wallet_core_bindings_native    |      [![Pub](https://img.shields.io/pub/v/wallet_core_bindings_native)](https://pub.dev/packages/wallet_core_bindings_native)      |
|    wallet_core_bindings_wasm     |        [![Pub](https://img.shields.io/pub/v/wallet_core_bindings_wasm)](https://pub.dev/packages/wallet_core_bindings_wasm)        |
|    wallet_core_bindings_libs     |        [![Pub](https://img.shields.io/pub/v/wallet_core_bindings_libs)](https://pub.dev/packages/wallet_core_bindings_libs)        |
| wallet_core_bindings_wasm_assets | [![Pub](https://img.shields.io/pub/v/wallet_core_bindings_wasm_assets)](https://pub.dev/packages/wallet_core_bindings_wasm_assets) |

## Features

- TrustWalletCore include files and Protobuf file bindings.
- Provides Native and WebAssembly System Interface, supporting all platforms.
- APIs are repackaged for easier use.
- Combined with Dart GC, there is no need to control memory.
- Update the TrustWalletCore version synchronously and keep the APIs consistent.

## Upgrading to 4.11.2

Upgrade the Dart packages and Wallet Core binaries together. This release removes
`TWStarkWare`, `TWStarkExMessageSigner`, `TWEthereumMessageSigner.signMessageImmutableX`
and both `Starkex` enum entries. `TWCurve.None` now has value 6.

Cardano derivation requires an empty BIP39 passphrase. A refused HD wallet
derivation throws. Do not silently retry with an empty passphrase.

Use `TWAnySigner.signWithPrivateKey` with a key-free signing input. For raw
Solana messages, `TWSolanaMessageSigner.signMessage` returns `null` when the
bytes represent a transaction message.

## Upgrading to 4.10.0

`TWTezosMessageSigner.signMessage` now returns `String?`. Handle `null` for invalid hex or a missing `0x05` watermark. Build an off-chain payload with `formatMessage` followed by `inputToPayload`.

## Getting Started
There are two ways to use wallet_core_bindings, Native and Web Assembly. Please follow the instructions below to make your choice.

| Platform | Native | Web Assembly | wallet_core_bindings_libs |
|:--------:|:------:|:------------:|:-------------------------:|
| Android  |   ✔️   |      ✔️      |            ✔️             |
|   iOS    |   ✔️   |      ✔️      |            ✔️             |
|  macOS   |   ✔️   |      ✔️      |            ✔️             |
|  Linux   |   ✔️   |      ✔️      |            ✔️             |
| Windows x64 |   ✔️   |      ✔️      |            ✔️             |
|   Web    |   ❌️   |      ✔️      |            ❌️             |

### Native
The native features of the platform rely on the dynamic library compiled by [Wallet Core](https://github.com/trustwallet/wallet-core), Binding with [dart:ffi](https://dart.dev/interop/c-interop).
* wallet_core_bindings_libs supports Windows x64. Apple builds use Swift Package Manager and require iOS 15 or macOS 12.
* For more information, see [wallet_core_bindings_libs](https://github.com/xuelongqy/wallet_core_bindings/tree/main/packages/wallet_core_bindings_libs).
```yaml
dependencies:
  wallet_core_bindings: version
  wallet_core_bindings_native: version
  wallet_core_bindings_libs: version
```
```dart
import 'package:wallet_core_bindings/wallet_core_bindings.dart';
import 'package:wallet_core_bindings_native/wallet_core_bindings_native.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await WalletCoreBindingsNativeImpl().initialize();
  runApp(const MyApp());
}
```
### Web Assembly
Build WalletCore for WASM，Binding with [WASI](https://github.com/WebAssembly/WASI) [wasi_snapshot_preview1](https://github.com/WebAssembly/WASI/blob/main/legacy/preview1/docs.md) and [wasm_run](https://github.com/juancastillo0/wasm_run).
* Use WebAssembly on the web or as an alternative backend on native platforms.
```yaml
dependencies:
  wasm_run_flutter: version
  wallet_core_bindings: version
  wallet_core_bindings_wasm: version
  wallet_core_bindings_wasm_assets: version
```
```dart
import 'package:wallet_core_bindings/wallet_core_bindings.dart';
import 'package:wallet_core_bindings_wasm/wallet_core_bindings_wasm.dart';
import 'package:wasm_run_flutter/wasm_run_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await WasmRunLibrary.setUp(override: false);
  await WalletCoreBindingsWasmImpl().initialize();
  runApp(const MyApp());
}
```

## Usage
* [API reference](https://pub.dev/documentation/wallet_core_bindings/latest/wallet_core_bindings/)

wallet_core_bindings provides the complete test cases, you can find usage here. See [tests](https://github.com/xuelongqy/wallet_core_bindings/tree/main/wallet_core_bindings/example/test). 

## Generate

### Protobuf
Refer to the TrustWalletCore build [documentation](https://developer.trustwallet.com/developer/wallet-core/developing-the-library/building) and complete the steps to generate files. Extract proto files in src/proto and use [protoc_plugin](https://pub.dev/packages/protoc_plugin) to compile them into Dart code.

```shell
cd ../proto/TrustWalletCore/
protoc --dart_out=../../wallet_core_bindings/lib/proto/ ./*
```

## License

### Commercial license
If you want to use wallet_core_bindings in your commercial app, website or plugin, you need to obtain a commercial license from the author. Please contact [xuelongqy@qq.com](mailto:xuelongqy@qq.com) for more information.Once you obtain the license, your authorization information will appear in the [AUTHORIZED.md](https://github.com/xuelongqy/wallet_core_bindings/blob/main/AUTHORIZED.md).

### Open-source license
[GNU AGPLv3](https://github.com/xuelongqy/wallet_core_bindings/blob/main/LICENSE)
