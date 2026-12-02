call plug#begin()
"	Plug 'prabirshrestha/async.vim'
"	Plug 'prabirshrestha/vim-lsp'
"	Plug 'vim-scripts/VimCompletesMe'
"	Plug 'maralla/completor.vim'
	Plug 'ycm-core/YouCompleteMe', { 'do': './install.py --clangd_completor' }
call plug#end()
set backupcopy=yes

" Disable automatic completion
let g:ycm_auto_trigger = 0
let g:ycm_key_invoke_completion = ''

" Disable diagnostics
let g:ycm_show_diagnostics_ui = 0

" Disable automatic documentation popup
let g:ycm_auto_hover = ''

" Disable signature help
let g:ycm_disable_signature_help = 1

" Disable filepath completion
let g:ycm_filepath_blacklist = { '*' : 1 }

" Disable UltiSnips integration
let g:ycm_use_ultisnips_completer = 0

" Keep clangd
let g:ycm_use_clangd = 1

let g:AutoPairsMoveCharacter = "([{\"\'"
let g:AutoPairsMultilineClose = 0

set relativenumber
set number

set pumheight=10
set pumwidth=1

let g:completor_clang_binary = '/usr/bin/clang'

set cinkeys-=:
set indentkeys-=:

set tabstop=4
set shiftwidth=4
"set expandtab
autocmd vimenter * ++nested colorscheme gruvbox
set background=dark
let g:gruvbox_contrast_dark = 'hard'
syntax on
filetype plugin indent on

nnoremap <C-S-Down> :m +1<CR>
nnoremap <C-S-Up> :m -2<CR>

vnoremap <C-S-Down> :m '>+1<CR>gv=gv
vnoremap <C-S-Up> :m '<-2<CR>gv=gv

nnoremap <C-S-Right> :><CR>
nnoremap <C-S-Left> :<<CR>

vnoremap <C-S-Right> :><CR>gv
vnoremap <C-S-Left> :<<CR>gv

nnoremap <C-Left> :tabprev<CR>
nnoremap <C-Right> :tabnext<CR>

nnoremap <Space>t :bo term ++rows=10<CR>

nnoremap <F12> :YcmCompleter GoToDefinition<CR>

"inoremap <expr> <Tab> pumvisible() ? "\<C-p>" : "\<Tab>"
	autocmd ColorScheme,VimEnter * highlight StatusLineTerm cterm=NONE ctermfg=NONE ctermbg=NONE gui=NONE guifg=NONE guibg=NONE
	autocmd ColorScheme,VimEnter * highlight StatusLineTermNC cterm=NONE ctermfg=NONE ctermbg=NONE gui=NONE guifg=NONE guibg=NONE
set guioptions -=T
