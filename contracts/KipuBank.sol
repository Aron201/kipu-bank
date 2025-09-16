// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title KipuBank
/// @notice A simple decentralized bank where users can deposit and withdraw ETH
/// @dev This contract is for educational purposes (Module 2 exam)

contract KipuBank {
    // ----------------------
    // Errors
    // ----------------------

    /// @notice Thrown when a deposit exceeds the global bank cap
    error BankCapExceeded();

    /// @notice Thrown when a withdrawal exceeds the per-transaction limit
    error WithdrawalLimitExceeded();

    /// @notice Thrown when a user tries to withdraw more than their balance
    error InsufficientBalance();

    /// @notice Thrown when a user deposits zero value
    error ZeroDepositsNotAllowed();

    error ZeroWithdrawalNotAllowed();

    // ----------------------
    // Events
    // ----------------------

    /// @notice Emitted when a deposit is successful
    event Deposit(address indexed user, uint256 amount);

    /// @notice Emitted when a withdrawal is successful
    event Withdrawal(address indexed user, uint256 amount);

    // ----------------------
    // State Variables
    // ----------------------

    /// @notice Maximum amount that can be deposited into the bank (global cap)
    uint256 public immutable bankCap;

    /// @notice Maximum withdrawal allowed per transaction
    uint256 public immutable withdrawLimit;

    /// @notice Tracks the total ETH deposited in the bank
    uint256 public totalDeposits;

    /// @notice Number of deposits made
    uint256 public depositsCount;

    /// @notice Number of withdrawals made
    uint256 public withdrawalsCount;

    /// @notice Mapping of user addresses to their personal balance
    mapping(address => uint256) private balances;

    // ----------------------
    // Constructor
    // ----------------------

    /// @param _bankCap The maximum total amount of ETH allowed in the bank
    /// @param _withdrawLimit The maximum withdrawal per transaction
    constructor(uint256 _bankCap, uint256 _withdrawLimit) {
        bankCap = _bankCap;
        withdrawLimit = _withdrawLimit;
    }

    // ----------------------
    // Modifiers
    // ----------------------

    /// @notice Ensures the withdrawal does not exceed the per-transaction limit
    /// @param amount The withdrawal amount requested
    modifier validWithdrawal(uint256 amount) {
        if (amount > withdrawLimit) {
            revert WithdrawalLimitExceeded();
        }
        _;
    }

    // ----------------------
    // External Functions
    // ----------------------

    /// @notice Allows a user to deposit ETH into their balance
    /// @dev Must respect the global bank cap
    function deposit() external payable {
        if(msg.value == 0){
            revert();
        }

        if(totalDeposits + msg.value > bankCap){
            revert BankCapExceeded();
        }

        balances[msg.sender] += msg.value;
        totalDeposits += msg.value;

        depositsCount++;

        emit Deposit(msg.sender, msg.value);
    }

    /// @notice Allows a user to withdraw ETH from their balance
    /// @param amount The amount to withdraw
    function withdraw(uint256 amount) external validWithdrawal(amount) {
        if (amount == 0){
            revert ZeroWithdrawalNotAllowed();
        }

        uint256 userBalance = balances[msg.sender];

        if(userBalance < amount){
            revert InsufficientBalance();
        }

        balances[msg.sender] = userBalance - amount;
        withdrawalsCount++;

        _safeTransfer(msg.sender, amount);

        emit Withdrawal(msg.sender, amount);
    }

    /// @notice View function to check a user’s balance
    /// @param user The address of the user
    /// @return balance The ETH balance of the user
    function getBalance(address user) external view returns (uint256 balance) {
        return balances[user];
    }

    // ----------------------
    // Private Functions
    // ----------------------

    /// @dev Handles the safe transfer of ETH
    function _safeTransfer(address to, uint256 amount) private {
        (bool success, ) = to.call{value: amount}("");
        require(success, "ETH Transfer failed");
    }
}

