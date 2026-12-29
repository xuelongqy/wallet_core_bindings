part of '../wallet_core_bindings_native.dart';

/// Native implementation for [TWSolanaMessageSigner].
class TWSolanaMessageSignerImpl extends TWSolanaMessageSignerInterface {
  final native_bindings.TrustWalletCoreBindings bindings;

  TWSolanaMessageSignerImpl(this.bindings);

  @override
  int signMessage(int privateKey, int message) {
    return bindings.TWSolanaMessageSignerSignMessage(
      Pointer.fromAddress(privateKey),
      Pointer.fromAddress(message),
    ).address;
  }
}
