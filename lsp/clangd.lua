return {
    cmd = {
        'clangd', '--background-index', '--clang-tidy',
        '--completion-style=detailed', '--function-arg-placeholders',
        '--limit-results=200', '--limit-references=1000',
    },
    filetypes = { 'c', 'cpp', 'objc', 'objcpp', 'cuda' },
    root_markers = { '.clangd', 'compile_commands.json', 'compile_flags.txt', '.git' },
}
