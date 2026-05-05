syntax on
set number
set tabstop=4
set shiftwidth=4
set expandtab
set termguicolors
set background=dark
set clipboard=unnamed
set mouse=a
function! OSC52Yank()
  let l:content = join(getreg('"', 1, 1), "\n")
  let l:base64 = system('base64', l:content)
  let l:base64 = substitute(l:base64, '\n', '', 'g')
  call system('printf "\e]52;c;' . l:base64 . '\a" > /dev/tty')
endfunction

augroup OSC52
  autocmd!
  autocmd TextYankPost * call OSC52Yank()
augroup END
