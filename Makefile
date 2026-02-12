test:
	docker compose run --rm lua busted test/state_test.lua

.PHONY: test
