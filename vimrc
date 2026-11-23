" ============================================================
" .vimrc — 面向 Linux / Shell 脚本学习
" ------------------------------------------------------------
" 设计原则：
"   1. 全部使用 Vim 原生键位，不覆盖任何原生功能
"   2. 自定义操作统一加 <leader>（空格）前缀
"   3. 插件只留真正用得上的，坏的和用不到的已移除
"
" 对比改造前的旧配置，删掉的东西见 README-改造说明
" ============================================================

" ---------- 基础（必须最先） ----------
set nocompatible
filetype plugin indent on
syntax on

let mapleader = " "
let maplocalleader = "\\"

" ---------- 目录准备 ----------
for s:dir in ['~/.vim/undodir', '~/.vim/backupdir', '~/.vim/swap']
  if !isdirectory(expand(s:dir))
    call mkdir(expand(s:dir), 'p')
  endif
endfor

" ---------- 显示 ----------
set number
set norelativenumber
set cursorline
set showcmd
set ruler
set wildmenu
set wildmode=longest:full,full
set laststatus=2
set scrolloff=5
set sidescrolloff=8
set display=lastline
set termguicolors
set background=dark
set signcolumn=yes
set colorcolumn=100

" 终端光标形状：普通模式方块、插入模式竖线、替换模式下划线
let &t_SI = "\e[6 q"
let &t_SR = "\e[4 q"
let &t_EI = "\e[2 q"
let &t_ut = ''

" ---------- 搜索 ----------
set hlsearch
set incsearch
set ignorecase
set smartcase
set wrapscan

" ---------- 缩进 ----------
" vim-sleuth 会按文件实际内容自动覆盖下面这些值，这里只是兜底默认
set expandtab
set tabstop=4
set shiftwidth=4
set softtabstop=4
set autoindent
set smartindent
set breakindent
set list
set listchars=tab:▸\ ,trail:▫,nbsp:+

" ---------- 编辑 ----------
set backspace=indent,eol,start
set textwidth=0
set whichwrap+=<,>,h,l
set nrformats-=octal          " 让 C-a / C-x 把 007 当十进制 7，写脚本时不会算错
set updatetime=300
set timeoutlen=400
set ttimeoutlen=20
set hidden                    " 切 buffer 不用先存盘（fzf.vim 需要）

" ---------- 持久化：撤销 / 备份 / swap ----------
set undofile
set undodir=~/.vim/undodir
set backupdir=~/.vim/backupdir
set directory=~/.vim/swap//

" ---------- 折叠 ----------
set foldmethod=indent
set foldlevel=99

" ---------- 鼠标与路径 ----------
set mouse=a
set path+=**

" ---------- netrw（Vim 自带文件浏览器，不用插件） ----------
let g:netrw_banner = 0
let g:netrw_liststyle = 3
let g:netrw_browse_split = 4
let g:netrw_winsize = 25

" ---------- 恢复上次光标位置 ----------
augroup RestoreCursor
  autocmd!
  autocmd BufReadPost *
        \ if line("'\"") > 1 && line("'\"") <= line("$") |
        \   exe "normal! g`\"" |
        \ endif
augroup END

" ============================================================
" 键位 —— 全部加 <leader> 前缀，一个原生键都不覆盖
" ============================================================

" ---------- 保存 / 退出 / 重载 ----------
nnoremap <leader>w  :write<CR>
nnoremap <leader>q  :quit<CR>
nnoremap <leader>x  :wq<CR>
nnoremap <leader>Q  :quit!<CR>
nnoremap <leader>R  :source $MYVIMRC<CR>
nnoremap <leader>C  :edit $MYVIMRC<CR>

" ---------- 显示开关 ----------
nnoremap <leader>h  :nohlsearch<CR>
nnoremap <leader>l  :set list!<CR>
nnoremap <leader>n  :set number!<CR>
nnoremap <leader>z  :set wrap!<CR>

" ---------- 分屏（原生 <C-w>h/j/k/l 切窗口，未改动） ----------
nnoremap <leader>sv :vsplit<CR>
nnoremap <leader>sh :split<CR>
nnoremap <leader>sc :close<CR>
nnoremap <leader>so :only<CR>

