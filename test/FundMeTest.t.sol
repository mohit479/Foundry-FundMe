//SPDX-Licencse-Identifier:MIT
pragma solidity ^0.8.6;

import {Test , console} from "forge-std/Test.sol";
import {FundMe} from "../src/FundMe.sol";
import {DeployFundMe} from "../script/DeployFundMe.s.sol";

contract FundMeTest is Test{

    FundMe fundMe;
    address USER =makeAddr("user");
    uint constant SEND_VALUE=0.1 ether;
    uint constant STARTING_BALANCE=10 ether;


    function setUp()external{
        DeployFundMe deployFundMe =new DeployFundMe();
        fundMe=deployFundMe.run();
        vm.deal(USER,STARTING_BALANCE);
        // fundMe=new FundMe(0x694AA1769357215DE4FAC081bf1f309aDC325306);
    }

    function testMinIsFive()public{
        assertEq(fundMe.MINIMUM_USD() ,5e18);

    }

    function testOwnerIsMsgSender()public{
        console.log(fundMe.getOwner());
        assertEq(fundMe.getOwner(), msg.sender);
    }

    function testPriceFeedVersionIsAccurate()public{
        uint256 version = fundMe.getVersion();
        assertEq(version, 4);
    }

    function testFundFailWithoutEnoughETH()public
    {
        vm.expectRevert();
        fundMe.fund();
    }

    // function testFundUpdatesFundedDataStructure()public{
    //     fundMe.fund{value:10e18}();

    //     uint256 amountFundad= fundMe.getAddressToAmountFunded(msg.sender);
    //     assertEq(amountFundad, 10e18);
    // }


    function testFundUpdatesFundedDataStructure() public {
    vm.prank(USER);
    fundMe.fund{value: SEND_VALUE}();
    uint256 amountFunded = fundMe.getAddressToAmountFunded(USER);
    assertEq(amountFunded , SEND_VALUE);
    }

    function testAddsFunderToArrayOfFunders()public {
        vm.prank(USER);
        fundMe.fund{value:SEND_VALUE}();
        assertTrue(fundMe.getFunders(0)==USER);
    }

    function onlyOwnerCanWithdraw()public funded{
        vm.expectRevert();
        vm.prank(USER);
        fundMe.withdraw();
    }


    function testWithdrawWithSingloFunder()public funded{
        uint startingOwnerBallance = fundMe.getOwner().balance;  //100
        uint startingFundMeBalance = address(fundMe).balance;    // 50
        
        vm.prank(fundMe.getOwner());
        fundMe.withdraw();

        uint endingOwnerBallance= fundMe.getOwner().balance; //150
        uint endingFundMeBalance = address(fundMe).balance;   //0

        assertEq(endingFundMeBalance,0);
        assertEq(startingOwnerBallance+startingFundMeBalance, endingOwnerBallance);
    }

    function testWithdrawWithMultipalFunder()public{
        

        for(uint160 i=1 ;i<=10 ;i++){
            hoax(address(i),SEND_VALUE);
            fundMe.fund{value:SEND_VALUE}();
        }

        uint initialBalanceOfOwner= fundMe.getOwner().balance;
        uint initialBalanceOfFunMe= address(fundMe).balance;

        vm.startPrank(fundMe.getOwner());
        fundMe.withdraw();
        vm.stopPrank();

        uint currentBalanceOfOwner = fundMe.getOwner().balance;
        uint currentBalanceOfFunMe =address(fundMe).balance;
        assertEq(initialBalanceOfOwner+initialBalanceOfFunMe,currentBalanceOfOwner);
        assert(currentBalanceOfFunMe==0);
    }

    modifier funded() {
        vm.prank(USER);
        fundMe.fund{value:SEND_VALUE}();
        _;
    }

}