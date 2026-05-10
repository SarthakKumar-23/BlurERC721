// SPDX-License-Identifier: MIT

pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {Blur} from "../src/Blur.sol";

contract BlurTest is Test {
    Blur private blur;
    address private owner = address(0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266);
    address private user = address(0x70997970C51812dc3A010C7d01b50e0d17dc79C8);

    function setUp() public {
        blur = new Blur(owner);
    }

    function testMint() public {
        vm.prank(owner);
        blur.safeMint(user, 1);
        assertEq(blur.ownerOf(1), user);
    }

    function testPause() public {
        vm.prank(owner);
        blur.pause();
        vm.expectRevert();
        blur.safeMint(user, 2);
    }

    function testUnpause() public {
        vm.prank(owner);
        blur.pause();
        vm.prank(owner);
        blur.unpause();
        vm.prank(owner);
        blur.safeMint(user, 3);
        assertEq(blur.ownerOf(3), user);
    }

    function testBurn() public {
        vm.prank(owner);
        blur.safeMint(user, 4);
        vm.prank(user);
        blur.burn(4);
        vm.expectRevert();
        blur.ownerOf(4);
    }
}