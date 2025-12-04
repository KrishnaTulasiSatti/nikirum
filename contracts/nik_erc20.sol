// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

// -----------------------------------------------------------------------------
// NIK Token Contract (Nikirum - NIK)
// -----------------------------------------------------------------------------

contract nik {
    // -------------------------------------------------------------------------
    // STATE VARIABLES
    // -------------------------------------------------------------------------

    // Developer's address — receives the entire token supply at deployment
    address public _dev = 0x5B38Da6a701c568545dCfcB03FcB875f56beddC4;

    // Token metadata
    string public _name;     // Token name: Nikirum
    string public _symbol;   // Token symbol: NIK
    uint8 public _decimals;  // Token decimal precision: 18
    uint256 public _totalSupply; // Total supply of the token

    // Mapping to store balances of each address
    mapping(address => uint256) public pool;

    // Nested mapping to store allowances: owner => (spender => amount)
    mapping(address => mapping(address => uint256)) public allowances;

    // -------------------------------------------------------------------------
    // CONSTRUCTOR
    // -------------------------------------------------------------------------

    // Constructor executes once during contract deployment
    constructor() {
        // Assign metadata
        _name = "Nikirum";
        _symbol = "NIK";
        _decimals = 18;

        // Set total supply: 1,000,000 * 10^18
        _totalSupply = 1000000 * 10 ** _decimals;

        // Mint total supply to developer
        _mintDev(_totalSupply);

        // Emit Transfer event from zero address (minting event)
        emit Transfer(address(0), _dev, _totalSupply);
    }

    // Internal function that mints tokens to developer wallet
    function _mintDev(uint256 _amount) internal {
        pool[_dev] += _amount;
    }

    // -------------------------------------------------------------------------
    // EVENTS
    // -------------------------------------------------------------------------

    // Triggered when tokens are transferred
    event Transfer(address indexed from, address indexed to, uint256 value);

    // Triggered when allowance is approved
    event Approval(address indexed owner, address indexed spender, uint256 value);

    // -------------------------------------------------------------------------
    // INTERNAL TRANSFER LOGIC
    // -------------------------------------------------------------------------

    // Core transfer function — handles balance updates and emits event
    function _transfer(address _from, address _to, uint256 _amount) internal {
        // Prevent sending to zero address
        require(_to != address(0), "Cannot transfer to zero address");

        // Verify sender has enough balance
        require(pool[_from] >= _amount, "Insufficient Balance");

        // Deduct from sender
        pool[_from] -= _amount;

        // Add to receiver
        pool[_to] += _amount;

        // Emit Transfer event
        emit Transfer(_from, _to, _amount);
    }

    // Public transfer function — used by token holder to send tokens
    function transfer(address _to, uint256 _amount) public returns(bool) {
        _transfer(msg.sender, _to, _amount);
        return true;
    }

    // -------------------------------------------------------------------------
    // ALLOWANCE + APPROVAL + TRANSFERFROM  (ERC20 Standard Functions)
    // -------------------------------------------------------------------------

    // Returns how many tokens a spender is approved to spend on behalf of owner
    function allowance(address owner, address spender) public view returns(uint256) {
        return allowances[owner][spender];
    }

    // Allows third-party transfers
    // msg.sender MUST be approved by _from
    function transferFrom(address _from, address _to, uint256 _value) public returns (bool success) {
        // Check if spender's allowance is sufficient
        require(_value <= allowances[_from][msg.sender], "Allowance Exceeded");

        // Reduce spender's allowance
        allowances[_from][msg.sender] -= _value;

        // Perform transfer
        _transfer(_from, _to, _value);
        return true;
    }

    // Approve a spender to spend a fixed amount on behalf of msg.sender
    function approve(address _spender, uint256 _amount) public returns(bool) {
        // Prevent approving zero address
        require(_spender != address(0), "Cannot approve zero address");

        // Set allowance
        allowances[msg.sender][_spender] = _amount;

        // Emit Approval event
        emit Approval(msg.sender, _spender, _amount);
        return true;
    }

    // -------------------------------------------------------------------------
    // ERC20 METADATA GETTERS
    // -------------------------------------------------------------------------

    function name() public view returns(string memory) { return _name; }
    function symbol() public view returns(string memory) { return _symbol; }
    function decimals() public view returns(uint8) { return _decimals; }
    function totalSupply() public view returns (uint256) { return _totalSupply; }

    // -------------------------------------------------------------------------
    // BALANCE CHECK
    // -------------------------------------------------------------------------

    // Returns balance of any given address
    function balanceOf(address _toCheck) public view returns(uint256) {
        require(_toCheck != address(0), "Cannot query balance for zero address");
        return pool[_toCheck];
    }
}
