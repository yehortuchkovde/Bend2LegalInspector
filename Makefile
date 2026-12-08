.PHONY: setup prove test

BEND := ./.tools/bend/bin/bend
export BEND_NO_TELEMETRY := 1

setup:
	mkdir -p .tools
	curl -fsSL https://bend-lang.com/install.sh -o .tools/install-bend.sh
	BEND_HOME="$(CURDIR)/.tools/bend" sh .tools/install-bend.sh

prove:
	$(BEND) LAWS.bend --check-only

test:
	$(BEND) tests.bend --check-only
	python3 validate.py --test
	python3 benchmark.py --check
	python3 optimize.py --test
	python3 comparisons/optimization/large_close/verify.py --test
