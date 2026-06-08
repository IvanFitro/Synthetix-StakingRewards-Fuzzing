// SPDX-License-Identifier: GPL-2.0
pragma solidity ^0.8.0;

// Chimera deps
import {BaseSetup} from "@chimera/BaseSetup.sol";
import {vm} from "@chimera/Hevm.sol";

// Managers
import {ActorManager} from "@recon/ActorManager.sol";
import {AssetManager} from "@recon/AssetManager.sol";

// Helpers
import {Utils} from "@recon/Utils.sol";

// Your deps
import "src/StakingRewards.sol";

abstract contract Setup is BaseSetup, ActorManager, AssetManager, Utils {
    StakingRewards stakingRewards;
    
    /// === Setup === ///
    /// This contains all calls to be performed in the tester constructor, both for Echidna and Foundry
    function setup() internal virtual override {
        stakingRewards = new StakingRewards(
            address(this),
            address(this),
            address(_newAsset(18)),
            address(_newAsset(18))
        );

        //actors
        _addActor(address(0x1234));
        _addActor(address(0x5678));
        _addActor(address(0x9ABC));

        address[] memory approvalArray = new address[](1);
        approvalArray[0] = address(stakingRewards);
        _finalizeAssetDeployment(_getActors(), approvalArray, type(uint88).max); 

    }

    /// === MODIFIERS === ///
    /// Prank admin and actor
    
    modifier asAdmin {
        vm.prank(address(this));
        _;
    }

    modifier asActor {
        vm.prank(address(_getActor()));
        _;
    }
}