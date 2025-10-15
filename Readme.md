Here’s a **clean, simple, and professional README.md** you can use for your Flow EVM Testnet deployment 👇

---

# 🗳️ Sentiment-Based Voting Smart Contract

A Solidity-based **sentiment-influenced voting system** deployed on the **Flow EVM Testnet**.
This contract allows users to express their opinion — **Positive**, **Neutral**, or **Negative** — and dynamically influences the overall sentiment score based on **reputation-weighted votes**.

---

## 📍 Deployment Details

* **Network:** Flow EVM Testnet
* **Contract Address:** - 0x84264d955cBD60c8FF31061423191f36d44B693c
* **Language:** Solidity ^0.8.19
* **Frameworks/Imports:** None (pure Solidity)
* **Constructor:** None
* **Input Fields:** None

---

## ⚙️ Features

✅ **Sentiment-Based Voting**

* Voters can choose between:

  * `positiveVote()`
  * `neutralVote()`
  * `negativeVote()`

✅ **Reputation-Weighted Influence**

* Every vote (or change of vote) increases the voter’s reputation.
* Reputation boosts voting weight, giving long-term voters more influence.

✅ **Weighted Sentiment Score**

* The overall sentiment is calculated using a **weighted score**:

  * Positive votes ➕ increase the score.
  * Negative votes ➖ decrease the score.
  * Neutral votes ⚖️ do not affect the score.

✅ **Transparent On-Chain Tracking**

* Every vote and sentiment change emits an event.
* Anyone can query the contract to see counts and overall sentiment.

---

## 🧩 Public Functions

| Function             | Type     | Description                                                            |
| -------------------- | -------- | ---------------------------------------------------------------------- |
| `positiveVote()`     | External | Cast or update your vote to Positive                                   |
| `neutralVote()`      | External | Cast or update your vote to Neutral                                    |
| `negativeVote()`     | External | Cast or update your vote to Negative                                   |
| `getCounts()`        | View     | Returns raw counts of Positive, Neutral, and Negative votes            |
| `getMyInfo()`        | View     | Returns your sentiment and reputation                                  |
| `getWeightedScore()` | View     | Returns the signed weighted sentiment score                            |
| `getConsensus()`     | View     | Returns text interpretation: "Positive", "Negative", or "Neutral/Tied" |

---

## 🧠 How It Works

1. Each address can vote only through its wallet (`msg.sender`).
2. Changing a vote adjusts previous counts and the overall weighted score.
3. Each action increases the voter’s reputation, which increases their vote weight.
4. The **weighted score** determines the overall sentiment trend.

---

## 🧾 Example Interaction (Using Remix or EVM Console)

1. Connect your wallet to **Flow EVM Testnet**.
2. Load the contract using the address:

   ```
   0x84264d955cBD60c8FF31061423191f36d44B693c
   ```
3. Interact with the functions:

   * Call `positiveVote()` → Adds your vote.
   * Call `getCounts()` → View total votes.
   * Call `getWeightedScore()` → Check the net sentiment score.
   * Call `getConsensus()` → See if sentiment is positive, negative, or neutral.

---

## 📡 Events

| Event                                                                                                                  | Description                           |
| ---------------------------------------------------------------------------------------------------------------------- | ------------------------------------- |
| `VoteCast(address voter, Sentiment sentiment, uint256 reputation, int256 weightedScore)`                               | Emitted when a new vote is cast       |
| `VoteChanged(address voter, Sentiment oldSentiment, Sentiment newSentiment, uint256 reputation, int256 weightedScore)` | Emitted when an existing vote changes |

---

## 🔒 Security Notes

* Each wallet can only represent one voter.
* No admin privileges or central control.
* No external imports or libraries (gas-efficient & transparent).
* No constructors or input fields — all actions are on-chain and self-contained.

---

## 🧰 Tech Summary

| Property                 | Value                                           |
| ------------------------ | ----------------------------------------------- |
| **Solidity Version**     | ^0.8.19                                         |
| **Constructor**          | None                                            |
| **Imports**              | None                                            |
| **Reputation Mechanism** | Incremental per interaction                     |
| **Voting Mechanism**     | Sentiment-based (Positive / Neutral / Negative) |
| **Deployed On**          | Flow EVM Testnet                                |

---

## 👨‍💻 Author

**Ayush Amrit Raj**
Simple, on-chain sentiment-driven voting contract — clean, minimal, and fully decentralized.

---

Would you like me to format this README for **GitHub Markdown with emojis and section dividers** (so it looks modern and stylish on a repo page)?

