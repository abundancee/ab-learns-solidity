// SPDX-License-Identifier: MIT

pragma solidity 0.8.18;

contract SimpleStorage {
//initializing favoriteNumber to 0 since it has no value
    uint256 public favoriteNumber;  //0

    function store(uint256 _favoriteNumber) public {
        favoriteNumber = _favoriteNumber;
    }

    //keywords like the view notates functions that does not have to run any transaction which means no gas spent
    //the retrieve fuction only reads while the store function updates
    function retrieve() public view returns (uint256) {
        return favoriteNumber;
    }
}

//exploring the PURE mutable specifier
contract myNumber {
    uint256 public storedValue;

    function add(uint256 a, uint256 b) public pure returns (uint256) {
        return a + b;
    }

    function store(uint256 _value) public {
        storedValue = _value;
    }
    function retrieve() public view returns (uint256) {
        return storedValue;
    }
}

//exploring the VIEW mutable specifier
contract BalanceChecker {
    uint256 public balance;

    function deposit() public payable {
        // Function to receive Ether. msg.value will be in wei
    }

    function getBalance() public view returns (uint256) {
        return address(this).balance; //gets the balance of the contract
    }

    function store(uint256 _balance) public {
        balance = _balance; //stores the balance of the contract in a variable
    }
}

//no key word (default value)
contract Counter {
    uint256 public count; //state variable (storage) , default calue = 0

    function increment() public {
        count += 1; //modifies storage, costs gas
    }

    // Increases `count` by 5 (costs gas)
    function incrementByFive() public {
        count += 5;
    }

    //increases count by 10
    function incrementByTen() public {
        count += 10;
    }
}
