"
" autoload/unite/sources/bm/model.vim
"   unite#sources#bm#model#candidates
"     [
"       {  
"         word   : file_name,
"         kind   : file ,
"         action__path      : path ,
"         action__directory : fnamemodify(v:val.path , ":p:h") ,
"       },
"       {
"         word   : command_name,
"         kind   : command ,
"         action__command : command_hoge
"       },
"       ...
"     ]
"
"   source name => model
"

call unite#util#set_default('g:unite_bm_execute_cmd'  , 'VimShellExecute')

let s:source = {}
"
" define sources
"
function! unite#sources#bm#define()
  
  let rel_path = 'autoload/unite/sources/bm/collector/*.vim'
  let names    = map(split(globpath(&runtimepath, rel_path), "\<NL>") , 
                     \ 'fnamemodify(v:val , ":t:r")')
  let list = []
  for val in names
    let source = copy(s:source)
    let source.description = "candidates from " . val . " list"
    let source.name =  "bm/" . val
    call add(list , source)
  endfor
  return list
endfunction
"
" gather candidates
"
function! s:source.gather_candidates(args, context)
  return s:gather_candidates(self)
endfunction
"
"
function! s:gather_candidates(source)
  let func_name = "unite#sources#bm#collector#" . 
        \ substitute(a:source.name , 'bm/' , '' , '') . "#candidates"
  return {func_name}(a:source)
endfunction
