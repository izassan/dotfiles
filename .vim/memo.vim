augroup memo_filetype
    autocmd BufNewFile,BufRead *.memo setfiletype memo
    autocmd BufNewFile,BufRead *.memo runtime! syntax/markdown.vim
augroup END

function! CreateMemo()
    let l:memo_dir = expand("$HOME/.memo")
    let l:memo_fname = input("filename: ")
    if l:memo_fname == ""
        return
    endif
    let l:memo_path = expand(l:memo_dir . "/" . l:memo_fname . ".memo")
    if !isdirectory(l:memo_dir)
        call mkdir(l:memo_dir)
    endif
    execute "split " . l:memo_path
endfunction
command! -nargs=0 CreateMemo :call CreateMemo()

function! OpenMemo()
    call fzf#run({'source': split(globpath(expand("$HOME/.memo"), "*.memo")), 'sink': 'split'})
endfunction
command! -nargs=0 OpenMemo :call OpenMemo()

" Memo
noremap [Memo] <Nop>
nmap <Leader>m [Memo]

nnoremap [Memo]c :CreateMemo<CR>
nnoremap [Memo]o :OpenMemo<CR>
