// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Script} from "../lib/forge-std/src/Script.sol";
import {DevOpsTools} from "../lib/foundry-devops/src/DevOpsTools.sol";
import {FundMe} from "../src/FundMe.sol";
contract FundFundMe is Script{
    uint256 constant SEND_VALUE =0.01 ether;
    function run()external{
        address mostRecentDepoloyed= DevOpsTools.get_most_recent_deployment("FundMe", block.chainid);
        vm.broadcast();
        fundFundMe(mostRecentDepoloyed);
        vm.stopBroadcast();
    }

    function fundFundMe(address recentDeployedContract)public{
        FundMe(payable(recentDeployedContract)).fund{value: SEND_VALUE}();
        // console.log("fundad fund me with %s" ,SEND_VALUE);
    }
}

contract WithdrawFundMe is Script{
    uint256 constant SEND_VALUE =0.01 ether;
    function run()external{
        address mostRecentDepoloyed= DevOpsTools.get_most_recent_deployment("FundMe", block.chainid);
        vm.broadcast();
        FundFundMe(mostRecentDepoloyed);
        vm.stopBroadcast();
    }

    function withdrawFundMe(address recentDeployedContract)public{
        // vm.broadcast();
        FundMe(payable(recentDeployedContract)).withdraw();
        // vm.stopBroadcast();

    }
}