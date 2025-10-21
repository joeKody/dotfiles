" For built-in explorer line number
let g:netrw_bufsettings = 'noma nomod nobl ro nonu rnu'
let g:netrw_browse_split=4
let g:netrw_altv=1
let g:netrw_liststyle=3

" File stuff
set enc=utf-8
set encoding=utf-8
set fileencoding=utf-8

syntax on
filetype on
filetype plugin on
filetype indent on

" Line number
set number
set relativenumber
set cursorline
" set cursorcolumn

" Statusline
set ruler
set laststatus=2

" stuff
color slate
set nocompatible
set wrap 
set expandtab
set autoindent
set smartindent
set smarttab
set ignorecase
set smartcase
set hlsearch
set incsearch
set showmatch

" Fix backspace
set backspace=indent,eol,start
set whichwrap+=<,>,h,l
fixdel

" Ez TABs
set wildmenu
set path+=**

" GVIM font
if has("gui_running")
        if has("gui_gtk2")
                set guifont=Fixedsys\ \Excelsior 18
        elseif has("gui_win32")
                set guifont=FixedSys:h18
        endif
endif

" UNDO
if has('persistent_undo')
        set undodir=$HOME/.vim/undodir
        set undofile
endif
