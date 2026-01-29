" ~/.config/nvim/after/ftplugin/asm.vim
"
" Filetype settings for assembly (.asm) files.
" This configuration sets up the 'make' command to assemble and link
" assembly code using nasm and ld.

" Set 'makeprg' to a command that assembles the current file with NASM
" into an ELF64 object file, and then links it with ld to create an
" executable.
" - %: current file name (e.g., hello.asm)
" - %<: current file name without extension (e.g., hello)
setlocal makeprg=nasm\ -f\ elf64\ -o\ %<.o\ %\ &&\ ld\ -o\ %<\ %<.o

" Set 'errorformat' to parse error messages from nasm.
" This allows Neovim to populate the quickfix list with errors.
" - %f: filename
" - %l: line number
" - %m: error message
setlocal errorformat=%f:%l:\ error:\ %m

" Optional: Add a command to run the compiled executable directly.
" Usage: :Run
command! -buffer Run !./%<

" Notify the user that the configuration is loaded.
echom "Assembly make configuration loaded. Use :make to build and :Run to execute."
