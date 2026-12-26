function! memo#create()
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

function! memo#open()
    call fzf#run({'source': split(globpath(expand("$HOME/.memo"), "*.memo")), 'sink': 'split'})
endfunction
