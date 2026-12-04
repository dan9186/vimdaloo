" Pathogen
execute pathogen#infect()
filetype plugin on

" Working Directories
set backupdir=~/.vim/backup// " set a specific dir for backups to keep them out of the working dir
set directory=~/.vim/swap// " set a specific dir for swap files to keep them out of the working dir

" Reload files changed outside Vim
set autoread
set updatetime=200
augroup external_file_changes
	autocmd!
	autocmd FocusGained,BufEnter,CursorHold * checktime
augroup END

" Shortcut keys
" Easier Split Navigation
nnoremap <C-j> <C-W><C-J>
nnoremap <C-k> <C-W><C-K>
nnoremap <C-l> <C-W><C-L>
nnoremap <C-h> <C-W><C-H>

" Mouse
set mouse=a " Set mouse enabled as default
if has("mouse_sgr")
	set ttymouse=sgr
else
	set ttymouse=xterm2
endif

nnoremap <F12> :call ToggleMouse()<CR>
function! ToggleMouse()
	if &mouse == 'a'
		:NERDTreeClose
		:TagbarClose
		:GitGutterDisable
		set mouse=
		set ttymouse=
		set nonu
		echo "Mouse usage disabled"
	else
		set mouse=a
		if has("mouse_sgr")
			set ttymouse=sgr
		else
			set ttymouse=xterm2
		endif
		set nu
		:GitGutterEnable
		:NERDTree
		echo "Mouse usage enabled"
	endif
endfunction

" Spellcheck
set spell
set spelllang=en_us
set spellfile=$HOME/.vim/spell/en.utf-8.add

autocmd OptionSet diff if v:option_new | setlocal nospell | else | setlocal spell | endif
autocmd BufWinEnter * if &diff | setlocal nospell | endif

highlight clear SpellBad
highlight clear SpellCap
highlight clear SpellRare
highlight clear SpellLocal
highlight SpellBad term=standout ctermfg=1 term=undercurl cterm=undercurl
highlight SpellCap term=undercurl cterm=undercurl
highlight SpellRare term=undercurl cterm=undercurl
highlight SpellLocal term=undercurl cterm=undercurl

" Wrapping
set nowrap

" Show a marker for 120th column
set colorcolumn=120
highlight ColorColumn ctermbg=DarkGrey guibg=#090909

" Theming
set number       " turn on line numbers
set scrolloff=5  " always have some lines of text when scrolling
set showmatch	  " show matching braces and brackets
set hlsearch	  " highlight search results
set incsearch	  " show the first matching result while searching for results
set visualbell   " don't beep
set noerrorbells " don't beep
set background=dark

" Airline Line
set laststatus=2   " always show the statusline
set encoding=utf-8 " necessary to show unicode glyphs
let g:airline_powerline_fonts = 1
set noshowmode     " hide the default mode text

" Disable concealing
let g:vim_json_syntax_conceal = 0

" JSON Colors
autocmd FileType json highlight jsonString ctermfg=White guifg=White

" YAML Colors
autocmd FileType yaml highlight yamlBlockMappingKey ctermfg=Yellow guifg=Yellow
autocmd FileType yaml highlight yamlFlowMappingKey ctermfg=Yellow guifg=Yellow

" Auto Formatting
autocmd BufWritePre * :%s/\s\+$//e " Remove all trailing whitespace on write
autocmd BufWritePre * :%s/\r//e  " Remove all ^M (carriage return) characters on write
autocmd BufReadPost * if line("'\"") > 0 && line("'\"") <= line("$") | exe "normal g'\"" | endif " Jump to the last position when reopening a file
let g:prettier#autoformat = 0
autocmd BufWritePre *.js,*.jsx,*.mjs,*.ts,*.tsx,*.css,*.less,*.scss,*.graphql,*.vue,*.html PrettierAsync

" Fugitive
nnoremap <C-g><C-b> :Git blame<CR>

" NerdTree
autocmd vimenter * NERDTree
autocmd bufenter * if (winnr("$") == 1 && exists("b:NERDTree") && b:NERDTree.isTabTree()) | q | endif
map <C-n> :NERDTreeToggle<CR>

" Copilot
imap <silent><script><expr> <C-j> copilot#Accept("\<CR>")
let g:copilot_no_tab_map = v:true

" Tagbar
nmap <F8> :TagbarToggle<CR>

" Folding
set foldmethod=indent
set foldlevel=99

augroup javascript_folding
	au!
	au FileType javascript setlocal foldmethod=syntax
augroup END

syntax on

" Diff Colors
highlight DiffAdd    cterm=NONE ctermfg=NONE ctermbg=28
highlight DiffChange cterm=NONE ctermfg=NONE ctermbg=17
highlight DiffText   cterm=bold ctermfg=NONE ctermbg=26

" Filetypes
autocmd FileType * set autoindent copyindent smarttab noexpandtab tabstop=3 shiftwidth=3
autocmd FileType * setlocal omnifunc=syntaxcomplete#Complete
autocmd FileType html setlocal omnifunc=htmlcomplete#CompleteTags
autocmd FileType javascript setlocal omnifunc=javascriptcomplete#CompleteJS
autocmd FileType css setlocal omnifunc=csscomplete#CompleteCSS
autocmd FileType xml setlocal omnifunc=xmlcomplete#CompleteTags
autocmd FileType c setlocal omnifunc=ccomplete#Complete
autocmd FileType ruby setlocal omnifunc=rubycomplete#Complete
autocmd FileType python setlocal omnifunc=python3complete#Complete
autocmd FileType sh setlocal omnifunc=syntaxcomplete#Complete
autocmd FileType php setlocal omnifunc=phpcomplete#CompletePHP
autocmd FileType cucumber set expandtab tabstop=2 shiftwidth=2 softtabstop=0
autocmd FileType ruby set expandtab tabstop=2 shiftwidth=2 softtabstop=0
autocmd FileType python set expandtab tabstop=4 shiftwidth=4 softtabstop=0
autocmd FileType sh set expandtab tabstop=2 shiftwidth=2 softtabstop=0

" File extension to syntax highlighting
autocmd BufNewFile,BufRead *.js,*.jsx,*.ts,*.tsx set expandtab tabstop=2 shiftwidth=2 softtabstop=0
autocmd BufNewFile,BufRead *.json set expandtab tabstop=2 shiftwidth=2 softtabstop=0
autocmd BufNewFile,BufRead *.proto set expandtab tabstop=2 shiftwidth=2 softtabstop=0
autocmd BufNewFile,BufRead *.ctp set filetype=php " cakephp template
autocmd BufNewFile,BufRead *.template set filetype=json " cloudformation templates

" YouCompleteMe
set completeopt-=preview
nmap <leader>D <plug>(YCMHover)
let g:ycm_goto_buffer_command = 'same-buffer'

function! s:CustomizeYcmQuickFixWindow()
	" Keep YCM reference results compact.
	8wincmd _
endfunction

augroup ycm_quickfix_window
	autocmd!
	autocmd User YcmQuickFixOpened call s:CustomizeYcmQuickFixWindow()
augroup END

" Golang
let g:ycm_gopls_binary_path = "gopls"
autocmd FileType go nmap <silent> <Leader>d <Plug>(go-def-split)
autocmd FileType go nnoremap <silent> <Leader>r :YcmCompleter GoToReferences<CR>

" Markdown
let g:mkdp_refresh_slow = 1
let g:mkdp_filetypes = ['markdown']
let g:mkdp_theme = 'light'
nmap <C-s> <Plug>MarkdownPreview
