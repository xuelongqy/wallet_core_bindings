part of '../wallet_core_bindings.dart';

/// TWHDWallet finalizer.
final _twHDWalletFinalizer = Finalizer<int>((int token) {
  _hdWalletImpl.delete(token);
});

/// Hierarchical Deterministic (HD) Wallet.
///
/// Cardano derivation requires an empty BIP39 passphrase. If Wallet Core
/// refuses a derivation, the request throws instead of returning an unusable
/// key or address.
class TWHDWallet extends TWObjectFinalizable {
  TWHDWallet.fromPointer(
    super.pointer, {
    super.attach = true,
  }) : super(
          finalizer: _twHDWalletFinalizer,
        );

  /// Creates a new HDWallet with a new random mnemonic with the provided strength in bits.
  ///
  /// \param [strength] strength in bits
  /// \param [passphrase] non-null passphrase
  /// \note Null is returned on invalid strength
  TWHDWallet({
    int strength = 128,
    String passphrase = '',
    bool attach = true,
  }) : super(
          _hdWalletImpl.create(
            strength,
            TWString(passphrase).pointer,
          ),
          attach: attach,
          finalizer: _twHDWalletFinalizer,
        );

  /// Creates an HDWallet from a valid BIP39 English mnemonic and a passphrase.
  ///
  /// \param [mnemonic] non-null Valid BIP39 mnemonic
  /// \param [passphrase]  non-null passphrase
  /// \note Null is returned on invalid mnemonic
  TWHDWallet.createWithMnemonic(
    String mnemonic, {
    String passphrase = '',
    bool attach = true,
  }) : super(
          _hdWalletImpl.createWithMnemonic(
            TWString(mnemonic).pointer,
            TWString(passphrase).pointer,
          ),
          attach: attach,
          finalizer: _twHDWalletFinalizer,
        );

  /// Creates an HDWallet from a BIP39 mnemonic, a passphrase and validation flag.
  ///
  /// \param [mnemonic] non-null Valid BIP39 mnemonic
  /// \param [passphrase]  non-null passphrase
  /// \param [check] validation flag
  /// \note Null is returned on invalid mnemonic
  TWHDWallet.createWithMnemonicCheck(
    String mnemonic,
    bool check, {
    String passphrase = '',
    bool attach = true,
  }) : super(
          _hdWalletImpl.createWithMnemonicCheck(
            TWString(mnemonic).pointer,
            TWString(passphrase).pointer,
            check,
          ),
          attach: attach,
          finalizer: _twHDWalletFinalizer,
        );

  /// Creates an HDWallet from entropy (corresponding to a mnemonic).
  ///
  /// \param [entropy] Non-null entropy data (corresponding to a mnemonic)
  /// \param [passphrase] non-null passphrase
  /// \note Null is returned on invalid input
  TWHDWallet.createWithEntropy(
    Uint8List entropy, {
    String passphrase = '',
    bool attach = true,
  }) : super(
          _hdWalletImpl.createWithEntropy(
            TWData(entropy).pointer,
            TWString(passphrase).pointer,
          ),
          attach: attach,
          finalizer: _twHDWalletFinalizer,
        );

  /// Deletes a wallet.
  @override
  void delete() {
    super.delete();
    _hdWalletImpl.delete(_pointer);
  }

  /// Wallet seed.
  ///
  /// \return The wallet seed as a Non-null block of data.
  Uint8List get seed =>
      TWData.fromPointer(_hdWalletImpl.seed(_pointer)).bytes()!;

  /// Wallet Mnemonic
  ///
  /// \return The wallet mnemonic as a non-null TWString
  String get mnemonic =>
      TWString.fromPointer(_hdWalletImpl.mnemonic(_pointer)).value!;

  /// Wallet entropy
  ///
  /// \return The wallet entropy as a non-null block of data.
  Uint8List get entropy =>
      TWData.fromPointer(_hdWalletImpl.entropy(_pointer)).bytes()!;

  static TWPrivateKey _derivedKey(int pointer) {
    if (pointer == 0) {
      throw StateError('Wallet Core refused private key derivation');
    }
    return TWPrivateKey.fromPointer(pointer);
  }

