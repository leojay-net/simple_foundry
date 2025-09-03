// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test, console} from "forge-std/Test.sol";
import {SimpleStorage} from "../src/SimpleStorage.sol";

contract SimpleStorageTest is Test {
    SimpleStorage internal store;

    function setUp() public {
        store = new SimpleStorage();
    }

    function test_SetAndGet() public {
        store.set(42);
        assertEq(store.get(), 42);
    }

    function test_Increment() public {
        // default is 0
        assertEq(store.get(), 0);
        store.increment();
        assertEq(store.get(), 1);
    }

    function test_Reset() public {
        store.set(123);
        store.reset();
        assertEq(store.get(), 0);
    }

    function testFuzz_Set(uint256 x) public {
        store.set(x);
        assertEq(store.get(), x);
    }

    function test_EventEmittedOnSet() public {
        vm.expectEmit();
        emit SimpleStorage.ValueChanged(7);
        store.set(7);
    }

    function test_EventEmittedOnIncrement() public {
        vm.expectEmit();
        // After increment from 0 -> 1
        emit SimpleStorage.ValueChanged(1);
        store.increment();
    }

    function test_EventEmittedOnReset() public {
        store.set(5);
        vm.expectEmit();
        emit SimpleStorage.ValueChanged(0);
        store.reset();
    }
}
