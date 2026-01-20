//SPDX-Licencse-Identifier:MIT
pragma solidity ^0.8.6;

import {Test} from "forge-std/Test.sol";
import {FundMe} from "../../src/FundMe.sol";
import {DeployFundMe} from "../../script/DeployFundMe.s.sol";
import {FundFundMe,WithdrawFundMe} from "../../script/Intraction.sol";

contract FundMeTestIntigration is Test{

    FundMe fundMe;
    address USER =makeAddr("user");
    uint constant SEND_VALUE=0.1 ether;
    uint constant STARTING_BALANCE=10 ether;


    function setUp()external{
        DeployFundMe deployFundMe =new DeployFundMe();
        fundMe=deployFundMe.run();
        vm.deal(USER,STARTING_BALANCE);
    }

   function testUserCanFundIntraction() public {
    FundFundMe fundFundMe = new FundFundMe();
    vm.deal(address(fundFundMe), SEND_VALUE);

    // Fund works
    fundFundMe.fundFundMe(address(fundMe));

    // --- IMPORTANT PART ---
    address owner = fundMe.getOwner(); // <-- get the real owner

    vm.prank(owner);   // impersonate owner
    fundMe.withdraw(); // withdraw directly

    assertEq(address(fundMe).balance, 0);
}


}