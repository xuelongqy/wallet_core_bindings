import 'package:flutter_test/flutter_test.dart';
import 'package:wallet_core_bindings/proto/LiquidStaking.pb.dart' as staking;
import 'package:wallet_core_bindings/wallet_core_bindings.dart';

import '../utils.dart';

void main() {
  initTest();

  test('Liquid staking rejects a malformed EVM contract address', () {
    final input = staking.Input(
      blockchain: staking.Blockchain.ETHEREUM,
      protocol: staking.Protocol.Lido,
      smartContractAddress: '0xfd225c9e6601c9d38d8f98d8731bf59efcf8c0',
      stake: staking.Stake(
        asset: staking.Asset(stakingToken: staking.Coin.ETH),
        amount: '1000000000000000',
      ),
    );
    final output = staking.Output.fromBuffer(
      TWLiquidStaking.buildRequest(input.writeToBuffer()),
    );
    expect(output.status.code,
        staking.StatusCode.ERROR_INVALID_SMART_CONTRACT_ADDRESS);
    expect(output.hasEthereum(), isFalse);
  });
}
