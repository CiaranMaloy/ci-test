.PHONY: ci-local
ci-local:
	ruff check .
	ruff format --check .
	mypy --strict .
	python3 -m unittest discover -s tests -t . -v
