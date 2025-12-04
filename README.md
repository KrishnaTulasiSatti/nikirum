# NIK Token (NIK) -- ERC‑20 Token

NIK is a fully functional ERC‑20 token deployed on an
Ethereum‑compatible blockchain.\
This project manually implements core ERC‑20 logic without importing
OpenZeppelin or any external libraries.\
It is designed for learning, transparency, and demonstration of how
ERC‑20 works internally.

------------------------------------------------------------------------

## Token Details

  Property               Value
  ---------------------- --------------------------------------------
  **Name**               Nikirum
  **Symbol**             NIK
  **Decimals**           18
  **Total Supply**       1,000,000 NIK
  **Deployer Address**   0xFeB29e5a3a6F75cce4E47BA232a8901C722D8bb6

------------------------------------------------------------------------

## Features Implemented

### Full ERC‑20 Standard

-   `transfer()`
-   `approve()`
-   `allowance()`
-   `transferFrom()`

### Minting Logic

-   Full supply minted to developer wallet during deployment.

### Safe Error Handling

-   Prevents transferring to zero address
-   Prevents approving zero address
-   Balance & allowance checks

------------------------------------------------------------------------

## Contract Structure

### **State Variables**

-   Token metadata (`_name`, `_symbol`, `_decimals`)
-   Total supply
-   Balances mapping (`pool`)
-   Allowances mapping (`allowances`)
-   Developer address (`_dev`)

### **Constructor**

-   Sets metadata
-   Mints total supply to developer
-   Emits initial `Transfer` event

------------------------------------------------------------------------

## Transfers

### **Internal Transfer (`_transfer`)**

Handles: - Balance deduction & addition\
- Event emission\
- All validations

### **Public Transfer (`transfer`)**

Used by regular users.

### **Approved Transfers (`transferFrom`)**

Spender must have sufficient allowance.

------------------------------------------------------------------------

## Events

-   `Transfer(from, to, amount)`
-   `Approval(owner, spender, amount)`

------------------------------------------------------------------------

## Functions Summary

  Function               Description
  ---------------------- ----------------------
  `name()`               Returns token name
  `symbol()`             Returns symbol
  `decimals()`           Returns decimals
  `totalSupply()`        Returns total supply
  `balanceOf(address)`   Returns balance
  `transfer()`           Transfer tokens
  `approve()`            Approve spender
  `allowance()`          Check allowance
  `transferFrom()`       Transfer on behalf

------------------------------------------------------------------------

## Deployment

Deploy using Remix, Hardhat, or Foundry.\
No constructor arguments required.

------------------------------------------------------------------------

## License

This project is licensed under the **MIT License**.
