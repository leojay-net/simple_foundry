// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

/// @title SimpleStorage
/// @notice A minimal contract to learn state variables, functions, and events
contract SimpleStorage {
    // State variable stored on-chain
    uint256 private value;

    // Emitted every time the value changes
    event ValueChanged(uint256 newValue);

    /// @notice Store a new value
    /// @param newValue The number to store
    function set(uint256 newValue) external {
        value = newValue;
        emit ValueChanged(newValue);
    }

    /// @notice Read the last stored value
    function get() external view returns (uint256) {
        return value;
    }

    /// @notice Increase the stored value by 1
    function increment() external {
        value += 1; // In Solidity >=0.8, overflows revert automatically
        emit ValueChanged(value);
    }

    /// @notice Reset the value back to zero
    function reset() external {
        value = 0;
        emit ValueChanged(0);
    }
}
