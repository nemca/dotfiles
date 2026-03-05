" =========================
" Plugin manager: vim-plug
" =========================
call plug#begin('~/.local/share/nvim/plugged')

Plug 'tpope/vim-fugitive'
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'
Plug 'henrik/vim-indexed-search'
Plug 'preservim/nerdtree'
Plug 'Raimondi/delimitMate'
Plug 'preservim/nerdcommenter'
Plug 'fatih/vim-nginx'
Plug 'tpope/vim-surround'
Plug 'hashivim/vim-terraform'
Plug 'pearofducks/ansible-vim'
Plug 'fatih/vim-go'
Plug 'preservim/tagbar'
Plug 'fatih/molokai'
Plug 'godlygeek/tabular'
Plug 'plasticboy/vim-markdown'
Plug 'voldikss/vim-floaterm'

" LSP + servers
Plug 'neovim/nvim-lspconfig'
Plug 'williamboman/mason.nvim'
Plug 'williamboman/mason-lspconfig.nvim'

" Completion + snippets
Plug 'hrsh7th/nvim-cmp'
Plug 'hrsh7th/cmp-nvim-lsp'
Plug 'hrsh7th/cmp-buffer'
Plug 'hrsh7th/cmp-path'
Plug 'L3MON4D3/LuaSnip'
Plug 'rafamadriz/friendly-snippets'
Plug 'saadparwaiz1/cmp_luasnip'

call plug#end()

filetype plugin indent on
syntax on

" =========================
" Core options (ported)
" =========================
set autowrite
set shell=/opt/homebrew/bin/bash
set directory=$HOME/.vim/swp
set autoread
set backspace=indent,eol,start
set noerrorbells
set noswapfile
set splitright
set splitbelow
set t_vb=
set showtabline=0
set foldcolumn=0
set wrap
set linebreak
set mousemodel=popup
set mouse=
set completeopt=menu,menuone,noselect
set gcr=a:blinkon0
set wildmenu
set noshowmode
set number

set autoindent
set smartindent
set hlsearch
set incsearch
set ruler
set smartcase
set showcmd

set tabstop=4
set shiftwidth=4
set softtabstop=4
set expandtab

set nopaste
set guicursor=

" В Neovim truecolor обычно ок; но если снова будут "плашки" — просто закомментируй следующую строку
set termguicolors

let mapleader=","

" Русская раскладка для команд
set langmap=ФИСВУАПРШОЛДЬТЩЗЙКЫЕГМЦЧНЯ;ABCDEFGHIJKLMNOPQRSTUVWXYZ,фисвуапршолдьтщзйкыегмцчня;abcdefghijklmnopqrstuvwxyz

" =========================
" Theme
" =========================
colorscheme molokai
let g:molokai_original = 1
let g:rehash256 = 1

" =========================
" Airline
" =========================
let g:airline_theme='minimalist'
let g:airline_powerline_fonts = 0
let g:airline_section_b = '%{hostname()} %{FugitiveHead()}'
let g:airline_section_c = '%t'
let g:airline#extensions#tabline#enabled = 1
let g:airline#extensions#tabline#left_sep = ' '
let g:airline#extensions#tabline#left_alt_sep = '|'
let g:airline#extensions#tabline#formatter = 'unique_tail'
let g:airline#extensions#tabline#right_sep = ''
let g:airline#extensions#tabline#show_tab_nr = 0
if !exists('g:airline_symbols')
  let g:airline_symbols = {}
endif
let g:airline_symbols.space = "\ua0"

" =========================
" Tagbar
" =========================
let g:tagbar_ctags_bin='/opt/homebrew/bin/ctags'
let g:tagbar_width = 55
let g:tagbar_hide_nonpublic = 1
let g:tagbar_singleclick = 1
let g:tagbar_autoshowtag = 0

" =========================
" Ansible
" =========================
let g:ansible_attribute_highlight = "od"
let g:ansible_name_highlight = 'd'
let g:ansible_extra_keywords_highlight = 1
let g:ansible_extra_keywords_highlight_group = 'Statement'
let g:ansible_normal_keywords_highlight = 'Constant'
let g:ansible_loop_keywords_highlight = 'Constant'
let g:ansible_ftdetect_filename_regex = '\v(playbook|site|main|local|requirements|install|configure|services|stop|reset)\.ya?ml$'
let g:ansible_template_syntaxes = { '*.rb.j2': 'ruby' }