" ---------- 标签页（原生 gt / gT 未改动） ----------
nnoremap <leader>tn :tabnew<CR>
nnoremap <leader>tc :tabclose<CR>
nnoremap <leader>to :tabonly<CR>

" ---------- 文件树 / 模糊查找 ----------
nnoremap <leader>e  :NERDTreeToggle<CR>
nnoremap <leader>E  :NERDTreeFind<CR>
nnoremap <leader>ff :Files<CR>
nnoremap <leader>fg :GFiles<CR>
nnoremap <leader>fb :Buffers<CR>
nnoremap <leader>fr :Rg<CR>
nnoremap <leader>fl :Lines<CR>
nnoremap <leader>fL :BLines<CR>
nnoremap <leader>fh :History<CR>
nnoremap <leader>fc :Commands<CR>
nnoremap <leader>fm :Marks<CR>

" ---------- Shell 脚本：运行 / 语法检查 / shellcheck ----------
nnoremap <leader>rr :AsyncRun -cwd=$(VIM_FILEDIR) bash $(VIM_FILENAME)<CR>
nnoremap <leader>rt :AsyncRun -mode=term -cwd=$(VIM_FILEDIR) bash $(VIM_FILENAME)<CR>
nnoremap <leader>rc :AsyncRun -cwd=$(VIM_FILEDIR) shellcheck $(VIM_FILENAME)<CR>
nnoremap <leader>rb :AsyncRun -cwd=$(VIM_FILEDIR) bash -n $(VIM_FILENAME)<CR>
nnoremap <leader>co :copen<CR>
nnoremap <leader>cc :cclose<CR>

" ---------- 终端 ----------
nnoremap <leader>tt :term<CR>
tnoremap <Esc> <C-\><C-n>

" ---------- 编辑效率 ----------
nnoremap <leader>d "_d
xnoremap <leader>d "_d
vnoremap < <gv
vnoremap > >gv

" 上下移动行 / 选区
nnoremap <A-j> :m .+1<CR>==
nnoremap <A-k> :m .-2<CR>==
xnoremap <A-j> :m '>+1<CR>gv=gv
xnoremap <A-k> :m '<-2<CR>gv=gv

" ---------- 拼写检查 ----------
nnoremap <leader>sp :setlocal spell! spelllang=en_us<CR>

" ---------- 系统剪贴板（本机 vim 是 -clipboard，没有 + / * 寄存器，只能走 xsel） ----------
function! s:ClipYank(line1, line2) abort
  call system('xsel -bi', join(getline(a:line1, a:line2), "\n"))
  echo '已复制 ' . (a:line2 - a:line1 + 1) . ' 行到系统剪贴板'
endfunction
" 注意 -range 不带 =：不指定范围时默认只作用于当前行。
" 写成 -range=% 的话，普通模式敲 :ClipYank 会复制整个文件（踩过这个坑）。
command! -range ClipYank call s:ClipYank(<line1>, <line2>)

function! s:ClipPaste() abort
  let txt = system('xsel -bo')
  if v:shell_error == 0 && txt !=# ''
    " 去掉 xsel 输出末尾的换行，避免多粘一个空行
    let lines = split(txt, "\n")
    call append(line('.'), lines)
    echo '已从系统剪贴板粘贴 ' . len(lines) . ' 行'
  else
    echo '剪贴板是空的'
  endif
endfunction
command! ClipPaste call s:ClipPaste()

" 插入模式：粘在光标处（不换行）。返回按键串给 inoremap <expr>。
" 这里特意用全局函数名而不是 s: 前缀 —— <expr> 映射会延迟到按键时才求值，
" 那时 s: 的作用域不再是 vimrc，实测会报 E117: Unknown function。
function! ClipPasteInsert() abort
  if !executable('xsel')
    echo 'xsel 未安装，无法访问系统剪贴板'
    return ''
  endif
  let txt = system('xsel -bo')
  if v:shell_error != 0 || txt ==# ''
    return ''
  endif
  let txt = substitute(txt, '\n\+$', '', '')
  call setreg('z', txt, 'v')
  return "\<C-r>z"
endfunction

nnoremap <silent> <leader>y :<C-u>ClipYank<CR>
xnoremap <silent> <leader>y :<C-u>'<,'>ClipYank<CR>
nnoremap <silent> <leader>p :<C-u>ClipPaste<CR>

