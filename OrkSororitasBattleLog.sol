// SPDX-License-Identifier: MIT
pragma solidity 0.8.31;

/// @title Ork Sororitas Battle Log
/// @notice Records Ork descriptions of battles against the Adepta Sororitas.
/// @dev Objective entries: no Ork opinions, only facts about behavior and battle outcome.

contract OrkSororitasBattleLog {

    // Explicit example address (valid, 40 hex digits, not a real wallet)
    address constant EXAMPLE_ADDRESS = 0x0000000000000000000000000000000000000001;

    struct Battle {
        string orderName;     // Sororitas Order or detachment
        string behavior;      // How the Sisters behaved in battle
        string actions;       // What they did during the fight
        string outcome;       // How the battle ended
        string remark;        // Short Orky factual note
        address creator;      // Who recorded it
        uint256 approved;     // WAAAGH-approved votes
        uint256 rejected;     // Not proppa' votes
        uint256 createdAt;    // Timestamp
    }

    Battle[] public logs;

    mapping(uint256 => mapping(address => bool)) public hasVoted;

    event BattleRecorded(uint256 indexed id, string orderName, address indexed creator);
    event BattleVoted(uint256 indexed id, bool approved, uint256 approvedVotes, uint256 rejectedVotes);

    constructor() {
        logs.push(
            Battle({
                orderName: "Example Order (Fill your own below)",
                behavior: "Describe enemy behavior",
                actions: "Describe actions taken",
                outcome: "Describe how the battle ended",
                remark: "Short factual note",
                creator: EXAMPLE_ADDRESS,
                approved: 0,
                rejected: 0,
                createdAt: block.timestamp
            })
        );
    }

    function recordBattle(
        string calldata orderName,
        string calldata behavior,
        string calldata actions,
        string calldata outcome,
        string calldata remark
    ) external {
        require(bytes(orderName).length > 0, "Order name required");

        logs.push(
            Battle({
                orderName: orderName,
                behavior: behavior,
                actions: actions,
                outcome: outcome,
                remark: remark,
                creator: msg.sender,
                approved: 0,
                rejected: 0,
                createdAt: block.timestamp
            })
        );

        emit BattleRecorded(logs.length - 1, orderName, msg.sender);
    }

    function voteBattle(uint256 id, bool approved) external {
        require(id < logs.length, "Invalid ID");
        require(!hasVoted[id][msg.sender], "Already voted");

        hasVoted[id][msg.sender] = true;

        Battle storage b = logs[id];

        if (approved) {
            b.approved += 1;
        } else {
            b.rejected += 1;
        }

        emit BattleVoted(id, approved, b.approved, b.rejected);
    }

    function totalBattles() external view returns (uint256) {
        return logs.length;
    }
}
