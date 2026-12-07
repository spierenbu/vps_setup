" --- Basics ---
set nocompatible          " Use Vim defaults, not vi-compatible mode
syntax on                 " Syntax highlighting
filetype plugin indent on " Detect file types, load matching plugins/indent rules
set encoding=utf-8

" --- Display ---
set number                " Line numbers
set relativenumber        " Relative numbers (great for motions like 5j)
set cursorline            " Highlight current line
set showcmd               " Show partial commands as you type
set wildmenu              " Better command-line completion
set scrolloff=5           " Keep 5 lines visible above/below the cursor
set laststatus=2          " Always show the status line

" --- Searching ---
set incsearch             " Search as you type
set hlsearch              " Highlight matches
set ignorecase            " Case-insensitive search...
set smartcase             " ...unless you type a capital letter

" --- Indentation ---
set expandtab             " Use spaces instead of tabs
set tabstop=4
set shiftwidth=4
set softtabstop=4
set autoindent
set smartindent

" --- Behavior ---
set hidden                " Switch buffers without saving first
set backspace=indent,eol,start  " Make backspace work as expected
set mouse=a               " Mouse support
set undofile              " Persistent undo across sessions
set undodir=~/.vim/undo   " Where undo history is stored (create this dir)
set clipboard=unnamedplus " Use system clipboard (if your Vim supports it)

" --- Keymaps ---
let mapleader = " "                          " Space as leader key
nnoremap <leader>h :nohlsearch<CR>           " Clear search highlight
nnoremap <leader>w :w<CR>                    " Quick save