" =========================
" vim-go
" =========================
let g:go_fmt_command = 'goimports'
let g:go_fmt_fail_silently = 1
let g:go_list_type = 'quickfix'
let g:go_imports_autosave = 1
let g:go_imports_mode = 'gopls'
let g:go_def_mode = 'gopls'
let g:go_info_mode = 'gopls'
let g:go_test_timeout = '10s'
let g:go_test_show_name = 1
let g:go_textobj_include_function_doc = 1
let g:go_snippet_case_type = 'camelcase'
let g:go_auto_type_info = 1
let g:go_autodetect_gopath = 1
let g:go_template_autocreate = 0
let g:go_metalinter_enabled = ['vet', 'golangci-lint']
let g:go_jump_to_error = 1
let g:go_gopls_complete_unimported = 1
let g:go_gopls_gofumpt = 1
let g:go_build_tags = '!nomdadm mdadm'
let g:go_diagnostics_level = 2
let g:go_doc_popup_window = 1
let g:go_doc_balloon = 1

" delimitMate
let delimitMate_expand_space = 1
let delimitMate_expand_cr = 2

" NERDcommenter
let NERDSpaceDelims = 1

" Markdown
let g:vim_markdown_folding_disabled = 1
let g:vim_markdown_folding_style_pythonic = 1
let g:vim_markdown_conceal = 0
let g:vim_markdown_conceal_code_blocks = 0
let g:vim_markdown_frontmatter = 1
let g:vim_markdown_json_frontmatter = 1
let g:vim_markdown_no_extensions_in_markdown = 0

" Floaterm
let g:floaterm_shell = 'zsh'
let g:floaterm_wintype = 'split'
let g:floaterm_height = 0.4
let g:floaterm_autoclose = 2
let g:floaterm_keymap_toggle = '<F7>'

autocmd QuitPre * call <sid>TermForceCloseAll()
function! s:TermForceCloseAll() abort
  let term_bufs = filter(range(1, bufnr('$')), 'getbufvar(v:val, "&buftype") == "terminal"')
  for t in term_bufs
    execute "bd! " t
  endfor
endfunction

" =========================
" Keymaps (ported)
" =========================
nnoremap <F2> :set paste!<CR>
nnoremap <F3> :set hlsearch!<CR>
nnoremap <C-s> :set hlsearch!<CR>
nnoremap <F4> :set invnumber<CR>
nnoremap <F5> :!go build<CR><CR>
nnoremap <C-3> :set nonumber!<CR>

nnoremap gd :GoDef<CR>

nnoremap tn :tabnew<SPACE>
nnoremap gt :tabnext<CR>
nnoremap gT :tabprevious<CR>
nnoremap T :tabs<CR>
nnoremap H gT
nnoremap L gt

nnoremap md :!glow --pager --local % <CR><CR>

" Quotes
nnoremap <Leader>q" ciw""<Esc>P
nnoremap <Leader>q' ciw''<Esc>P
nnoremap <Leader>qd daW"=substitute(@@,"'\\\|\"","","g")<CR>P

" Center
nnoremap <space> zz

nmap <F8> :NERDTreeToggle<CR>
nmap <C-t> :TagbarToggle<CR>
nmap <C-0> :TagbarToggle<CR>
nmap <C-n> :NERDTreeToggle<CR>
nmap <C-1> :NERDTreeToggle<CR>

cnoreabbrev man Man

" =========================
" Highlights (safer defaults)
" =========================
highlight Pmenu ctermfg=Yellow ctermbg=Blue
" В твоём vimrc было bold+underline на Search; это часто даёт "плашки" в терминалах.
" Оставим просто underline:
highlight Search ctermfg=None ctermbg=None cterm=underline
highlight IncSearch ctermfg=Blue ctermbg=None
highlight Comment ctermfg=DarkGreen
highlight Conceal ctermfg=None ctermbg=None cterm=None
highlight SpellBad ctermfg=None ctermbg=None cterm=underline

