#!/bin/bash

# <xbar.title>Kubernetes Context</xbar.title>
# <xbar.version>v1.0</xbar.version>
# <xbar.author>Claude</xbar.author>
# <xbar.author.github>anthropic</xbar.author.github>
# <xbar.desc>Display current Kubernetes context and namespace</xbar.desc>
# <xbar.dependencies>kubectl</xbar.dependencies>

# Get current context
CURRENT_CONTEXT=$(kubectl config current-context 2>/dev/null)

# Get current namespace
CURRENT_NAMESPACE=$(kubectl config view --minify --output 'jsonpath={..namespace}' 2>/dev/null)
if [ -z "$CURRENT_NAMESPACE" ]; then
    CURRENT_NAMESPACE="default"
fi

# Check if kubectl is available
if [ -z "$CURRENT_CONTEXT" ]; then
    echo "⚠️ K8s"
    echo "---"
    echo "kubectl not configured"
    exit 0
fi

# Display in menu bar (shortened for space)
echo "☸️ $CURRENT_CONTEXT | size=12"

# Dropdown menu
echo "---"
echo "Context: $CURRENT_CONTEXT | color=blue"
echo "Namespace: $CURRENT_NAMESPACE | color=green"
echo "---"

# List all contexts with indicator
echo "Switch Context:"
kubectl config get-contexts --no-headers | while read -r line; do
    # Parse the line - handle both cases: with and without * marker
    if [[ "$line" == \** ]]; then
        # Current context: * is first character
        CONTEXT_NAME=$(echo "$line" | awk '{print $2}')
        echo "✓ $CONTEXT_NAME | color=green terminal=false"
    else
        # Other contexts: no * marker, context name is first field
        CONTEXT_NAME=$(echo "$line" | awk '{print $1}')
        echo "$CONTEXT_NAME | bash='kubectl' param1='config' param2='use-context' param3=\"$CONTEXT_NAME\" terminal=false refresh=true"
    fi
done

echo "---"
echo "Refresh | refresh=true"
echo "Open Terminal | bash='/usr/bin/open' param1='-a' param2='Terminal' terminal=false"
