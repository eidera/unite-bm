"
" gather file candidates
"
function! unite#sources#bm#helper#gather_candidates_file()
  let targets = s:get_targets()
  let candidates = []
  for target in targets
    let values = split(target, ':')
    let identity = values[0]
    let path = substitute(values[1], '^  *', '', '')
    let path = substitute(path, '  *$', '', '')

    let candidates = add(candidates , {'name' : target , 'path' : path })
  endfor

  return map(candidates , '{
          \ "word" : v:val.name ,
          \ "kind" : "file" ,
          \ "action__path"      : v:val.path ,
          \ "action__directory" : fnamemodify(v:val.path , ":p:h") ,
          \ }')
endfunction

function! s:get_targets()
  return systemlist('bm list')
endfunction
