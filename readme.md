
# 🧮 Counter Smart Contract

A simple decentralized counter application built with Solidity and deployed on the **Base Sepolia testnet**. Anyone can increment or decrement the counter. Only the owner can reset the counter. The contract also tracks how many times each user has incremented or decremented the count.

---

## 🚀 Features

- ➕ Anyone can increment the counter
- ➖ Anyone can decrement the counter (cannot go below zero)
- 🔁 Only owner can reset the counter to a custom value
- 🧍 Tracks per-user increment/decrement stats
- 📡 Emits events on every action
- 🔐 Ownership can be transferred

---

## 🌐 Deployed Contract Info

- **Address**: [`0x3C3076b21847c7f8916c7e7663727AC235eB5B5c`](https://sepolia.basescan.org/address/0x3C3076b21847c7f8916c7e7663727AC235eB5B5c)
- **Network**: Base Sepolia Testnet
- **Contract Name**: `Counter`
- **Status**: ✅ Verified on BaseScan

---

## 🧠 Tech Stack

- [Solidity ^0.8.19](https://soliditylang.org/)
- [Hardhat](https://hardhat.org/)
- [Base Sepolia](https://sepolia.basescan.org/)
- [Ethers.js](https://docs.ethers.org/)
- [dotenv](https://www.npmjs.com/package/dotenv)

---

## 📁 Project Structure

```

counter-dapp/
├── contracts/
│   └── Counter.sol
└── README.md

````

---

## 📦 Installation & Setup

1. **Clone the repo**

```bash
git clone https://github.com/qasim-rokeeb/counter-dapp.git
cd counter-dapp
````

2. **Install dependencies**

```bash
npm install
```


## 🔨 Compile the Contract

```bash
npx hardhat compile
```

---

## 🚀 Deploy to Base Sepolia

```bash
npx hardhat run scripts/deploy.js --network baseSepolia
```

---

## 🧾 Verify Contract on BaseScan

```bash
npx hardhat verify --network baseSepolia 0x3C3076b21847c7f8916c7e7663727AC235eB5B5c "0"
```

*(Replace constructor argument if your initial count was not 0)*

---

## 🔑 Core Functions

| Function                     | Description                                                    |
| ---------------------------- | -------------------------------------------------------------- |
| `increment()`                | Increases the count by 1 (anyone)                              |
| `decrement()`                | Decreases the count by 1 (anyone, cannot go below 0)           |
| `reset(uint)`                | Resets counter to a new value (owner only)                     |
| `getCount()`                 | Returns the current count                                      |
| `getUserStats(address)`      | Returns the number of times a user incremented and decremented |
| `transferOwnership(address)` | Transfers ownership to another address                         |

---

## 🛡️ Security Notes

> ✅ Simple contract, but avoid using for production if financial stakes are involved. Always conduct audits before mainnet deployments.

---

## 📜 License

This project is licensed under the MIT License.

---

## ✍️ Author

**Rokeeb Qasim**
🔗 [GitHub @qasim-rokeeb](https://github.com/qasim-rokeeb)

---

## 🙌 Acknowledgments

* Inspired by basic Solidity tutorials
* Built and deployed using Hardhat on Base Sepolia

```

