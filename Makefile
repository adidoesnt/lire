SIM ?= iPhone 16

.PHONY: setup gen build test test-app lint format

setup:            ## first time after cloning
	tuist install
	tuist generate --no-open

gen:              ## regenerate the Xcode project
	tuist generate --no-open

build:            ## build the app for the simulator
	tuist build Lire

test:             ## fast: BookCore unit tests, no simulator
	swift test --package-path Packages/BookCore

test-app:         ## slower: app tests in the simulator
	tuist test Lire --device "$(SIM)"

lint:
	swift-format lint --recursive --strict Lire/Sources Packages/BookCore/Sources

format:
	swift-format format --in-place --recursive Lire/Sources Packages/BookCore/Sources