  static String _derivedString(int pointer) =>
      TWString.fromPointer(pointer).value ??
      (throw StateError(
          'Wallet Core refused address or extended key derivation'));

  /// Returns master key.
  ///
  /// \param [curve]  a curve
  TWPrivateKey getMasterKey(TWCurve curve) =>
      _derivedKey(_hdWalletImpl.getMasterKey(_pointer, curve.value));

  /// Generates the default private key for the specified coin, using default derivation.
  ///
  /// \see TWHDWalletGetKey
  /// \see TWHDWalletGetKeyDerivation
  /// \param [coin] a coin type
  /// \return return the default private key for the specified coin
  TWPrivateKey getKeyForCoin(TWCoinType coin) =>
      _derivedKey(_hdWalletImpl.getKeyForCoin(_pointer, coin.value));

  /// Generates the default address for the specified coin (without exposing intermediary private key), default derivation.
  ///
  /// \see TWHDWalletGetAddressDerivation
  /// \param [coin] a coin type
  /// \return return the default address for the specified coin as a non-null TWString
  String getAddressForCoin(TWCoinType coin) =>
      _derivedString(_hdWalletImpl.getAddressForCoin(_pointer, coin.value));

  /// Generates the default address for the specified coin and derivation (without exposing intermediary private key).
  ///
  /// \see TWHDWalletGetAddressForCoin
  /// \param [coin] a coin type
  /// \param [derivation] a (custom) derivation to use
  /// \return return the default address for the specified coin as a non-null TWString
  String getAddressDerivation(TWCoinType coin, TWDerivation derivation) =>
      _derivedString(_hdWalletImpl.getAddressDerivation(
          _pointer, coin.value, derivation.value));

  /// Generates the private key for the specified derivation path.
  ///
  /// \see TWHDWalletGetKeyForCoin
  /// \see TWHDWalletGetKeyDerivation
  /// \param [coin] a coin type
  /// \param [derivationPath]  a non-null derivation path
  /// \return The private key for the specified derivation path/coin
  TWPrivateKey getKey(TWCoinType coin, String derivationPath) =>
      _derivedKey(_hdWalletImpl.getKey(
        _pointer,
        coin.value,
        TWString(derivationPath).pointer,
      ));

  /// Generates the private key for the specified derivation.
  ///
  /// \see TWHDWalletGetKey
  /// \see TWHDWalletGetKeyForCoin
  /// \param [coin] a coin type
  /// \param [derivation] a (custom) derivation to use
  /// \return The private key for the specified derivation path/coin
  TWPrivateKey getKeyDerivation(TWCoinType coin, TWDerivation derivation) =>
      _derivedKey(_hdWalletImpl.getKeyDerivation(
        _pointer,
        coin.value,
        derivation.value,
      ));

  /// Generates the private key for the specified derivation path and curve.
  ///
  /// \param [curve] a curve
  /// \param [derivationPath] a non-null derivation path
  /// \return The private key for the specified derivation path/curve
  TWPrivateKey getKeyByCurve(TWCurve curve, String derivationPath) =>
      _derivedKey(_hdWalletImpl.getKeyByCurve(
        _pointer,
        curve.value,
        TWString(derivationPath).pointer,
      ));

  /// Shortcut method to generate private key with the specified account/change/address (bip44 standard).
  ///
  /// \see https://github.com/bitcoin/bips/blob/master/bip-0044.mediawiki
  ///
  /// \param [coin] a coin type
  /// \param [account] valid bip44 account
  /// \param [change] valid bip44 change
  /// \param [address] valid bip44 address
  /// \return The private key for the specified bip44 parameters
  TWPrivateKey getDerivedKey({
    required TWCoinType coin,
    required int account,
    required int change,
    required int address,
  }) =>
      _derivedKey(_hdWalletImpl.getDerivedKey(
        _pointer,
        coin.value,
        account,
        change,
        address,
      ));

