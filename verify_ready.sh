#!/bin/bash
set -e

CONFIG_FILE="operator.yaml"

if [ ! -f "$CONFIG_FILE" ]; then
    echo "❌ Error: $CONFIG_FILE not found!"
    exit 1
fi

echo "🔍 Checking $CONFIG_FILE..."

# Check Metadata URL
METADATA_URL=$(grep "metadata_url:" $CONFIG_FILE | awk '{print $2}' | tr -d '"')
if [[ "$METADATA_URL" == *"example.com"* ]]; then
    echo "⚠️  Action Needed: 'metadata_url' is still pointing to example.com."
    echo "   -> Update it to your actual hosted metadata JSON URL."
else
    echo "✅ Metadata URL set to: $METADATA_URL"
    echo "   Testing reachability..."
    if curl -s --head "$METADATA_URL" | grep "200 OK" > /dev/null; then
        echo "   ✅ Metadata URL is reachable."
    else
        echo "   ⚠️  Metadata URL might not be reachable (Check if public)."
    fi
fi

# Check RPC URL
RPC_URL=$(grep "eth_rpc_url:" $CONFIG_FILE | awk '{print $2}')
if [[ "$RPC_URL" == *"localhost"* ]]; then
    echo "⚠️  Action Needed: 'eth_rpc_url' is set to localhost."
    echo "   -> If you don't have a local node, allow this. Otherwise, use a provider (e.g., Alchemy/Infura)."
else
    echo "✅ RPC URL set."
fi

# Show Address for Funding
ADDRESS=$(grep "address:" $CONFIG_FILE | awk '{print $2}')
echo ""
echo "💰 Funding Check:"
echo "   Operator Address: $ADDRESS"
echo "   -> Go to https://holesky.etherscan.io/address/$ADDRESS to check your balance."
echo "   -> You need valid ETH (Testnet/Mainnet) to register."

echo ""
echo "🚀 To Register (once fixed):"
echo "   ~/bin/eigenlayer operator register operator.yaml"
