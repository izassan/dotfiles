function! pist#todo#open()
    if !filereadable(g:pist_todo_filepath)
        let l:content = ['# TODO List', '## Category', '- [ ] ToDo']
        call writefile(l:content, g:pist_todo_filepath)
    endif

    execute "split " . g:pist_todo_filepath
endfunction

function! pist#todo#toggle_checkbox()
    let l:line = getline('.')
    if l:line =~# escape('^- [ ]', '[]')
        let l:line = substitute(l:line, escape('- [ ]', '[]'), escape('- [✓]', '[]'), '1')
    elseif l:line =~# escape('^- [✓]', '[]')
        let l:line = substitute(l:line, escape('- [✓]', '[]'), escape('- [ ]', '[]'), '1')
    else
        return
    endif
    call setline('.', l:line)
endfunction

function! pist#todo#delete_checked_tasks()
    for lnum in range(line('$'), 1, -1)
        let l:line = getline(lnum)

        if l:line =~# escape('^- [✓]', '[]')
            call deletebufline('%', lnum)
        endif
    endfor
endfunction
