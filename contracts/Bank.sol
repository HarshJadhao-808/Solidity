// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Bank {

    uint256 public totalBalance;

    mapping(address => uint256) public balances;

    // Deposit ETH into contract
    function deposit() public payable {
        balances[msg.sender] += msg.value;
        totalBalance += msg.value;
    }

    // Withdraw ETH
    function withdraw(uint256 _amount) public {
        require(balances[msg.sender] >= _amount, "Insufficient balance");

        balances[msg.sender] -= _amount;
        totalBalance -= _amount;

        payable(msg.sender).transfer(_amount);
    }

    // View contract balance
    function getContractBalance() public view returns (uint256) {
        return address(this).balance;
    }
}
