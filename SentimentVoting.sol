// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract SentimentVoting {
    // Sentiment choices
    enum Sentiment { None, Positive, Neutral, Negative }

    // Per-address state
    mapping(address => Sentiment) private _voteOf;
    mapping(address => uint256) private _reputation; // increases every time the address votes

    // Raw counts (unweighted)
    uint256 private _positiveCount;
    uint256 private _neutralCount;
    uint256 private _negativeCount;

    // Weighted aggregate: positives add weight, negatives subtract weight, neutral adds 0
    int256 private _weightedScore;

    // Events
    event VoteChanged(address indexed voter, Sentiment oldSentiment, Sentiment newSentiment, uint256 newReputation, int256 newWeightedScore);
    event VoteCast(address indexed voter, Sentiment newSentiment, uint256 newReputation, int256 newWeightedScore);

    // ----------------------
    // External voting calls
    // ----------------------
    // Note: no function parameters (no input fields). Voter identity is taken from msg.sender.

    /// @notice Cast or change vote to Positive
    function positiveVote() external {
        _castVote(Sentiment.Positive);
    }

    /// @notice Cast or change vote to Neutral
    function neutralVote() external {
        _castVote(Sentiment.Neutral);
    }

    /// @notice Cast or change vote to Negative
    function negativeVote() external {
        _castVote(Sentiment.Negative);
    }

    // ----------------------
    // Read-only getters
    // ----------------------

    /// @notice Return raw counts (positive, neutral, negative)
    function getCounts() external view returns (uint256 positive, uint256 neutral, uint256 negative) {
        return (_positiveCount, _neutralCount, _negativeCount);
    }

    /// @notice Return an address's recorded sentiment and reputation
    function getMyInfo() external view returns (Sentiment sentiment, uint256 reputation) {
        return (_voteOf[msg.sender], _reputation[msg.sender]);
    }

    /// @notice Return the signed weighted sentiment score (positive => overall positive)
    function getWeightedScore() external view returns (int256) {
        return _weightedScore;
    }

    /// @notice Helper: interpret weighted score (positive/negative/neutral)
    function getConsensus() external view returns (string memory) {
        if (_weightedScore > 0) return "Positive";
        if (_weightedScore < 0) return "Negative";
        return "Neutral/Tied";
    }

    // ----------------------
    // Internal logic
    // ----------------------

    /// @dev Internal helper to compute an address's current weight based on reputation.
    /// Weight formula: weight = 1 + reputation[address]
    function _weightOf(address who) internal view returns (uint256) {
        // base weight 1 ensures every voter has at least weight 1
        return 1 + _reputation[who];
    }

    /// @dev Core: apply a sentiment vote for msg.sender (no inputs)
    function _castVote(Sentiment newSentiment) internal {
        address voter = msg.sender;
        Sentiment old = _voteOf[voter];

        // If the voter is repeating the same sentiment, still increment reputation (to allow gradual influence growth),
        // but avoid double-counting in raw counts or weighted score.
        if (old == newSentiment) {
            _reputation[voter] += 1;
            // weight change due to reputation increase: remove old effect and reapply with new weight
            uint256 oldWeight = _weightOf(voter) - 1; // previous reputation-based weight (before increment)
            uint256 newWeight = _weightOf(voter);     // after increment

            // adjust weighted score depending on sentiment
            if (old == Sentiment.Positive) {
                // previously added oldWeight, now should add newWeight (difference = newWeight - oldWeight)
                int256 diff = int256(newWeight) - int256(oldWeight);
                _weightedScore += diff;
            } else if (old == Sentiment.Negative) {
                int256 diff = - (int256(newWeight) - int256(oldWeight));
                _weightedScore += diff;
            }
            // neutral has no effect on weighted score

            emit VoteChanged(voter, old, newSentiment, _reputation[voter], _weightedScore);
            return;
        }

        // Remove effect of old vote from raw counts and weighted score
        if (old == Sentiment.Positive) {
            // decrement raw positive
            if (_positiveCount > 0) _positiveCount -= 1;
            _weightedScore -= int256(_weightOf(voter));
        } else if (old == Sentiment.Neutral) {
            if (_neutralCount > 0) _neutralCount -= 1;
            // neutral had zero weighted effect
        } else if (old == Sentiment.Negative) {
            if (_negativeCount > 0) _negativeCount -= 1;
            _weightedScore += int256(_weightOf(voter)); // remove previous negative contribution (i.e., add back)
        }
        // If old == None nothing to remove

        // Apply new vote
        _voteOf[voter] = newSentiment;

        if (newSentiment == Sentiment.Positive) {
            _positiveCount += 1;
            _weightedScore += int256(_weightOf(voter));
        } else if (newSentiment == Sentiment.Neutral) {
            _neutralCount += 1;
            // no change to weightedScore
        } else if (newSentiment == Sentiment.Negative) {
            _negativeCount += 1;
            _weightedScore -= int256(_weightOf(voter));
        }

        // Increase reputation after applying the vote (so the vote used current reputation, then reputation grows)
        _reputation[voter] += 1;

        emit VoteCast(voter, newSentiment, _reputation[voter], _weightedScore);
    }
}
