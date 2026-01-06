// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SavingsBank {

    address public owner;

    // Constructor runs only once
    constructor() {
        owner = msg.sender; // Makes the deployer as owner
    }

    // Deposits ETH into the contract
    function deposit() public payable {
        require(msg.value > 0, "Amount should be greater than zero");
    }

    // Get total balance of the contract
    function getBalance() public view returns (uint) {
        return address(this).balance;
    }

    // Withdraw specific amount (only owner)
    function withdraw(uint _amount) public {
        require(msg.sender == owner, "Only owner can withdraw");
        require(_amount <= address(this).balance, "Insufficient balance");

        payable(owner).transfer(_amount);
    }
}

