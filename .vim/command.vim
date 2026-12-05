function! CopyFileContent()
    let l:buffer_content = getbufline("", "1", "$")
    call setreg("+", l:buffer_content)
endfunction
command! -nargs=0 CopyFileContent :call CopyFileContent()
