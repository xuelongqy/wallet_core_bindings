part of '../../wallet_core_bindings.dart';

/// [TWEthereumMessageSigner] interface.
abstract class TWEthereumMessageSignerInterface {
  int signTypedMessage(int privateKey, int messageJson);

  int signTypedMessageEip155(int privateKey, int messageJson, int chainId);

  int signMessage(int privateKey, int message);

  int signBizUserOpHash(
    int privateKey,
    int chainId,
    int codeAddress,
    int codeName,
    int codeVersion,
    int typeHash,
    int domainSeparatorHash,
    int userOpHash,
  );

  int signEip7702Authorization(
    int privateKey,
    int chainId,
    int contractAddress,
    int nonce,
  );

  int signMessageEip155(int privateKey, int message, int chainId);

  bool verifyMessage(int pubKey, int message, int signature);
}
