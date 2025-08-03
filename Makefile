all:
	export NVIM_APPNAME=nvim-ts-lsp-dap && nvim

copy-to-config:
	cp -r ./ ~/.config/nvim-ts-lsp-dap

copy-binaries:
	mkdir -p data
	rsync -av ~/.local/share/nvim-ts-lsp-dap/lazy/nvim-treesitter/parser/ data/ts/
	rsync -av ~/.local/share/nvim-ts-lsp-dap/mason/packages/ data/packages/
	ls -1 ~/.local/share/nvim-ts-lsp-dap/mason/bin > data/mason-binaries
	# todo: fix symlinks

clean:
	rm -rf ~/.config/nvim-ts-lsp-dap
	rm -rf ~/.local/share/nvim-ts-lsp-dap
