// SPDX-License-Identifier: MIT
pragma solidity ^0.8.15;

import "@openzeppelin/contracts/access/Ownable.sol";

interface IAccountBalance {
    function getTotalPositionValue(address user, address baseToken) external view returns (uint256);
}

contract AccountBalance is IAccountBalance, Ownable {
    constructor() Ownable(msg.sender) {}
    // Position tracking
    mapping(address => mapping(address => uint256)) public positions;
    mapping(address => mapping(address => uint256)) public entryPrices;
    
    // Access control
    mapping(address => bool) public authorizedCallers;
    
    // Events
    event PositionUpdated(address indexed user, address indexed token, uint256 amount, uint256 price);
    event AuthorizedCallerSet(address indexed caller, bool authorized);
    
    modifier onlyAuthorized() {
        require(authorizedCallers[msg.sender] || msg.sender == owner(), "Not authorized");
        _;
    }
    
    function setAuthorizedCaller(address caller, bool authorized) external onlyOwner {
        authorizedCallers[caller] = authorized;
        emit AuthorizedCallerSet(caller, authorized);
    }
    
    function updatePosition(address user, address token, uint256 amount, uint256 price) external onlyAuthorized {
        positions[user][token] += amount;
        entryPrices[user][token] = price;
        emit PositionUpdated(user, token, amount, price);
    }
    
    function getTotalPositionValue(address user, address baseToken) external view override returns (uint256) {
        return positions[user][baseToken] * entryPrices[user][baseToken];
    }
}