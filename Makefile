.PHONY: test build

-include .env


deploy-sep:
	forge script script/DeployFundMe.s.sol:DeployFundMe --rpc-url https://eth-sepolia.g.alchemy.com/v2/nc3fGWZuFn4sOuHkn-cVJ --private-key $(PRIVATE_KEY) --broadcast --verify --etherscan-api-key H2KSQAXB46296NVFN48U9C79SBAR5V8CAT


test:
	forge test

build:
	forge build
