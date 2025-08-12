// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "forge-std/Script.sol";
import "forge-std/console2.sol";
import {HelloWorld} from "../src/HelloWorld.sol";

contract DeployHello is Script {
    function run() external {
        vm.startBroadcast(); // 用命令行传入的私钥开始广播交易
        HelloWorld hello = new HelloWorld("Hello, Web3!");
        vm.stopBroadcast();

        console2.log("HelloWorld deployed at:", address(hello));
    }
}
