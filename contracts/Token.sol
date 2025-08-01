// SPDX-License-Identifier: MIT
pragma solidity ^0.8.15;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract Token is ERC20, Ownable {
    mapping(address => bool) public whitelisted;
    
    event AddressWhitelisted(address indexed account, bool status);

    modifier onlyWhitelistedOrOwner() {
        require(whitelisted[msg.sender] || owner() == msg.sender, "Not whitelisted or owner");
        _;
    }

    constructor(
        string memory name,
        string memory symbol
    ) ERC20(name, symbol) Ownable(msg.sender) {
        // Mint initial supply of 100 million tokens to the contract deployer
        // Since ERC20 uses 18 decimals by default, we multiply by 10^18
        //_mint(msg.sender, 100_000_000 * 10**decimals());
        // Add deployer to whitelist
        whitelisted[msg.sender] = true;
        emit AddressWhitelisted(msg.sender, true);
    }

    /**
     * @dev Add or remove an address from whitelist
     * @param account Address to modify whitelist status
     * @param status New whitelist status
     */
    function setWhitelistStatus(address account, bool status) external onlyOwner {
        require(account != address(0), "Invalid address");
        whitelisted[account] = status;
        emit AddressWhitelisted(account, status);
    }

    /**
     * @dev Creates `amount` new tokens and assigns them to `account`.
     * @param account The address to receive the minted tokens
     * @param amount The amount of tokens to mint
     */
    function mint(address account, uint256 amount) external onlyWhitelistedOrOwner {
        _mint(account, amount);
    }

    /**
     * @dev Destroys `amount` tokens from the caller's account
     * @param amount The amount of tokens to burn
     */
    function burn(uint256 amount) external {
        _burn(msg.sender, amount);
    }

    /**
     * @dev Destroys `amount` tokens from `account`
     * @param account The address to burn tokens from
     * @param amount The amount of tokens to burn
     */
    function burnFrom(address account, uint256 amount) external {
        uint256 currentAllowance = allowance(account, msg.sender);
        require(currentAllowance >= amount, "ERC20: burn amount exceeds allowance");
        unchecked {
            _approve(account, msg.sender, currentAllowance - amount);
        }
        _burn(account, amount);
    }

    /**
     * @dev Check if an address is whitelisted
     * @param account Address to check
     * @return bool Whitelist status
     */
    function isWhitelisted(address account) external view returns (bool) {
        return whitelisted[account];
    }
} 
