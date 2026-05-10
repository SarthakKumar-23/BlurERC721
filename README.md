# Blur Protocol

**Description:** this is a simple ERC721 token with pause and burn functionality, used for testing purposes only.

**features**
- ownable
- burnable
- pausable
- safeMint

## workFlow
![Blur Token logo](./images/Blur%20protocol.png)

## testing
```javascript
forge test
```

## deploying
```javascript
forge script script/Blur.s.sol:DeployBlur --rpc-url $RPC_URL --private-key $PRIVATE_KEY --broadcast
```

Contract Address: 0x56fF4791dDfC052610c0A8F4C3a179140445ef1C

## Gas-report
- testBurn() (gas: 56784)
- testMint() (gas: 68239)
- testPause() (gas: 22109)
- testUnpause() (gas: 75183)