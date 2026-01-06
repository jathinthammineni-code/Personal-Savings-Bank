# Personal Savings Bank

## About
This is a simple Solidity smart contract.
It works like a savings bank where Ether can be stored safely.

## Owner
The owner of the contract is the person who deploys it.
The owner address is saved using `msg.sender`.

## Deposit
Anyone can deposit Ether into this contract by calling the `deposit()` function.

## Withdraw
Only the owner is allowed to withdraw Ether from the contract.
This is checked using a `require` condition.

## Balance
The total Ether stored in the contract can be seen using the `getBalance()` function.
