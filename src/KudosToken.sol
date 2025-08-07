//spdx-License-Identifier: MIT
pragma solidity ^0.8.24;

import "openzeppelin-contracts/contracts/access/Ownable.sol";

contract KudosToken is Ownable {
    //todo
    

    mapping(address => uint256) public balanceOf;

    event Minted(address indexed to, uint256 amount,string reason);

    event Burn(address indexed from, uint256 amount,string reason);


    function mint(address to, uint256 amount, string memory reason) external onlyOwner{
        require(to != address(0), "Zero address ko mint nahi kar sakte");
        require(amount > 0, "Amount zero se bda hona chahiye");
        balanceOf[to] += amount;
        emit Minted(to, amount, reason);
    }

    function burn(address from, uint256 amount, string memory reason) external onlyOwner{
        require(from != address(0), "Zero address ko burn nahi kar sakte");
        require(amount > 0, "Amount should be greater than zero");
        require(balanceOf[from] >= amount, "Insufficient balance");
        balanceOf[from] -= amount;
        emit Burn(from, amount, reason);

    }
    
}