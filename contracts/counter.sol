// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

/**
 * @title Counter dApp
 * @dev A simple counter that can be incremented and decremented by anyone
 * @notice This contract demonstrates basic state management and events
 */
contract Counter {
    // State variables
    uint256 public count;
    address public owner;
    
    // Events
    event CounterIncremented(uint256 newCount, address indexed user);
    event CounterDecremented(uint256 newCount, address indexed user);
    event CounterReset(uint256 newCount, address indexed owner);
    
    // Mapping to track user interactions
    mapping(address => uint256) public userIncrements;
    mapping(address => uint256) public userDecrements;
    
    // Modifiers
    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this function");
        _;
    }
    
    /**
     * @dev Constructor sets the initial count and owner
     * @param _initialCount The starting value for the counter
     */
    constructor(uint256 _initialCount) {
        count = _initialCount;
        owner = msg.sender;
    }
    
    /**
     * @dev Increment the counter by 1
     * @notice Anyone can call this function
     */
    function increment() external {
        count += 1;
        userIncrements[msg.sender] += 1;
        emit CounterIncremented(count, msg.sender);
    }
    
    /**
     * @dev Decrement the counter by 1
     * @notice Anyone can call this function, but count cannot go below 0
     */
    function decrement() external {
        require(count > 0, "Counter cannot go below zero");
        count -= 1;
        userDecrements[msg.sender] += 1;
        emit CounterDecremented(count, msg.sender);
    }
    
    /**
     * @dev Reset the counter to a specific value
     * @param _newCount The new value for the counter
     * @notice Only the owner can reset the counter
     */
    function reset(uint256 _newCount) external onlyOwner {
        count = _newCount;
        emit CounterReset(count, msg.sender);
    }
    
    /**
     * @dev Get the current count value
     * @return The current count
     */
    function getCount() external view returns (uint256) {
        return count;
    }
    
    /**
     * @dev Get user's interaction statistics
     * @param _user The address to check
     * @return increments Number of times user incremented
     * @return decrements Number of times user decremented
     */
    function getUserStats(address _user) external view returns (uint256 increments, uint256 decrements) {
        return (userIncrements[_user], userDecrements[_user]);
    }
    
    /**
     * @dev Transfer ownership to a new address
     * @param _newOwner The address of the new owner
     */
    function transferOwnership(address _newOwner) external onlyOwner {
        require(_newOwner != address(0), "New owner cannot be zero address");
        owner = _newOwner;
    }
}