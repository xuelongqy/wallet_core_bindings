part of '../wallet_core_bindings.dart';

/// Raw Solana message signing.
class TWSolanaMessageSigner {
  TWSolanaMessageSigner._();

  /// Signs the raw [message] bytes without an off-chain message header.
  ///
  /// Returns a 64-byte Ed25519 signature or null if the message is a Solana
  /// transaction message or the private key is unavailable.
  static Uint8List? signMessage(TWPrivateKey privateKey, Uint8List message) {
    if (privateKey.pointer == 0) return null;
    return TWData.fromPointer(
      _solanaMessageSignerImpl.signMessage(
        privateKey.pointer,
        TWData(message).pointer,
      ),
    ).bytes();
  }
}