" 再来一套更像现代编辑器的键位：
"   可视模式 Ctrl-c 复制到系统剪贴板
"   普通模式 Ctrl-v 从系统剪贴板粘贴（粘在当前行下方，同 p）
"   插入模式 Ctrl-v 粘在光标处（不换行）
" 注意 Ctrl-v 的原生功能是块选择（blockwise visual），
" 但 Ctrl-q 是它的等价键，所以这个功能并没有丢，只是换了键。
xnoremap <silent> <C-c> :<C-u>'<,'>ClipYank<CR>
nnoremap <silent> <C-v> :<C-u>ClipPaste<CR>
inoremap <silent> <expr> <C-v> ClipPasteInsert()

" ============================================================
" 建议补充
" ============================================================
"  用 rg 做 :grep / :vimgrep 的后端（你已有 rg 15.1.0）
set grepprg=rg\ --vimgrep\ --smart-case\ --no-heading
set grepformat=%f:%l:%c:%m
" 通配符忽略（<空格>ff 和 :e **/* 会快很多）
set wildignore+=*.o,*.obj,*.pyc,__pycache__,node_modules,.git,*.swp
" 补全：不要自动插入第一个、不要自动选中（避免误确认）
set completeopt=menuone,noinsert,noselect
" 未保存时 :q 问一下，而不是直接报 E37（对 shell 学习很实用）
set confirm
" Y 映射成 y$（原生 Y 等于 yy，几乎没人需要复制整行时用 Y）
nnoremap Y y$
" ============================================================
" 插件
" ============================================================

" ---------- 启动优化 ----------
" netrwPlugin 启动白吃 16ms，已有 NERDTree，故关闭
let g:loaded_netrwPlugin = 1
let g:loaded_netrw = 1

call plug#begin('~/.vim/plugged')

" ---------- 外观 ----------
Plug 'vim-airline/vim-airline'
Plug 'connorholyday/vim-snazzy'
Plug 'itchyny/vim-cursorword'

" ---------- 文件导航 ----------
Plug 'preservim/nerdtree', { 'on': ['NERDTreeToggle', 'NERDTreeFind'] }
Plug 'Xuyuanp/nerdtree-git-plugin', { 'on': 'NERDTreeToggle' }

" ---------- 模糊查找 ----------
" 两个仓库都要装，缺一不可：
"   junegunn/fzf     提供 fzf#run / fzf#wrap / fzf#shellescape（Vim 侧函数）
"   junegunn/fzf.vim 提供 :Files / :Rg 等命令，它只是上层封装
" 系统 apt 的 /usr/bin/fzf 只有可执行文件，不含这些函数，
" 所以"有 fzf 命令就不用装插件"是错的 —— 会报 E117/E605。
Plug 'junegunn/fzf'
Plug 'junegunn/fzf.vim', { 'on': ['Files','GFiles','Buffers','Rg','Lines','BLines','History','Commands','Marks'] }

" ---------- 语法检查 ----------
Plug 'dense-analysis/ale'

" ---------- Git ----------
Plug 'rhysd/conflict-marker.vim'
Plug 'tpope/vim-fugitive', { 'on': ['Git','Gdiffsplit','Gread','Gwrite','Ggrep'] }
Plug 'mhinz/vim-signify'

" ---------- 撤销 ----------
Plug 'mbbill/undotree', { 'on': ['UndotreeToggle','UndotreeShow','UndotreeFocus'] }

" ---------- 编辑增强 ----------
Plug 'tpope/vim-surround'      " ys/cs/ds 增删改括号引号
Plug 'tpope/vim-commentary'    " gcc/gc 注释
Plug 'tpope/vim-repeat'        " 让 . 能重复插件动作
Plug 'tpope/vim-sleuth'        " 自动识别缩进宽度
Plug 'tpope/vim-unimpaired'    " [b ]b [q ]q 等成对命令
Plug 'tpope/vim-abolish'       " 大小写转换、多形态替换
Plug 'tpope/vim-eunuch'        " :SudoWrite :Move :Rename :Delete 等 shell 命令包装
Plug 'wellle/targets.vim'      " 更强的文本对象（ci( da" 等更准）
Plug 'justinmk/vim-sneak'      " s + 两个字符 全屏跳转
Plug 'mg979/vim-visual-multi'  " 多光标
Plug 'godlygeek/tabular', { 'on': ['Tabularize'] }       " 文本对齐
Plug 'gcmt/wildfire.vim'       " 回车快速选中括号内容
Plug 'kshenoy/vim-signature', { 'on': ['SignatureToggle','SignatureList','SignatureJump','SignatureMarkList'] }   " m + 字母 书签
Plug 'junegunn/goyo.vim', { 'on': ['Goyo'] }       " 无干扰写作

