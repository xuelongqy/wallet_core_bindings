part of '../wallet_core_bindings_wasm.dart';

/// Wasm implementation for [TWSolanaMessageSigner].
class TWSolanaMessageSignerImpl extends TWSolanaMessageSignerInterface {
  final WasmInstance wasm;

  TWSolanaMessageSignerImpl(this.wasm);

  @override
  int signMessage(int privateKey, int message) {
    final func = wasm.getFunction('TWSolanaMessageSignerSignMessage')!;
    return func([privateKey, message]).first as int;
  }
}
