function! pist#memo#create()
    let l:title = input("Title: ")
    if l:title == ""
        return
    endif
    let l:datetime = strftime('%Y%m%d_%H%M')
    let l:memo_fname = l:datetime . "_" . l:title
    let l:memo_path = expand(g:pist_memo_directory . "/" . l:memo_fname . ".memo")
    if !isdirectory(g:pist_memo_directory)
        call mkdir(g:pist_memo_directory, 'p')
    endif
    execute "split " . l:memo_path
endfunction

function! pist#memo#open()
    call fzf#run({'source': split(globpath(g:pist_memo_directory, "*.memo")), 'sink': 'split'})
endfunction
