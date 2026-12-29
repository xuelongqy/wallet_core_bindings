part of '../../wallet_core_bindings.dart';

/// [TWSolanaMessageSigner] interface.
abstract class TWSolanaMessageSignerInterface {
  int signMessage(int privateKey, int message);
}