  /// Returns the extended private key (for default 0 account).
  ///
  /// \param [purpose] a purpose
  /// \param [coin] a coin type
  /// \param [version] hd version
  /// \return  Extended private key as a non-null TWString
  String getExtendedPrivateKey({
    required TWPurpose purpose,
    required TWCoinType coin,
    required TWHDVersion version,
  }) =>
      _derivedString(_hdWalletImpl.getExtendedPrivateKey(
        _pointer,
        purpose.value,
        coin.value,
        version.value,
      ));

  /// Returns the extended public key (for default 0 account).
  ///
  /// \param [purpose] a purpose
  /// \param [coin] a coin type
  /// \param [version] hd version
  /// \return  Extended public key as a non-null TWString
  String getExtendedPublicKey({
    required TWPurpose purpose,
    required TWCoinType coin,
    required TWHDVersion version,
  }) =>
      _derivedString(_hdWalletImpl.getExtendedPublicKey(
        _pointer,
        purpose.value,
        coin.value,
        version.value,
      ));

  /// Returns the extended private key, for custom account.
  ///
  /// \param [purpose] a purpose
  /// \param [coin] a coin type
  /// \param [derivation] a derivation
  /// \param [version] an hd version
  /// \param [account] valid bip44 account
  /// \return  Extended private key as a non-null TWString
  String getExtendedPrivateKeyAccount({
    required TWPurpose purpose,
    required TWCoinType coin,
    required TWDerivation derivation,
    required TWHDVersion version,
    required int account,
  }) =>
      _derivedString(_hdWalletImpl.getExtendedPrivateKeyAccount(
        _pointer,
        purpose.value,
        coin.value,
        derivation.value,
        version.value,
        account,
      ));

  /// Returns the extended public key, for custom account.
  ///
  /// \param [purpose] a purpose
  /// \param [coin] a coin type
  /// \param [derivation] a derivation
  /// \param [version] an hd version
  /// \param [account] valid bip44 account
  /// \return Extended public key as a non-null TWString
  String getExtendedPublicKeyAccount({
    required TWPurpose purpose,
    required TWCoinType coin,
    required TWDerivation derivation,
    required TWHDVersion version,
    required int account,
  }) =>
      _derivedString(_hdWalletImpl.getExtendedPublicKeyAccount(
        _pointer,
        purpose.value,
        coin.value,
        derivation.value,
        version.value,
        account,
      ));

  /// Returns the extended private key (for default 0 account with derivation).
  ///
  /// \param [purpose] a purpose
  /// \param [coin] a coin type
  /// \param [derivation] a derivation
  /// \param [version] an hd version
  /// \return  Extended private key as a non-null TWString
  String getExtendedPrivateKeyDerivation({
    required TWPurpose purpose,
    required TWCoinType coin,
    required TWDerivation derivation,
    required TWHDVersion version,
  }) =>
      _derivedString(_hdWalletImpl.getExtendedPrivateKeyDerivation(
        _pointer,
        purpose.value,
        coin.value,
        derivation.value,
        version.value,
      ));

  /// Returns the extended public key (for default 0 account with derivation).
  ///
  /// \param [purpose] a purpose
  /// \param [coin] a coin type
  /// \param [derivation] a derivation
  /// \param [version] an hd version
  /// \return  Extended public key as a non-null TWString
  String getExtendedPublicKeyDerivation({
    required TWPurpose purpose,
    required TWCoinType coin,
    required TWDerivation derivation,
    required TWHDVersion version,
  }) =>
      _derivedString(_hdWalletImpl.getExtendedPublicKeyDerivation(
        _pointer,
        purpose.value,
        coin.value,
        derivation.value,
        version.value,
      ));

  /// Computes the public key from an extended public key representation.
  ///
  /// \param [extended] extended public key
  /// \param [coin] a coin type
  /// \param [derivationPath] a derivation path
  /// \return Nullable TWPublic key
  static TWPublicKey getPublicKeyFromExtended({
    required String extended,
    required TWCoinType coin,
    required String derivationPath,
  }) =>
      TWPublicKey.fromPointer(_hdWalletImpl.getPublicKeyFromExtended(
        TWString(extended).pointer,
        coin.value,
        TWString(derivationPath).pointer,
      ));
}
