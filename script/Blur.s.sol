// SPDX-License-Identifier: MIT

pragma solidity ^0.8.20;

import {Script} from "forge-std/Script.sol";
import {Blur} from "../src/Blur.sol";

contract DeployBlur is Script {
    function run() public {
        uint256 privateKey = vm.envUint("PRIVATE_KEY");
        address deployer = vm.addr(privateKey);
        vm.startBroadcast(privateKey);
        Blur blur = new Blur(deployer);
        vm.stopBroadcast();
    }
}