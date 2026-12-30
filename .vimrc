"  GENERAL {{{"

" should be ON TOP of everything else
" not vi-compatible
set nocompatible

"  disable startup message
set shortmess+=I

" allow editing other buffers even if current buffer is changed
set hidden

" minimal number of screen lines above or below the cursor
set scrolloff=5

" auto change current working dir whenever opening files, switch buffers,
" change windows
" set autochdir

" tab completion behaves like the bash shell
set wildmode=longest,list
" }}}


" PLUGIN {{{

	" VIM-PLUG {{{
		call plug#begin()

		" list plugins here
		
		" Seamless vim tmux navigation
		Plug 'christoomey/vim-tmux-navigator'

		" Easy surround
		Plug 'tpope/vim-surround'

		" Seamless git integration
		Plug 'tpope/vim-fugitive'

		" Easy arg, buffer, quickfix list navigation using [ and ]
		" [<space> to add blank line
		Plug 'tpope/vim-unimpaired'
		
		" Enable dot command for plugins like surround.vim, unimpaired.vim
		Plug 'tpope/vim-repeat'
		" ???
		silent! call repeat#set("\<Plug>MyWonderfulMap", v:count)

		" enable auto pairing ([{
		" jump outside current {} when at the end of a line inside
		" use in insert mode
		Plug 'jiangmiao/auto-pairs'
		
		call plug#end()
	" }}}
	
	" TERMDEBUG {{{
		" auto load termdebug when opening vim
		packadd termdebug

		" customize interface
		let g:termdebughorizontal = 1
	" }}}
	
" }}}





" INDENT {{{
" enable file type detection
" autoload plugins for that file type
" auto indent
filetype plugin indent on
	autocmd!
	autocmd FileType *.c set tabstop=2 shiftwidth=2 softtabstop=2
	autocmd FileType *.c gg=G
" }}}


" enable lexical highlighting
syntax enable

" show current line and column, and relative position in file 
set ruler


" using relative line number
set number
set relativenumber



" default case-insensitivity
set noignorecase

" default highlight first search instance found
" excellent for jump
set incsearch

"set statusline=%.20F
"set statusline+=%=
"set statusline+=%l
"set statusline+=/
"set statusline+=%L

" briefly show matching paren...
set showmatch
set matchtime=5

set tabstop=4 shiftwidth=4 softtabstop=4   



" }}}


" LEADER {{{
let mapleader = " "
nnoremap <Leader>i ^i
nnoremap <Leader>o O  
nnoremap <Leader>a g_a
nnoremap <Leader>c vg_c
nnoremap <Leader>v V 
nnoremap <Leader>d D
nnoremap <Leader>g G
nnoremap <Leader>f F
nnoremap <Leader>t T

vnoremap <Leader>i I
vnoremap <Leader>a A
vnoremap <Leader>g G
vnoremap <Leader>f F
vnoremap <Leader>t T


let maplocalleader = "\\"
nnoremap <LocalLeader>ev :vsp $MYVIMRC<cr>   
nnoremap <LocalLeader>sv :source $MYVIMRC<cr> 
nnoremap <LocalLeader>fo }i" }}}<esc>{i"  {{{<esc>3hi  
" }}}



" Vimscript seting {{{
augroup filetype_vim 
	autocmd!
	autocmd FileType vim,tmux setlocal foldmethod=marker
augroup END
" }}}


" INSERT_MODE {{{
" using jk instead of <esc> in insert mode
inoremap jk <esc>
inoremap <c-u> <esc>gUiwea

" jump outside current }, ), ], ...
" " very useful and help protect your little finger from shift
inoremap jj <esc>/[})\]"']<cr>a

inoremap kk ;
inoremap jl ,


" }}}

" VISUAL_MODE {{{
	" Copy to the top of tmux buffer lists
	vnoremap ty :write !tmux load-buffer -<CR><CR>
" }}}



" COMMAND_LINE_MODE  {{{


" using %% to expand to directory of current buffer
cnoremap <expr> %% getcmdtype() == ':' ? expand('%:p:h').'/' : '%%'


" easier Ex command retrieval
cnoremap <C-p> <Up>
cnoremap <C-n> <Down>

" longer cmd history
set history=1000

" }}}


" WINDOW  {{{

" new window at right or bottom instead of left or above
set splitright
set splitbelow

" easier window navigation
nnoremap <c-h> <c-w><c-h>
nnoremap <c-j> <c-w><c-j>
nnoremap <c-k> <c-w><c-k>
nnoremap <c-l> <c-w><c-l>
" }}}

" RIPGREP  {{{
" using ripgrep instead of grep
" print and jump directly to exact column, not beginning of line of match
set grepprg=rg\ --no-heading\ --line-number\ --column\ $*\ /dev/null
" set format to display column
set grepformat=%f:%l:%c:%m

" use Rg instead of grep to execute ripgrep
command! -nargs=+ Rg execute 'grep ' . <q-args>
" }}}

" QUICKFIX LIST {{{

" jump to position described at current line when cursor moved
" <cr> to update that buffer 
" <c-w><c-p> jump to previous window, a.k.a quickfix_list window
" autocmd Filetype qf autocmd CursorMoved <buffer> execute "normal \<cr>\<c-w>\<c-p>"
" }}}




inoremap <Up> <nop>
inoremap <Down> <nop>
inoremap <Left> <nop>
inoremap <Right> <nop>



noremap <Up> <nop>
noremap <Down> <nop>
noremap <Left> <nop>
noremap <Right> <nop>
