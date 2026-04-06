// Style Guide

// Layout Of Contract
// Version
// Import Statements
// Errors
// Interfaces,libraries,Contracts
// Type Declarations
// State Variables
// Events
// Modifiers
// Functions

// Layout Of Functions
// 1. Constructor
// 2. Receive Function (if exists)
// 3. Fallback Function (if exists)
// 4. External Functions
// 5. Public Functions
// 6. Internal Functions
// 7. Private Functions
// 8. View/Pure Functions

// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

/**
 * @title Raffle a Simple Raffle Contract
 * @author Sahariar Kabir
 * @notice This contract allows users to enter a raffle by paying a fee, and a winner is randomly selected.
 * @dev A simple raffle contract where users can enter by paying a fee, and a winner is randomly selected.
 */
contract Raffle {
    /* Errors */
    error Raffle__SendMoreToEnterRaffle(); 

    uint256 private immutable i_entranceFee;
    // @dev duration of the raffle in seconds
    uint256 private immutable i_interval;
    address payable[] private s_players;
    uint256 private s_lastTimeStamp; 

    /* Events */
    event RaffleEntered(address indexed player);

    constructor(uint256 entranceFee , uint256 interval) {
        i_entranceFee = entranceFee; 
        i_interval = interval;
        s_lastTimeStamp = block.timestamp;
    }

    function enterRaffle() external payable {
        if (msg.value < i_entranceFee) {
            revert Raffle__SendMoreToEnterRaffle();
        }
        s_players.push(payable(msg.sender));
        emit RaffleEntered(msg.sender);
    }

    function pickWinner() external {

        if((block.timestamp - s_lastTimeStamp) < i_interval){
            revert();
        } 

    }

    function getEntranceFee() external view returns (uint256) {
        return i_entranceFee; // Return the entrance fee
    }
}
