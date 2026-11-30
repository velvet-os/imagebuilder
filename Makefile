.PHONY: help check test hardware-report
.DEFAULT_GOAL := help

help:
	@printf '%s\n' 'make check           Static shell and repository checks' 'make test            Safe diagnostic smoke tests' 'make hardware-report Read-only local hardware summary (review before sharing)'

check:
	bash tools/check.sh

test: check
	bash tests/doctor-smoke.sh

hardware-report:
	@bash tools/magneton-doctor.sh