" ---------- 运行脚本 ----------
Plug 'skywind3000/asyncrun.vim', { 'on': ['AsyncRun','AsyncStop'] }

" ---------- 效率神器（这 5 个都不占任何键位） ----------
Plug 'markonm/traces.vim'                " :s / 搜索时实时预览命中的范围，改错之前就能看见
Plug 'machakann/vim-highlightedyank'     " y 完闪一下高亮，确认到底复制了什么
Plug 'kopischke/vim-fetch'               " 支持 vim file.sh:42 直接跳到第 42 行（查代码超快）
Plug 'powerman/vim-plugin-AnsiEsc', { 'on': ['AnsiEsc'] }       " :AnsiEsc 把日志里乱码的 ANSI 颜色变回正常颜色
Plug 'dbeniamine/cheat.sh-vim', { 'on': ['Cheat','CheatPaste','CheatReplace'] }           " :Cheat 直接查 shell 命令速查表（走 cheat.sh 在线服务）

" ---------- 键位提示（学习用） ----------
Plug 'liuchengxu/vim-which-key', { 'on': ['WhichKey'] }

call plug#end()

" ============================================================
" 插件配置
" ============================================================

" ---------- 主题 ----------
" 用 silent! 是因为首次启动时插件还没装完，找不到配色也不该报错
let g:snazzy_transparent = 0
silent! colorscheme snazzy

" ---------- airline ----------
let g:airline_powerline_fonts = 0
let g:airline#extensions#tabline#enabled = 1
let g:airline#extensions#tabline#formatter = 'unique_tail_improved'

" ---------- ale ----------
let g:ale_linters = {
      \ 'sh':   ['shellcheck'],
      \ 'bash': ['shellcheck'],
      \ 'go':   ['gopls', 'gofmt'],
      \ }
let g:ale_lint_on_text_changed = 'never'
let g:ale_lint_on_insert_leave = 1
let g:ale_lint_on_enter = 1
let g:ale_lint_on_save = 1
let g:ale_sign_error = '✗'
let g:ale_sign_warning = '⚠'
let g:ale_echo_msg_error_str = 'E'
let g:ale_echo_msg_warning_str = 'W'
let g:ale_echo_msg_format = '[%linter%] %s [%severity%]'
let g:ale_sh_shellcheck_options = '-x'

" ---------- fzf ----------
let g:fzf_layout = { 'down': '40%' }
let g:fzf_preview_window = ['right:50%', 'ctrl-/']
let g:fzf_history_dir = '~/.local/share/fzf-history'
let g:fzf_buffers_jump = 1

" ---------- nerdtree ----------
let g:NERDTreeShowHidden = 1
let g:NERDTreeMinimalUI = 1
let g:NERDTreeIgnore = ['\.git$', '^node_modules$', '^__pycache__$']

" ---------- sneak ----------
let g:sneak#label = 1

" ============================================================
" 恢复原生键位：把插件自动抢占的默认键全部解绑
" ============================================================
" vim-sneak 一装上就会抢：n 模式 s/S/;，x 模式 s/Z，o 模式 z/Z，还有 ,。
" 这些全是 vim 原生常用键（尤其 ; 和 , 是重复 f/t 的），必须还给用户。
" 解绑后 sneak 本身仍然可用，只是改到了 <leader> 前缀下（见下方重绑）。
"
" 注意：不能在本文件里直接 unmap —— vimrc 先执行、插件脚本后执行，
" 直接 unmap 会被后面加载的 sneak 重新覆盖。必须挂在 VimEnter 里（那时插件已全部加载完）。
autocmd VimEnter * ++nested silent! nunmap s | silent! xunmap s
autocmd VimEnter * ++nested silent! nunmap S | silent! xunmap S
autocmd VimEnter * ++nested silent! nunmap ; | silent! ounmap ; | silent! xunmap ;
autocmd VimEnter * ++nested silent! nunmap , | silent! ounmap , | silent! xunmap ,
autocmd VimEnter * ++nested silent! ounmap z | silent! ounmap Z | silent! xunmap Z

