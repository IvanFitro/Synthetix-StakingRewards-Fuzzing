// SPDX-License-Identifier: GPL-2.0
pragma solidity ^0.8.0;

import {Asserts} from "@chimera/Asserts.sol";
import {BeforeAfter} from "./BeforeAfter.sol";
import "src/dependencies/IERC20.sol";
import "src/dependencies/SafeMath.sol";


abstract contract Properties is BeforeAfter, Asserts {

    using SafeMath for uint256;

    //-------------GLOBAL PROPERTIES-------------//
    function property_userRewardPerTokenPaid_OnlyIncreases() public {
        gte(
            _after.afterRewardPerTokenStored,
            _before.previousRewardPerTokenStored,
            "rewardPerTokenStored should only increase or stay the same"
        );
    }

    function property_userStake_OnlyIncreases() public {
        if (currentOp == OpType.STAKE) {
            gte(_after.afterUserBalance, _before.previousUserBalance, "user balance should increase after staking");
        }
    }

    function property_userWithdraw_OnlyDecreases() public {
        if (currentOp == OpType.WITHDRAW) {
            lte(_after.afterUserBalance, _before.previousUserBalance, "user balance should decrease after withdrawing");
        }
    }

    function property_claimRewards_balanceAlwaysZero() public {
        if (currentOp == OpType.CLAIMREWARDS) {
            eq(stakingRewards.rewards(_getActor()), 0, "claiming rewards not set to 0");
        }
    }

    function property_totalSupply_EqualsSumOfUserBalances() public {
        uint256 totalUsersBalance = _obtainTotalUsersBalance();
        eq(stakingRewards.totalSupply(), totalUsersBalance, "total supply should equal sum of user balances");
    }

    function property_rewardPerTokenStored_OnlyChangesOnStakeWithdrawOrClaim() public {
        if (currentOp != OpType.STAKE && currentOp != OpType.WITHDRAW && 
            currentOp != OpType.CLAIMREWARDS && currentOp != OpType.NOTIFYREWARDS
            && currentOp != OpType.EXIT) {
            eq(
                _after.afterRewardPerTokenStored,
                _before.previousRewardPerTokenStored,
                "rewardPerTokenStored should not change if not staking, withdrawing or claiming rewards"
            );
        }
    }

    function property_usersRewardsOnlyIncreases_IfNoWithdraw() public {
        if (currentOp != OpType.EXIT && currentOp != OpType.CLAIMREWARDS) {
            gte(
                _after.afterUserRewards,
                _before.previousUserRewards,
                "rewards should only increase if not withdrawing"
            );
        }
    }

    function property_ifTotalSupplyZero_TotalUserBalancesZero() public {
        if (stakingRewards.totalSupply() == 0) {
            uint256 totalUsersBalance = _obtainTotalUsersBalance();
            eq(totalUsersBalance, 0, "totalSupply is Zero but totalUsersBalance not");
        }
    }

    function property_ifTotalSupplyNonZero_TotalUserBalancesNonZero() public {
        if (stakingRewards.totalSupply() != 0) {
            uint256 totalUsersBalance = _obtainTotalUsersBalance();
            gt(totalUsersBalance, 0, "totalSupply not Zero but totalUsersBalance is Zero");
        }
    }

    function property_stakingSolvency() public {
        IERC20 StakingToken = stakingRewards.stakingToken();
        gte(StakingToken.balanceOf(address(stakingRewards)), stakingRewards.totalSupply(), "insolvent: cannot cover all stakes");
    }

    function property_rewardsSolvency() public {
        IERC20 RewardsToken = stakingRewards.rewardsToken();
        uint256 totalUsersRewards = _obtainTotalUsersRewards();
        gte(RewardsToken.balanceOf(address(stakingRewards)), totalUsersRewards, "insolvent: cannot cover all rewards");
    }

    function property_rewardsPerTokenOnlyIncreases() public {
        gte(_after.afterRewardPerTokenStored, _before.previousRewardPerTokenStored, "rewardPerTokenStored should only increase or stay the same");
    }

    function property_userRewardPerTokenPaid_alwaysLess_rewardPerTokenStored() public {
        lte(
            stakingRewards.userRewardPerTokenPaid(_getActor()),
            stakingRewards.rewardPerTokenStored(),
            "userRewardPerTokenPaid should always be less than or equal to rewardPerTokenStored"
        );
    }

    function property_zeroRewards_zeroBalnce_callingExit() public {
        if(currentOp == OpType.EXIT) {
            eq(_after.afterUserRewards, 0, "user rewards should be zero after calling exit");
            eq(_after.afterUserBalance, 0, "user balance should be zero after calling exit");
        }
    }

    
}