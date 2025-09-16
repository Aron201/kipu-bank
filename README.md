# kipu-bank

KipuBank

KipuBank is a smart contract written in Solidity that allows users to deposit and withdraw ETH into their personal vaults, enforcing a fixed withdrawal limit per transaction.
This project was developed as part of the Module 2 – Smart Contract Development with Solidity exam.

Features

- Users can deposit ETH into their personal vault.

- Users can withdraw ETH up to a predefined per-transaction limit (withdrawLimit).

- Withdrawals are only allowed if the user has enough balance.

- Functions are available to check individual balances and the overall contract balance.

Contract Structure

- State Variables

    - withdrawLimit: immutable maximum withdrawal limit per transaction.

    - balances: mapping that stores each user’s current balance.

- Functions

    - deposit() external payable: allows a user to deposit ETH into their vault.

    - withdraw(uint256 amount) external: allows a user to withdraw ETH, enforcing both the withdrawal limit and available balance.

    - getBalance(address user) external view: returns the balance of a given user.

    - getBankBalance() external view: returns the total ETH held by the contract.

Deployment Instructions

- Open Remix Ethereum IDE

- Create a new file under /contracts/KipuBank.sol.

- Paste the smart contract code.

- Compile with Solidity version 0.8.30 or higher.

- In Deploy & Run Transactions:

    - Select Injected Provider (MetaMask).

    - Choose a testnet (e.g., Sepolia or Goerli).

    - Set the _withdrawLimit parameter (example: 1000000000000000000 for 1 ETH).

    - Click Deploy.

Interacting with the Contract

After deployment, the contract can be used directly in Remix:

- Deposit ETH

    - Call deposit().

    - Enter an amount in the Value (ETH) field.

    - Confirm the transaction.

- Withdraw ETH

    - Call withdraw(amount).

    - Example: withdraw(500000000000000000) withdraws 0.5 ETH.

- Check balances

    - getBalance(userAddress) returns the balance of the specified user.

    - getBankBalance() returns the total ETH stored in the contract.

Contract Address (Testnet)

- Testnet: Sepolia

- Address: 0x.... (to be updated after deployment)

- Source code verified on Etherscan Sepolia

Best Practices Applied

- require statements with clear error messages.

- Follows the checks-effects-interactions security pattern.

- Uses view functions for gas-free balance queries.

- Clean and documented code following naming conventions.

About the Project

This smart contract is part of the Web3 Developer Portfolio, serving as a foundation for future improvements in advanced modules.
It demonstrates:

- Practical application of Solidity fundamentals.

- Security in ETH transfers.

- Professional documentation and GitHub presentation.