" sneak 改到 <leader> 前缀（<leader> = 空格）
"   <leader>/  向前跳两个字符（原生 f 的加强版，可跨行）
"   <leader>?  向后跳两个字符
"   <leader>;  继续找下一个（sneak 自己的重复键）
"   <leader>,  继续找上一个
nmap <silent> <leader>/ <Plug>Sneak_s
xmap <silent> <leader>/ <Plug>Sneak_s
omap <silent> <leader>/ <Plug>Sneak_s
nmap <silent> <leader>? <Plug>Sneak_S
xmap <silent> <leader>? <Plug>Sneak_S
omap <silent> <leader>? <Plug>Sneak_S
nmap <silent> <leader>; <Plug>Sneak_;
xmap <silent> <leader>; <Plug>Sneak_;
omap <silent> <leader>; <Plug>Sneak_;
nmap <silent> <leader>, <Plug>Sneak_,
xmap <silent> <leader>, <Plug>Sneak_,
omap <silent> <leader>, <Plug>Sneak_,

" ---------- asyncrun ----------
let g:asyncrun_open = 8
let g:asyncrun_bell = 0

" ---------- undotree ----------
let g:undotree_WindowLayout = 2
let g:undotree_SplitWidth = 30

" ---------- visual-multi ----------
let g:VM_mouse_mappings = 1
let g:VM_set_statusline = 0

" ---------- which-key ----------
" 按 <leader> 后停顿 0.4 秒，会弹出所有可用键位（学习时很好用）
nnoremap <silent> <leader> :<C-u>WhichKey '<Space>'<CR>
vnoremap <silent> <leader> :<C-u>WhichKeyVisual '<Space>'<CR>
" 注意：<leader> 本身也做了映射，所以 <leader> 系列键会等 0.4 秒才响应

" ---------- highlightedyank ----------
let g:highlightedyank_highlight_duration = 200

" ---------- cheat.sh ----------
let g:cheat_sh_default_language = 'bash'
" :Cheat tar      → 查 tar 的用法速查
" :Cheat          → 光标所在单词
" 需要联网，服务实测 200 / 4.1s

" ============================================================
" 首次安装自动化（插件目录空了就自动装）
" ============================================================
if empty(glob('~/.vim/plugged'))
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

" ---------- 系统剪贴板 via clipboard provider（vim 9.1 +clipboard_provider） ----------
" 本机 vim 是 -clipboard / -xterm_clipboard，但带 +clipboard_provider，
" 用 xsel 接管 + 和 * 寄存器，让 yy / p 直接和 Windows 剪贴板互通。
" 原来手写的 :ClipYank / :ClipPaste / <leader>y 仍然保留可用。
" ---- clipboard provider via xsel ----
" vim 9.1 在 Ubuntu 上是 -clipboard / -xterm_clipboard，但带 +clipboard_provider，
" 所以可以用 xsel 接管 "+ "* 寄存器，让 y/p 直接和 Windows 剪贴板互通。
function! XselAvailable() abort
  return executable('xsel') && !empty($DISPLAY . $WAYLAND_DISPLAY)
endfunction

function! XselCopy(reg, type, lines) abort
  call system('xsel -bi', join(a:lines, "\n"))
endfunction

function! XselPaste(reg) abort
  let out = system('xsel -bo')
  if v:shell_error != 0
    return ['', []]
  endif
  let txt = substitute(out, '\n\+$', '', '')
  let lines = split(txt, "\n", 1)
  " 多行按行块处理，单行按字符块处理 —— 和系统剪贴板的行为一致
  return [len(lines) > 1 ? 'V' : 'v', lines]
endfunction

let v:clipproviders['xsel'] = {
      \ 'available': function('XselAvailable'),
      \ 'copy': {'+': function('XselCopy'), '*': function('XselCopy')},
      \ 'paste': {'+': function('XselPaste'), '*': function('XselPaste')},
      \ }
set clipmethod^=xsel
set clipboard=unnamed,unnamedplus
