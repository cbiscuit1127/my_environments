call plug#begin()
    Plug 'mattn/emmet-vim'
    Plug 'preservim/nerdtree'
    Plug 'github/copilot.vim'
    Plug 'iamcco/markdown-preview.nvim', { 'do': { -> mkdp#util#install() }, 'for': ['markdown', 'vim-plug']}
call plug#end()

" ポップアップターミナルの定義
command! Terminal call popup_create(term_start([&shell], #{ hidden: 1, term_finish: 'close'}), #{ border: [], minwidth: winwidth(0)/2, minhegiht: &lines/2, })
nnoremap <C-/> :Terminal<CR>

" NERDTreeのトグルマッピング
nnoremap <C-t> :NERDTreeToggle<CR>

" markdown-previewの設定
nnoremap <C-p> :MarkdownPreviewToggle<CR>

set number		  " 行番号を表示
set relativenumber	  " 相対行番号を表示
set tabstop=4		  " タブ幅を4に設定
set shiftwidth=4	  " 自動インデントの幅を4に設定
set expandtab		  " タブをスペースに変換
set autoindent		  " 自動インデントを有効化
set smartindent		  " スマートインデントを有効化
set cursorline		  " カーソル行をハイライト
set clipboard=unnamedplus " システムクリップボードを使用
set wrap			  " 行を折り返す
set ignorecase		  " 検索を大文字小文字を区別しない
set smartcase		  " 大文字が含まれる場合は区別する
set incsearch		  " インクリメンタルサーチを有効化
set hlsearch		  " 検索結果をハイライト
set splitright		  " 垂直分割を右に開く
set splitbelow		  " 水平分割を下に開く

" ~/.vimrc ファイルの自動再読み込み
autocmd BufWritePost ~/.vimrc source ~/.vimrc

