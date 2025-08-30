# jump-to-ansible-role

Jump-to-ansible-role is a Vim plugin that provides the `JumpToAnsibleRole()`
function to open the `tasks/main.y[a]ml` file for the role name under the
cursor.

Just map the function to a convenient key such as:

    autocmd FileType yaml nnoremap <localleader>gr :call JumpToAnsibleRole()<CR>
    autocmd FileType yaml vnoremap <localleader>gr :call JumpToAnsibleRole()<CR>

The path to roles is determined each time the function is called, using
`GetRolesPath()`. If your project uses `ansible.cfg` to set the role search
path, Vim's working directory must be the directory containing your
`ansible.cfg` file.

## GetRolesPath()

This function is called to get the ansible role search path. It may be useful in
general.

## Ackowledgements

The original
[JumpToAnsibleRole](https://gist.github.com/mtyurt/3529a999af675a0aff00eb14ab1fdde3)
function.
