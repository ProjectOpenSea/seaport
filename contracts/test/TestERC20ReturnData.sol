// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;

import { ERC20 } from "@rari-capital/solmate/src/tokens/ERC20.sol";

// Used for testing how token transferrers check the data returned by
// transferFrom. The transfer succeeds and returns returnData as raw bytes.
contract TestERC20ReturnData is ERC20("Test20ReturnData", "TST20RD", 18) {
    bytes public returnData;

    function setReturnData(bytes memory data) external {
        returnData = data;
    }

    function mint(address to, uint256 amount) external returns (bool) {
        _mint(to, amount);
        return true;
    }

    function transferFrom(address from, address to, uint256 amount)
        public
        override
        returns (bool)
    {
        super.transferFrom(from, to, amount);

        bytes memory data = returnData;
        assembly {
            return(add(data, 0x20), mload(data))
        }
    }
}
