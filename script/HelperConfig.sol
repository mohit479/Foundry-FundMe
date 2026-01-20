// Deploy mock when we are at local anvil chain
// Keep track of contract address across diffrent chains
// like sepolia ETH/USD
//      mainnet ETH/USD

// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Script} from "forge-std/Script.sol";
import {MockV3Aggregator} from "../test/mock/MockV3Aggregator.sol";

contract HelperConfig is Script{

    uint8 private constant DECIMAL = 8;                              
    int256 private constant INITIAL_PRICE=2000e8;    
                                                                    
    NetWorkConfig public activeNetWorkConfig;
    
        struct NetWorkConfig {
            address priceFeed;
        }


        constructor(){
            if (block.chainid==11155111) {
                activeNetWorkConfig=getSepoliaEathConfig();
            }
            else{
                activeNetWorkConfig=getorCreateAnvilEthConfig();
            }
        }
        function getSepoliaEathConfig()public pure returns(NetWorkConfig memory){
            //Price Feed address
            NetWorkConfig memory sepoliaConfig = NetWorkConfig({priceFeed:0x694AA1769357215DE4FAC081bf1f309aDC325306});
            return sepoliaConfig;
        }

        function getorCreateAnvilEthConfig()public returns(NetWorkConfig memory)
        {
            if(activeNetWorkConfig.priceFeed!= address(0)){
                return activeNetWorkConfig;
            }
            //Pirce Feed adress

            //What to do 
            // 1. Deploy the mock
            // 2. Return the mock addresss
            vm.startBroadcast();
            MockV3Aggregator mockPriceFeed =new MockV3Aggregator(DECIMAL,INITIAL_PRICE);
            vm.stopBroadcast();
            
            NetWorkConfig memory anvilConfig = NetWorkConfig({priceFeed:address(mockPriceFeed)});
            return anvilConfig;
        }
    
}



