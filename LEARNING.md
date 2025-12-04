# Nikirum (NIK) ERC-20 Token

**Nikirum (NIK)** is a fully manual ERC-20 token implemented in Solidity without using OpenZeppelin or external libraries.  
This project provides a clear understanding of how ERC-20 tokens work internally inside the Ethereum Virtual Machine (EVM).  
It includes metadata, supply management, balances, transfers, and allowance-based operations — all built from scratch for learning.

---

## Token Details

| Property | Value |
|----------|--------|
| **Name** | Nikirum |
| **Symbol** | NIK |
| **Decimals** | 18 |
| **Total Supply** | 1,000,000 × 10¹⁸ NIK |
| **Initial Supply Holder** | `0xFeB29e5a3a6F75cce4E47BA232a8901C722D8bb6` |

All tokens are minted to the **developer address** during contract deployment.

---

##  What Is ERC-20?

ERC-20 (**Ethereum Request for Comment 20**) is the most widely used **token standard** on Ethereum.  
It defines common rules so all tokens behave predictably across:

- Wallets (MetaMask, Coinbase Wallet, TrustWallet)
- Decentralized exchanges
- Smart contracts
- DApps & DeFi protocols

### Mandatory ERC-20 Functions

- `totalSupply()`
- `balanceOf(address)`
- `transfer(address,uint256)`
- `transferFrom(address,address,uint256)`
- `approve(address,uint256)`
- `allowance(address,address)`

### Optional Metadata

- `name()`
- `symbol()`
- `decimals()`

### Standard Events

- `Transfer`
- `Approval`

These events allow explorers and wallets to track token activity.

---

## Features Implemented in This Contract

- Full ERC-20 token behavior implemented manually
- Secure `_transfer()` internal function
- Prevents sending to zero address
- Prevents approving zero address
- Nested `allowances` mapping for spender permissions
- Supports `increaseAllowance()` and `decreaseAllowance()`
- Standard `Transfer` and `Approval` events
- Initial supply minted to a developer wallet on deployment
- No external libraries → Ideal for learning ERC-20 internals

---

## Contract File

`nik_token.sol`  
Contains the complete implementation of the Nikirum (NIK) ERC-20 token.

---

## Deployment Instructions (Remix IDE)

Follow these steps to deploy the token:

1. Go to **https://remix.ethereum.org**
2. Click **Create New File** → name it `nik_token.sol`
3. Paste the full token contract code
4. Go to **Solidity Compiler**
   - Select version **0.8.30**
   - Click **Compile nik_token.sol**
5. Open **Deploy & Run Transactions**
   - Environment Options:
     - **Remix VM** (local testing)
     - **Injected Provider / MetaMask** (real networks)
6. Select contract: **nik**
7. Click **Deploy**

### After Deployment

- Developer wallet receives **1,000,000 × 10¹⁸ NIK**
- You can now interact with the token in the Remix interface:
  - `balanceOf(address)`
  - `transfer()`
  - `approve()`
  - `transferFrom()`
  - `allowance()`

---

## Purpose of This Project

This contract is intentionally built *without* OpenZeppelin to help developers understand:

- How balances are tracked
- How approvals work internally
- How `transferFrom` consumes allowances
- Why events are required
- How ERC-20 maintains compatibility across the ecosystem

It acts as a perfect educational resource for blockchain beginners and students learning Solidity.


