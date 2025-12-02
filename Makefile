PLUGIN_DIR := ~/Library/Application\ Support/SwiftBar/Plugins

install:
	cp k8s-context.5s.sh $(PLUGIN_DIR)/
	chmod +x $(PLUGIN_DIR)/k8s-context.5s.sh

.PHONY: install
