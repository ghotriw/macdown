NODE_SASS = node_modules/.bin/node-sass
SASS_FLAGS = --include-path node_modules

target = ../../MacDown/Resources/Styles/GitHub-2020.css

all:
	@if [ -f "$(target)" ] && [ ! -s "$(target)" ]; then rm -f "$(target)"; fi
	@if [ -x "$(NODE_SASS)" ]; then \
		$(MAKE) "$(target)"; \
	elif [ ! -s "$(target)" ]; then \
		echo "warning: Skipping GitHub-2020.css because $(NODE_SASS) is missing"; \
	fi

$(target): index.sass package-lock.json
	@set -e; tmp=$$(mktemp); trap 'rm -f "$$tmp" "$@.tmp"' EXIT; \
	$(NODE_SASS) $(SASS_FLAGS) $< > "$$tmp"; \
	sed 's/\.markdown-body/body/g' "$$tmp" > "$@.tmp"; \
	test -s "$@.tmp"; \
	mv "$@.tmp" "$@"

clean:
	$(RM) $(target)

.PHONY: all clean
