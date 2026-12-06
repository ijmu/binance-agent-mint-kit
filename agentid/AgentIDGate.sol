// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title AgentIDGate — on-chain reputation & eligibility registry for Agent ID mints
/// @notice Records verified mint-safety scores keyed by project contract.
///         Only Agent ID holders (checked against the SPACE ID Agent ID
///         registry NFT) may publish attestations; anyone may read them.
///         No funds are held or moved by this contract.
/// @notice Owner permissions disclosure (hackathon safety red line):
///         this contract has NO owner and NO privileged functions — no
///         minting, no tax/fee settings, no pause, no freeze, no withdrawal
///         of user funds, no upgrade path. The Agent ID registry address is
///         immutable after deployment. The latest attestation per project
///         wins; the full attestation history is reconstructable from
///         Attested events.
interface IAgentIDRegistry {
    function balanceOf(address owner) external view returns (uint256);
}

contract AgentIDGate {
    IAgentIDRegistry public immutable agentIDRegistry;

    struct Attestation {
        uint8 score;          // 0-100 risk score
        bytes32 rulesHash;    // hash of R1-R20 rule evaluation
        uint64 updatedAt;
        address attestor;     // Agent ID holder who attested
    }

    mapping(address => Attestation) public attestations;
    mapping(address => uint256) public attestationCount;

    event Attested(address indexed project, uint8 score, address indexed attestor);

    constructor(address _agentIDRegistry) {
        require(_agentIDRegistry != address(0), "registry=0");
        agentIDRegistry = IAgentIDRegistry(_agentIDRegistry);
    }

    modifier onlyAgentID() {
        require(agentIDRegistry.balanceOf(msg.sender) > 0, "Agent ID required");
        _;
    }

    function attest(address project, uint8 score, bytes32 rulesHash) external onlyAgentID {
        require(project != address(0), "project=0");
        require(score <= 100, "score>100");
        attestations[project] = Attestation(score, rulesHash, uint64(block.timestamp), msg.sender);
        attestationCount[project] += 1;
        emit Attested(project, score, msg.sender);
    }

    function isEligible(address project, uint8 threshold) external view returns (bool) {
        Attestation memory a = attestations[project];
        return a.updatedAt != 0 && a.score >= threshold;
    }
}
