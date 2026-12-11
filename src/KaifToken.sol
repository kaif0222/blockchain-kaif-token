// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract KaifToken {
    string public name = "KAIF Token";
    string public symbol = "KAIf";
    uint8 public decimal = 18;
    uint256 public totalSupply = 10000 * 10 ** 18;

    mapping(address => uint256) public balanceOf;
    mapping(address => mapping(address => uint256)) public allowance;

    event Transfer(address from, address to, uint256 amount);

    constructor() {
        balanceOf[msg.sender] = totalSupply;
    }

    function transfer(address receiver, uint256 amount) public returns (bool) {
        require(receiver != address(0), "Invalid receiver");
        require(balanceOf[msg.sender] >= amount, "Insufficient token balance");

        balanceOf[msg.sender] -= amount;
        balanceOf[receiver] += amount;

        emit Transfer(msg.sender, receiver, amount);

        return true;
    }

    function approve(address spender, uint256 amount) public returns (bool) {
        require(balanceOf[msg.sender] >= amount, "You didn;t have enough money");
        require(spender != address(0), "Invalid address");

        allowance[msg.sender][spender] = amount;

        return true;
    }

    function transferFrom(address from, address to, uint256 amount) public returns (bool) {
        require(from != address(0), "Invalid sender");
        require(to != address(0), "Invalid receiver");

        require(allowance[from][msg.sender] >= amount, "Allowance exceeded");

        require(balanceOf[from] >= amount, "Insufficient owner balance");

        balanceOf[from] -= amount;
        balanceOf[to] += amount;

        allowance[from][msg.sender] -= amount;

        emit Transfer(from, to, amount);

        return true;
    }
}
