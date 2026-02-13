// SPDX-License-Identifier: MIT

pragma solidity ^0.8.20;

contract Bank {
    mapping(address => uint256) public balances ;
    
    event deposited(address indexed user,uint256 amount);
    event withdrawn(address indexed user,uint256 amount);

    function deposit() payable public {
        balances[msg.sender] += msg.value;
        emit deposited(msg.sender,msg.value);
    }

    function withdraw(uint256 amount) public {
        require(balances[msg.sender] >= amount,"insufficient balance");
        balances[msg.sender] -= amount;
        (bool success ,) = payable(msg.sender).call{value:amount}("");
        require(success , "Transaction failed");
        emit withdrawn(msg.sender,balances[msg.sender]);
    }

    function getDeposited() public view returns (uint256) {
        return balances[msg.sender];
    }

}
