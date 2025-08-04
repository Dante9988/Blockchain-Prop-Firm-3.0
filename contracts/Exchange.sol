// SPDX-License-Identifier: MIT
pragma solidity ^0.8.15;

import "./AccountBalance.sol";

contract Exchange {
    AccountBalance public accountBalance;
    
    // Mock price feed
    mapping(address => uint256) public prices;
    
    // Leverage settings
    uint256 public constant MAX_LEVERAGE = 100; // 100x max
    mapping(address => uint256) public userLeverage; // User's chosen leverage
    
    event PositionOpened(address indexed user, address indexed token, bool isLong, uint256 amount, uint256 leverage, uint256 price);
    event LeverageSet(address indexed user, uint256 leverage);
    
    constructor(address _accountBalance) {
        accountBalance = AccountBalance(_accountBalance);
    }
    
    function setPrice(address token, uint256 price) external {
        prices[token] = price;
    }
    
    function setLeverage(uint256 leverage) external {
        require(leverage <= MAX_LEVERAGE, "Leverage too high");
        userLeverage[msg.sender] = leverage;
        emit LeverageSet(msg.sender, leverage);
    }
    
    function openPosition(address token, bool isLong, uint256 amount, uint256 price) external {
        // TODO: Implement leveraged position opening
        // 1. Get user's leverage
        uint256 leverage = userLeverage[msg.sender];
        // 2. Calculate leveraged position: amount * leverage
        uint256 leveragedAmount = amount * leverage;
        // 3. Check margin requirements
        require(accountBalance.getTotalPositionValue(msg.sender, token) + leveragedAmount <= accountBalance.getTotalPositionValue(msg.sender, token), "Margin requirements not met");
        // 4. Update account balance with leveraged position
        accountBalance.updatePosition(msg.sender, token, leveragedAmount, price);
        // 5. Emit event
        emit PositionOpened(msg.sender, token, isLong, amount, leverage, price);
    }
    
    function closePosition(address token) external {
        // TODO: Implement position closing with leverage
        // 1. Calculate PnL with leverage
        // 2. Update account balance
        // 3. Handle margin calls if needed
    }
} 
