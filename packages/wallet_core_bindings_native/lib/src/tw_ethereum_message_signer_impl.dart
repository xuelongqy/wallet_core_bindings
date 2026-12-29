part of '../wallet_core_bindings_native.dart';

/// Native implementation for [TWEthereumMessageSigner].
class TWEthereumMessageSignerImpl extends TWEthereumMessageSignerInterface {
  final native_bindings.TrustWalletCoreBindings bindings;

  TWEthereumMessageSignerImpl(this.bindings);

  @override
  int signMessage(int privateKey, int message) {
    return bindings.TWEthereumMessageSignerSignMessage(
      Pointer.fromAddress(privateKey),
      Pointer.fromAddress(message),
    ).address;
  }

  @override
  int signMessageEip155(int privateKey, int message, int chainId) {
    return bindings.TWEthereumMessageSignerSignMessageEip155(
      Pointer.fromAddress(privateKey),
      Pointer.fromAddress(message),
      chainId,
    ).address;
  }

  @override
  int signBizUserOpHash(
    int privateKey,
    int chainId,
    int codeAddress,
    int codeName,
    int codeVersion,
    int typeHash,
    int domainSeparatorHash,
    int userOpHash,
  ) {
    return bindings.TWEthereumMessageSignerSignBizUserOpHash(
      Pointer.fromAddress(privateKey),
      Pointer.fromAddress(chainId),
      Pointer.fromAddress(codeAddress),
      Pointer.fromAddress(codeName),
      Pointer.fromAddress(codeVersion),
      Pointer.fromAddress(typeHash),
      Pointer.fromAddress(domainSeparatorHash),
      Pointer.fromAddress(userOpHash),
    ).address;
  }

  @override
  int signEip7702Authorization(
    int privateKey,
    int chainId,
    int contractAddress,
    int nonce,
  ) {
    return bindings.TWEthereumMessageSignerSignEip7702Authorization(
      Pointer.fromAddress(privateKey),
      Pointer.fromAddress(chainId),
      Pointer.fromAddress(contractAddress),
      Pointer.fromAddress(nonce),
    ).address;
  }

  @override
  int signTypedMessage(int privateKey, int messageJson) {
    return bindings.TWEthereumMessageSignerSignTypedMessage(
      Pointer.fromAddress(privateKey),
      Pointer.fromAddress(messageJson),
    ).address;
  }

  @override
  int signTypedMessageEip155(int privateKey, int messageJson, int chainId) {
    return bindings.TWEthereumMessageSignerSignTypedMessageEip155(
      Pointer.fromAddress(privateKey),
      Pointer.fromAddress(messageJson),
      chainId,
    ).address;
  }

  @override
  bool verifyMessage(int pubKey, int message, int signature) {
    return bindings.TWEthereumMessageSignerVerifyMessage(
      Pointer.fromAddress(pubKey),
      Pointer.fromAddress(message),
      Pointer.fromAddress(signature),
    );
  }
}
