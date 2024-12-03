call plug#begin()

" Formatter c_formatter_42
Plug 'cacharle/c_formatter_42.vim'

" Norminette dans vim directement
Plug 'vim-syntastic/syntastic'
Plug 'alexandregv/norminette-vim'

" Language Server
Plug 'neoclide/coc.nvim'

" Theme
Plug 'dracula/vim', { 'as': 'dracula' }

"  NerdTree (File Explorer)
Plug 'preservim/nerdtree'

" Show Keybinds
Plug 'liuchengxu/vim-which-key'

" Debugger
Plug 'puremourning/vimspector'

" 42 Header
Plug '42Paris/42header'

call plug#end()

let g:user42 = 'kjullien'
let g:mail42 = 'kjullien@student.42.fr'

set number
let mapleader = " " " map leader to Space
set mouse=a
set clipboard=unnamedplus

"map <leader>h :Stdheader<CR>
set tabstop=4
set shiftwidth=4
set noexpandtab

colorscheme dracula 

"map <leader>d :call CocAction('jumpDefinition', v:false)<CR>
set backspace=indent,eol,start
"map <leader>t :ERDTreeToggle<CR>

" Vimspector
let g:vimspector_configurations = {
  \ 'Launch': {
  \   'adapter': 'vscode-cpptools',
  \   'filetypes': ['c', 'cpp'],
  \   'breakpoints': {
  \	    'exception': {
  \       'all': 'N'
  \	    }
  \   },
  \   'configuration': {
  \     'request': 'launch',
  \     'program': '${workspaceFolder}/a.out',
  \     'args': [],
  \     'cwd': '${workspaceFolder}',
  \     'MIMode': 'gdb',
  \     'externalConsole': v:true
  \   }
  \ }
\ }

" C_FORMATTER_42 CONFIG
" =================================================================
"let g:c_formatter_42_format_on_save=1
"nmap <leader>f :CFormatter42<CR>
" =================================================================

" NORMINETTE CONFIG
" =================================================================
" Enable norminette-vim (and gcc)
let g:syntastic_c_checkers = ['norminette', 'gcc']
let g:syntastic_aggregate_errors = 1

" Set the path to norminette (do no set if using norminette of 42 mac)
let g:syntastic_c_norminette_exec = 'norminette'

" Support headers (.h)
let g:c_syntax_for_h = 1
let g:syntastic_c_include_dirs = ['include', '../include', '../../include', 'libft', '../libft/include', '../../libft/include']

" Pass custom arguments to norminette (this one ignores 42header)
let g:syntastic_c_norminette_args = '-R CheckTopCommentHeader'

" Check errors when opening a file (disable to speed up startup time)
let g:syntastic_check_on_open = 1

" Enable error list
let g:syntastic_always_populate_loc_list = 1

" Automatically open error list
let g:syntastic_auto_loc_list = 1

" Skip check when closing
let g:syntastic_check_on_wq = 0

" Windows Size
let g:syntastic_loc_list_height = 2
" =================================================================

" COC CLANGD CONFIG
" =================================================================
let g:coc_disable_startup_warning = 1
" ...
" Use tab for trigger completion with characters ahead and navigate
" NOTE: There's always complete item selected by default, you may want to enable
" no select by `"suggest.noselect": true` in your configuration file
" NOTE: Use command ':verbose imap <tab>' to make sure tab is not mapped by
" other plugin before putting this into your config
inoremap <silent><expr> <TAB>
      \ coc#pum#visible() ? coc#pum#next(1) :
      \ CheckBackspace() ? "\<Tab>" :
      \ coc#refresh()
inoremap <expr><S-TAB> coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"

" Make <CR> to accept selected completion item or notify coc.nvim to format
" <C-g>u breaks current undo, please make your own choice
inoremap <silent><expr> <CR> coc#pum#visible() ? coc#pum#confirm()
                              \: "\<C-g>u\<CR>\<c-r>=coc#on_enter()\<CR>"

function! CheckBackspace() abort
  let col = col('.') - 1
  return !col || getline('.')[col - 1]  =~# '\s'
endfunction

" Use <c-space> to trigger completion
if has('nvim')
  inoremap <silent><expr> <c-space> coc#refresh()
else
  inoremap <silent><expr> <c-@> coc#refresh()
endif

function! ShowDocumentation()
  if CocAction('hasProvider', 'hover')
    call CocActionAsync('doHover')
  else
    call feedkeys('K', 'in')
  endif
endfunction
" ...
" GoTo code navigation
"nmap <leader>d <Plug>(coc-definition)
" ...
" Symbol renaming
"nmap <leader>r <Plug>(coc-rename)
" =================================================================

" WHICH_KEY
" =================================================================
"nmap <leader>d <Plug>VimspectorContinue
command! DebugStop :call vimspector#Stop()
command! DebugClose :tabc
command! DebugStopClose execute 'DebugStop' | sleep | execute 'DebugClose'
command! DebugBuild :!cc -Wall -Wextra -Werror -g3 *.c
command! DebugContinue :call vimspector#Continue()
command! DebugStart :SyntasticReset | execute 'DebugContinue'
command! DebugBuildStart execute 'DebugBuild' | execute 'DebugStart'

nnoremap <silent> <leader> :WhichKey '<Space>'<CR>
let g:which_key_map = {
	\ 'name' : 'Keybinds',
	\ 'f' : [ ':CFormatter42', 'Format Document To Norme' ],
	\ 't' : [ ':NERDTreeToggle', 'Tree File Toggle' ],
	\ 'h' : [ ':Stdheader', 'Header 42 Insert' ],
	\ 'r' : [ '<Plug>(coc-rename)', 'Rename Symbol' ],
	\ 'g' : [ '<Plug>(coc-definition)', 'Go To Definition' ],
	\ 'k' : [ ':call ShowDocumentation()', 'Show Documentation'],
	\ 'd' : {
		\ 'name': 'Debug',
		\ 's': [':DebugBuildStart', 'Start (Build and Debug)'],
		\ 'S': [':DebugStart', 'Start (Debug Only)'],
		\ 'b': ['<Plug>VimspectorToggleBreakpoint', 'Breakpoint Toggle'],
		\ 'n': ['<Plug>VimspectorStepInto', 'Next Step'],
		\ 'c': [':DebugStopClose', 'Close And Stop'],
	  \ },
    \ 'b' : [ ':terminal ++shell cc -Wall -Wextra -Werror -g3 % && echo Build successful you can :q this window.', 'Build' ], 
	\ }
call which_key#register('<Space>', "g:which_key_map")
" =================================================================

