"
" gather candidates
"
function! unite#sources#bm#collector#list#candidates(source)
  return unite#sources#bm#helper#gather_candidates_file()
endfunction
