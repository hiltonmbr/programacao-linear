# linear-programming Makefile
.DEFAULT_GOAL := help
.PHONY: help setup-env install-r jupyter-lab jupyter lint format clean strip

help:
	@echo "📈✨ Welcome to the Linear Programming Lab! Let's optimize the world! 🚀✨"
	@echo "🎯 Choose your adventure below:"
	@echo ""
	@echo "  🐍 make setup-env       - 🪄  Prepares the Python cauldron (venv + deps) with 'uv'"
	@echo "  📦 make install-r       - 📊  Installs R dependencies (linprog package)"
	@echo "  📓 make jupyter-lab     - 🚀  Launches JupyterLab to explore the notebooks"
	@echo "  🔬 make jupyter         - 📔  Launches classic Jupyter Notebook"
	@echo "  ✅ make lint            - 🧹  Checks Python code style with ruff"
	@echo "  🎨 make format          - ✨  Auto-formats Python code with ruff"
	@echo "  🧹 make clean           - 🗑️  Removes temp files and cache"
	@echo "  🧼 make strip           - 🧽  Strips outputs from all notebooks"
	@echo ""

setup-env:
	@echo "🐍🪄  Creating the Python virtual universe with the speed of light thanks to 'uv'... ⚡📦"
	uv venv
	uv sync --extra dev
	@echo "🔬 Registering the '.venv' kernel for Jupyter... 🧠"
	uv run ipython kernel install --user --name=.venv --display-name="Python (.venv)" 2>/dev/null || true
	@echo "✅🔥 Magical Python environment ready! To activate: source .venv/bin/activate 🍾"
	@echo "💡 Then run 'make jupyter-lab' and select the '.venv' kernel! 🎯"

install-r:
	@echo "📊🌴 Summoning the R linear programming spirits... Calling 'linprog' and 'lpSolve'! 🧙‍♂️"
	R -e "if (!require('linprog')) install.packages('linprog', repos='https://cran.r-project.org')"
	R -e "if (!require('lpSolve')) install.packages('lpSolve', repos='https://cran.r-project.org')"
	@echo "✅🎉 R is ready! Both linprog and lpSolve packages are now at your service! 🐚"

jupyter-lab:
	@echo "📓🚀 3, 2, 1... Ignition! Launching JupyterLab into the optimization universe! 🌌⌨️"
	uv run jupyter lab

jupyter:
	@echo "📓🚀 Classic mode activated! Launching Jupyter Notebook! 🔬📔"
	uv run jupyter notebook

lint:
	@echo "✅🔍 Checking Python code style with ruff... Making sure everything is shipshape! 🧹"
	uv run ruff check src/ --ignore=E402,W291
	@echo "🎉✨ Lint passed! Your code is as clean as a Simplex tableau! 🧼"

format:
	@echo "🎨✨ Let's give that code a fresh haircut with ruff! ✂️💇"
	uv run ruff format src/
	@echo "🪞✨ Code is now beautiful and shiny! Ready to impress! 🌟"

clean:
	@echo "🧹🗑️ Time to sweep away the digital dust... Cleaning temp files! 🌪️"
	find . -type d -name "__pycache__" -exec rm -rf {} + 2>/dev/null || true
	find . -type f -name "*.pyc" -delete 2>/dev/null || true
	find . -type f -name "*.pyo" -delete 2>/dev/null || true
	find . -type d -name ".ipynb_checkpoints" -exec rm -rf {} + 2>/dev/null || true
	rm -rf .pytest_cache 2>/dev/null || true
	@echo "✨🧼 All clean! Ready for the next optimization round! 🎯"

strip:
	@echo "🧹🧽 Stripping notebook outputs for a fresh start..."
	@for f in src/*.ipynb; do \
		uv run python3 -c "import json,sys; f=sys.argv[1]; nb=json.load(open(f)); [c.update(outputs=[], execution_count=None) for c in nb['cells'] if c.get('cell_type')=='code']; json.dump(nb, open(f,'w'), indent=1, ensure_ascii=False); print('  ✓ '+f)" "$$f"; \
	done
	@echo "✨🎯 All notebooks stripped and ready to run anew!"
