.PHONY: update-toc
update-toc:
	bun x markdown-toc \
		--bullets='-' \
		-i \
		readme.md


.PHONY: format
format: update-toc


.PHONY: test
test:
	lychee \
		--max-redirects 0 \
		--require-https \
		--accept 200..=299,303 \
		readme.md
