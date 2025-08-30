" Load the main task file for role under the cursor
"
function! GetRolesPath()
    " Read ansible configuration into a scratch buffer
    :silent! enew
    :silent! read !ansible-config dump

    :silent! g!/DEFAULT_ROLES_PATH/d    " get the line we want
    :silent! s/DEFAULT_ROLES_PATH.*\[// " strip prefix
    :silent! s/]$//                     " strip suffix
    :silent! s/'//g                     " remove quotes

    let l:path = getline(1)
    bdelete!

    return l:path
endfunction

function! JumpToAnsibleRole()
    let l:role_paths = GetRolesPath()
    " Restore previous cursor location
    :normal g`"

    " Create path to main task file of role under cursor
    let l:tasks_main      = expand('<cfile>') . '/tasks/main.y*ml'

    " Search for role task file
    let l:found_role_path = globpath(l:role_paths, l:tasks_main, 0, 1)
    if l:found_role_path == []
        echo l:tasks_main . ' not found'
    else
        " Open the first match
        execute 'edit ' . fnameescape(l:found_role_path[0])
    endif
endfunction

