.PHONY: help init pull status remote

help:
	@echo "Fonofonts — trois fontes, un dépôt"
	@echo
	@echo "  make init     clone les trois submodules (lig-fr, lig-en, lig-zh)"
	@echo "  make pull     met le dépôt à jour et réaligne les submodules"
	@echo "  make status   résume l'état des submodules et de l'arbre de travail"
	@echo "  make remote   avance les épingles vers la tête des dépôts amont"
	@echo

init:
	git submodule update --init --recursive

pull:
	git pull --ff-only
	git submodule update --init --recursive

status:
	git submodule status --recursive
	git status --short --branch

remote:
	git submodule update --remote --merge
	@echo "Épingles avancées : relire puis commit (git add lig-fr lig-en lig-zh)."
