// SPDX-License-Identifier: GPL-2.0
pragma solidity ^0.8.0;

import {BaseTargetFunctions} from "@chimera/BaseTargetFunctions.sol";
import {BeforeAfter} from "../BeforeAfter.sol";
import {Properties} from "../Properties.sol";
// Chimera deps
import {vm} from "@chimera/Hevm.sol";

// Helpers
import {Panic} from "@recon/Panic.sol";

import "src/StakingRewards.sol";

abstract contract StakingRewardsTargets is
    BaseTargetFunctions,
    Properties
{
    /// CUSTOM TARGET FUNCTIONS - Add your own target functions here ///


    /// AUTO GENERATED TARGET FUNCTIONS - WARNING: DO NOT DELETE OR MODIFY THIS LINE ///

    function stakingRewards_acceptOwnership() public asActor updateGhostsWithType(OpType.GENERIC){
        stakingRewards.acceptOwnership();
    }

    function stakingRewards_exit() public asActor updateGhostsWithType(OpType.EXIT){
        stakingRewards.exit();
    }

    function stakingRewards_getReward() public asActor updateGhostsWithType(OpType.CLAIMREWARDS){
        stakingRewards.getReward();
    }

    function stakingRewards_nominateNewOwner(address _owner) public asActor updateGhostsWithType(OpType.GENERIC){
        stakingRewards.nominateNewOwner(_owner);
    }

    function stakingRewards_notifyRewardAmount(uint256 reward) public asAdmin updateGhostsWithType(OpType.NOTIFYREWARDS){
        stakingRewards.notifyRewardAmount(reward);
    }

    function stakingRewards_recoverERC20(address tokenAddress, uint256 tokenAmount) public asAdmin updateGhostsWithType(OpType.GENERIC){
        stakingRewards.recoverERC20(tokenAddress, tokenAmount);
    }

    function stakingRewards_setPaused(bool _paused) public asAdmin updateGhostsWithType(OpType.GENERIC) {
        stakingRewards.setPaused(_paused);
    }

    function stakingRewards_setRewardsDistribution(address _rewardsDistribution) public asAdmin updateGhostsWithType(OpType.GENERIC) {
        stakingRewards.setRewardsDistribution(_rewardsDistribution);
    }

    function stakingRewards_setRewardsDuration(uint256 _rewardsDuration) public asAdmin updateGhostsWithType(OpType.GENERIC) {
        stakingRewards.setRewardsDuration(_rewardsDuration);
    }

    function stakingRewards_stake(uint256 amount) public asActor updateGhostsWithType(OpType.STAKE){
        stakingRewards.stake(amount);
    }

    function stakingRewards_updatePeriodFinish(uint256 timestamp) public asAdmin updateGhostsWithType(OpType.GENERIC) {
        stakingRewards.updatePeriodFinish(timestamp);
    }

    function stakingRewards_withdraw(uint256 amount) public asActor updateGhostsWithType(OpType.WITHDRAW){
        stakingRewards.withdraw(amount);
    }
}