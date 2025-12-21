call plug#begin()
    Plug 'mattn/emmet-vim'
    Plug 'preservim/nerdtree'
    Plug 'github/copilot.vim'
    Plug 'iamcco/markdown-preview.nvim', { 'do': { -> mkdp#util#install() }, 'for': ['markdown', 'vim-plug']}

    " vimでpython language serverを利用
    " コード理解(Go to Definition), 使用箇所一覧(References), ドキュメント表示(docstring)
    " 補完
    " エラー検出
    " コード品質(lint=flake8, format=black, import整理=isort)
    " Rename, Quick Fixなど
    " LSPクライアント
    Plug 'prabirshrestha/vim-lsp'
    
    " 補完エンジン
    Plug 'mattn/vim-lsp-settings'
    Plug 'prabirshrestha/asyncomplete.vim'
    Plug 'prabirshrestha/asyncomplete-lsp.vim'
call plug#end()

" ポップアップターミナルの定義
command! Terminal call popup_create(term_start([&shell], #{ hidden: 1, term_finish: 'close'}), #{ border: [], minwidth: winwidth(0)/2, minhegiht: &lines/2, })
nnoremap <C-s> :Terminal<CR>

" NERDTreeのトグルマッピング
nnoremap <C-t> :NERDTreeToggle<CR>

" markdown-previewの設定
nnoremap <C-p> :MarkdownPreviewToggle<CR>

" LSP 有効化
let g:lsp_log_verbose = 1
let g:lsp_diagnostics_enabled = 1

" Pythonファイルでpylsp起動
" terminalで pip install python-lsp-server[all]
" を実行してpylspをインストールしておくこと
augroup lsp_python
    autocmd!
    autocmd FileType python call lsp#enable()
augroup END

" よく使うLSP操作
" Go to Definition
nnoremap gd :LspDefinition<CR>

" References List
nnoremap gr :LspReferences<CR>

" Hover show doc
nnoremap K :LspHover<CR>

" Rename
nnoremap <leader>rn :LspRename<CR>

" format
nnoremap <leader>f :LspDocumentFormat<CR>

set number		  " 行番号を表示
set relativenumber	  " 相対行番号を表示
set tabstop=2		  " タブ幅を4に設定
set shiftwidth=2	  " 自動インデントの幅を4に設定
set expandtab		  " タブをスペースに変換
set autoindent		  " 自動インデントを有効化
set smartindent		  " スマートインデントを有効化
set cursorline		  " カーソル行をハイライト
" set clipboard=unnamedplus " システムクリップボードを使用
set wrap			  " 行を折り返す
set ignorecase		  " 検索を大文字小文字を区別しない
set smartcase		  " 大文字が含まれる場合は区別する
set incsearch		  " インクリメンタルサーチを有効化
set hlsearch		  " 検索結果をハイライト
set splitright		  " 垂直分割を右に開く
set splitbelow		  " 水平分割を下に開く

" ~/.vimrc ファイルの自動再読み込み
" autocmdはイベント発生時に特定のコマンドを実行するための仕組み
" BufWritePostはバッファが書き込まれた後に発生するイベント
autocmd BufWritePost ~/.vimrc source ~/.vimrc

