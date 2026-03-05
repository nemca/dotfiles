all: sync

sync:
	mkdir -p ~/.vim/UltiSnips
	mkdir -p ~/.config/nvim/lua
	[ -L ~/.vim/UltiSnips ] || ln -sf $(PWD)/all.snippets ~/.vim/UltiSnips/
	[ -L ~/.bashrc ] || ln -sf $(PWD)/bashrc ~/.bashrc
	[ -L ~/.gitconfig ] || ln -sf $(PWD)/gitconfig ~/.gitconfig
	[ -L ~/.vimrc ] || ln -sf $(PWD)/vimrc ~/.vimrc
	[ -L ~/.zshrc ] || ln -sf $(PWD)/zshrc ~/.zshrc
	[ -L ~/.config/nvim/init.vim ] || ln -sf $(PWD)/init.vim ~/.config/nvim/init.vim
	[ -L ~/.config/nvim/lua/lsp.lua ] || ln -sf $(PWD)/init.vim ~/.config/nvim/lua/lsp.lua

clean:
	rm -f ~/.bashrc
	rm -f ~/.bashrc
	rm -f ~/.vimrc
	rm -f ~/.zshrc
	rm -f ~/.config/nvim/init.vim
	rm -f ~/.config/nvim/lua/lsp.lua

.PHONY: clean sync
