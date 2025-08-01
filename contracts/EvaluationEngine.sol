// SPDX-License-Identifier: MIT

pragma solidity ^0.8.15;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
contract EvaluationEngine is Ownable {
    struct Challenge {
        uint256 startTime;
        uint256 duration;
        uint256 profitTarget;
        uint256 dailyDrawdown;
        uint256 maxDrawdown;
        uint256 cumulativePnl;
        uint256 currentBalance;  // Track current balance
        uint256 initialBalance;
        bool active;
        bool passed;
    }
    IERC20 public token;
    mapping(address => Challenge) public challenges;
    uint256 public entryFee;

    event ChallengeStarted(address indexed user, uint256 indexed startTime);
    event ChallengeEnded(address indexed user, uint256 indexed endTime, uint256 indexed profit);
    event ChallengeFailed(address indexed user, uint256 indexed endTime, uint256 indexed loss);
    event ChallengePassed(address indexed user, uint256 indexed endTime, uint256 indexed profit);


    // We can add different tokens
    constructor(address _token, uint256 _entryFee) Ownable(msg.sender) {
        token = IERC20(_token);
        entryFee = _entryFee;
    }

    function decimalsToWei(uint256 value) internal pure returns (uint256) {
        return value * 10**18;
    }

    function startChallenge() external payable {
        // Check if challenge is already active
        require(!challenges[msg.sender].active, "Challenge already active");
        // Check if ETH payment is provided
        if (msg.value > 0) {
            require(msg.value == entryFee, "Invalid ETH entry fee");
        } else {
            // Token payment
            require(token.transferFrom(msg.sender, address(this), entryFee), "Token transfer failed");
        }

        // We can add different durations and profit targets
        challenges[msg.sender] = Challenge({
            startTime: block.timestamp,
            duration: 30 days,
            profitTarget: decimalsToWei(5000),
            dailyDrawdown: decimalsToWei(2000),
            maxDrawdown: decimalsToWei(4000),    
            cumulativePnl: 0,
            currentBalance: decimalsToWei(100000),
            initialBalance: decimalsToWei(100000),
            active: true,
            passed: false
        });
        emit ChallengeStarted(msg.sender, block.timestamp);
    }

    


}