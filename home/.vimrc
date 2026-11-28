set relativenumber number
set nowrap
set spelllang=en_us
set autoindent expandtab tabstop=4 shiftwidth=4
set splitright splitbelow
set path+=**
set completeopt=longest,menuone,noinsert

colorscheme desert
syntax on
set mouse =

hi clear SpellBad
hi SpellBad cterm=underline,bold
hi clear SpellCap
hi SpellCap cterm=underline
hi clear SpellLocal
hi SpellLocal cterm=underline
hi clear SpellRare
hi SpellRare cterm=underline

nnoremap <SILENT> <CR> :noh<CR><CR>
nnoremap <C-H> <C-W>h
nnoremap <C-J> <C-W>j
nnoremap <C-K> <C-W>k
nnoremap <C-L> <C-W>l
nnoremap <C-Y> :tabprevious<CR>
nnoremap <C-O> :tabnext<CR>
inoremap <C-H> <Esc><C-W>h
inoremap <C-J> <Esc><C-W>j
inoremap <C-K> <Esc><C-W>k
inoremap <C-L> <Esc><C-W>l
inoremap <C-Y> <Esc>:tabprevious<CR>
inoremap <C-O> <Esc>:tabnext<CR>
tnoremap <C-H> <C-W>h
tnoremap <C-J> <C-W>j
tnoremap <C-K> <C-W>k
tnoremap <C-L> <C-W>l
tnoremap <C-Y> <C-W>:tabprevious<CR>
tnoremap <C-O> <C-W>:tabnext<CR>

let g:netrw_liststyle = 3
let g:netrw_banner = 0
