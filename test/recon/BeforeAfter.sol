// SPDX-License-Identifier: GPL-2.0
pragma solidity ^0.8.0;

import {Setup} from "./Setup.sol";

// ghost variables for tracking state variable values before and after function calls
abstract contract BeforeAfter is Setup {
    struct Vars {
        uint256 previousRewardPerTokenStored;
        uint256 afterRewardPerTokenStored;
        uint256 previousUserBalance;
        uint256 afterUserBalance;
        uint256 previousUserRewards;
        uint256 afterUserRewards;
        uint256 previousRewardRate;
        uint256 afterRewardRate;
    }

    enum OpType { GENERIC, STAKE, WITHDRAW, CLAIMREWARDS, NOTIFYREWARDS, EXIT}

    Vars internal _before;
    Vars internal _after;
    OpType currentOp;

    modifier updateGhosts {
        __before();
        _;
        __after();
    }

    modifier updateGhostsWithType(OpType op) {
        currentOp = op;
        __before();
        _;        
        __after();
    }

    function __before() internal {
        _before.previousRewardPerTokenStored = stakingRewards.rewardPerTokenStored();
        _before.previousUserBalance = stakingRewards._balances(_getActor());
        _before.previousUserRewards = stakingRewards.rewards(_getActor());
        _before.previousRewardRate = stakingRewards.rewardRate();
    }

    function __after() internal {
        _after.afterRewardPerTokenStored = stakingRewards.rewardPerTokenStored();
        _after.afterUserBalance = stakingRewards._balances(_getActor());
        _after.afterUserRewards = stakingRewards.rewards(_getActor());
        _after.afterRewardRate = stakingRewards.rewardRate();

    }

    function _obtainTotalUsersBalance() internal view returns (uint256) {
        
        address[] memory actors = _getActors();
        uint256 totalBalance = 0;
        for (uint256 i = 0; i < actors.length; i++) {
            totalBalance += stakingRewards._balances(actors[i]);
        }
        return totalBalance;
    }

    function _obtainTotalUsersRewards() internal view returns (uint256) {
        
        address[] memory actors = _getActors();
        uint256 totalRewards = 0;
        for (uint256 i = 0; i < actors.length; i++) {
            totalRewards += stakingRewards.rewards(actors[i]);
        }
        return totalRewards;
    }
}