" =========================
" Filetype tweaks (ported)
" =========================
augroup myfiletypedetect
  autocmd!
  command! -nargs=* -complete=help Help vertical belowright help <args>

  autocmd BufNewFile,BufRead .tmux.conf*,tmux.conf* setf tmux
  autocmd BufNewFile,BufRead .nginx.conf*,nginx.conf* setf nginx
  autocmd BufNewFile,BufRead *.hcl setf conf
  autocmd BufNewFile,BufRead *.md setlocal noet ts=4 sw=4
  autocmd BufNewFile,BufRead *.html setlocal expandtab ts=2 sw=2 softtabstop=2 smartindent autoindent
  autocmd BufNewFile,BufRead *.vim,vimrc setlocal expandtab shiftwidth=2 tabstop=2
  autocmd BufNewFile,BufRead *.pp setlocal expandtab tabstop=2 shiftwidth=2
  autocmd BufNewFile,BufRead *.tmpl setlocal expandtab tabstop=2 shiftwidth=2 softtabstop=2 smartindent autoindent
  autocmd BufNewFile,BufRead *.sh setlocal expandtab shiftwidth=2 tabstop=2
  autocmd BufNewFile,BufRead ssh_config,*/.ssh/p2p/* setf sshconfig
  autocmd BufNewFile *_test.go 0r ~/.vim/templates/go-test.go

  autocmd FileType json,ruby,eruby,yaml,html,sh setlocal expandtab tabstop=2 shiftwidth=2 softtabstop=2 smartindent autoindent
  autocmd FileType python let NERDSpaceDelims=0
  autocmd FileType go setlocal noexpandtab tabstop=4 shiftwidth=4
  autocmd FileType yaml setlocal expandtab shiftwidth=2 tabstop=2
  autocmd FileType make set noexpandtab shiftwidth=4 softtabstop=0
augroup END

augroup go
  autocmd!
  autocmd FileType go nmap <Leader>s <Plug>(go-implements)
  autocmd FileType go nmap <Leader>gi <Plug>(go-install)
  autocmd FileType go nmap <Leader>gd :GoDef<CR>
  autocmd FileType go nmap <Leader>gv <Plug>(go-doc-vertical)
  autocmd FileType go nmap <Leader>gb <Plug>(go-doc-browser)
  autocmd FileType go nmap <silent> <Leader>i <Plug>(go-doc)
  autocmd FileType go nmap <leader>r <Plug>(go-run)
  autocmd FileType go nmap <leader>b <Plug>(go-build)
  autocmd FileType go nmap <leader>t <Plug>(go-test)
  autocmd FileType go nmap <leader>c <Plug>(go-coverage)
  autocmd FileType go nmap <leader>C <Plug>(go-coverage-clear)
  autocmd FileType go nmap <Leader>gdv <Plug>(go-def-vertical)
  autocmd FileType go nmap <Leader>dv <Plug>(go-def-vertical)
  autocmd FileType go nmap <Leader>dt <Plug>(go-def-tab)
  autocmd FileType go nmap <Leader>e :GoIfErr<CR>
  autocmd FileType go nmap <Leader>cn :cnext<CR>
  autocmd FileType go nmap <Leader>cp :cprevious<CR>
  autocmd FileType go nmap <Leader>a :GoAlternate<CR>
  autocmd FileType go nmap <Leader>m :GoMetaLinter<CR>
  autocmd FileType go nmap <Leader>l :GoLint<CR>
  autocmd Filetype go command! -bang A  call go#alternate#Switch(<bang>0, 'edit')
  autocmd Filetype go command! -bang AV call go#alternate#Switch(<bang>0, 'vsplit')
  autocmd Filetype go command! -bang AS call go#alternate#Switch(<bang>0, 'split')
  autocmd Filetype go command! -bang AT call go#alternate#Switch(<bang>0, 'tabe')
augroup END

" Jump to last position on reopen
if has("autocmd")
  au BufReadPost * if line("'\"") > 1 && line("'\"") <= line("$") | exe "normal! g'\"" | endif
endif

lua require('lsp')
