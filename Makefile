# SPDX-License-Identifier: GPL-3.0-or-later
# Installs every skill in skills/ as a user-level Claude Code skill by linking it into
# ~/.claude/skills/<name>. The link points at this repo, so a git pull updates the skill at once.
SKILLS_DIR ?= $(HOME)/.claude/skills
SKILLS     := $(notdir $(wildcard skills/*))

.PHONY: install uninstall list

install:     ## link every skill into $(SKILLS_DIR)
	@mkdir -p $(SKILLS_DIR)
	@for s in $(SKILLS); do \
		target=$(SKILLS_DIR)/$$s; \
		if [ -e $$target ] && [ ! -L $$target ]; then echo "skip $$s: $$target exists and is not a link"; continue; fi; \
		ln -sfn $(CURDIR)/skills/$$s $$target && echo "installed $$s -> $$target"; \
	done

uninstall:   ## remove the links this repo created (never touches real directories)
	@for s in $(SKILLS); do \
		target=$(SKILLS_DIR)/$$s; \
		if [ -L $$target ] && [ "$$(readlink $$target)" = "$(CURDIR)/skills/$$s" ]; then rm $$target && echo "removed $$s"; fi; \
	done

list:        ## show the skills in this repo and whether they are installed
	@for s in $(SKILLS); do \
		if [ -L $(SKILLS_DIR)/$$s ]; then echo "$$s (installed)"; else echo "$$s"; fi; \
	done
