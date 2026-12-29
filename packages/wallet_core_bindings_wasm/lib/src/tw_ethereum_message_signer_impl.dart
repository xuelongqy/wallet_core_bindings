part of '../wallet_core_bindings_wasm.dart';

/// Wasm implementation for [TWEthereumMessageSigner].
class TWEthereumMessageSignerImpl extends TWEthereumMessageSignerInterface {
  final WasmInstance wasm;

  TWEthereumMessageSignerImpl(this.wasm);

  @override
  int signMessage(int privateKey, int message) {
    final func = wasm.getFunction('TWEthereumMessageSignerSignMessage')!;
    return func([privateKey, message]).first as int;
  }

  @override
  int signMessageEip155(int privateKey, int message, int chainId) {
    final func = wasm.getFunction('TWEthereumMessageSignerSignMessageEip155')!;
    return func([privateKey, message, chainId]).first as int;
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
    final func = wasm.getFunction('TWEthereumMessageSignerSignBizUserOpHash')!;
    return func([
      privateKey,
      chainId,
      codeAddress,
      codeName,
      codeVersion,
      typeHash,
      domainSeparatorHash,
      userOpHash
    ]).first as int;
  }

  @override
  int signEip7702Authorization(
    int privateKey,
    int chainId,
    int contractAddress,
    int nonce,
  ) {
    final func =
        wasm.getFunction('TWEthereumMessageSignerSignEip7702Authorization')!;
    return func([privateKey, chainId, contractAddress, nonce]).first as int;
  }

  @override
  int signTypedMessage(int privateKey, int messageJson) {
    final func = wasm.getFunction('TWEthereumMessageSignerSignTypedMessage')!;
    return func([privateKey, messageJson]).first as int;
  }

  @override
  int signTypedMessageEip155(int privateKey, int messageJson, int chainId) {
    final func =
        wasm.getFunction('TWEthereumMessageSignerSignTypedMessageEip155')!;
    return func([privateKey, messageJson, chainId]).first as int;
  }

  @override
  bool verifyMessage(int pubKey, int message, int signature) {
    final func = wasm.getFunction('TWEthereumMessageSignerVerifyMessage')!;
    return (func([pubKey, message, signature]).first as int) != 0;
  }
}
