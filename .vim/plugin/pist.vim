" Personal Assist Tools(pist)
if exists('g:loaded_pist')
    finish
endif
let g:loaded_pist = 1

let g:pist_memo_directory = get(g:, 'pist_memo_directory', expand("$HOME/.pist/memo"))
let g:pist_todo_filepath = get(g:, 'pist_todo_filepath', expand("$HOME/.pist/todo.memo"))

command! -nargs=0 CreateMemo :call pist#memo#create()
command! -nargs=0 OpenMemo :call pist#memo#open()
command! -nargs=0 OpenToDo :call pist#todo#open()
command! -nargs=0 ToggleCheckBox :call pist#todo#toggle_checkbox()
command! -nargs=0 DeleteCheckedTasks :call pist#todo#delete_checked_tasks()
