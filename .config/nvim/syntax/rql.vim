" Vim syntax file
" Language: RavenDB Query Language (RQL)

if exists("b:current_syntax")
    finish
endif

syntax case ignore

" JavaScript bodies: declare function, select { }, update { }
syntax include @rqlJS syntax/javascript.vim
unlet! b:current_syntax
syntax case ignore

syntax keyword rqlKeyword from index where load include
syntax keyword rqlKeyword limit offset filter filter_limit
syntax keyword rqlKeyword as with match distinct explain timings counters
syntax keyword rqlKeyword revisions cmpxchg time series to
syntax match rqlKeyword /\<order\s\+by\>/
syntax match rqlKeyword /\<group\s\+by\>/
" Matches, not keywords: keywords would override the JS block regions below.
syntax match rqlKeyword /\<\(select\|update\|declare\|function\)\>/
syntax keyword rqlOperator and or not in all between
syntax keyword rqlOrder asc desc
syntax keyword rqlBoolean true false
syntax keyword rqlNull null

syntax match rqlFunction /\<\(search\|exists\|startsWith\|endsWith\|boost\|regex\|lucene\|exact\|fuzzy\|proximity\|intersect\|moreLikeThis\|id\|count\|sum\|key\|facet\|suggest\|highlight\|explanations\|random\|score\)\ze\s*(/
syntax match rqlFunction /\<spatial\.\(within\|contains\|intersects\|disjoint\|point\|circle\|wkt\|distance\)\ze\s*(/
syntax match rqlFunction /\<vector\.search\ze\s*(/

syntax match rqlSpecialCollection /@\(all_docs\|empty\)\>/
syntax match rqlMetadata /@metadata\>\|@[a-z_-]\+/ contained
syntax match rqlParameter /\$[A-Za-z_][A-Za-z0-9_]*/
syntax match rqlNumber /\<\d\+\(\.\d\+\)\?\>/
syntax match rqlComparison /==\|!=\|<=\|>=\|[<>=]/

syntax region rqlString start=/'/ skip=/\\'/ end=/'/ contains=rqlMetadata
syntax region rqlString start=/"/ skip=/\\"/ end=/"/ contains=rqlMetadata

syntax match rqlComment "//.*$" contains=@Spell
syntax region rqlComment start="/\*" end="\*/" contains=@Spell

" Braces after these keywords contain JavaScript.
" rqlJSBraces is defined after the include so it wins over JS brace
" matches and keeps nested { } balanced.
syntax region rqlJSBraces matchgroup=Delimiter start=/{/ end=/}/
    \ contained contains=@rqlJS,rqlJSBraces
syntax region rqlJSBlock matchgroup=rqlKeyword
    \ start=/\<\(select\|update\)\_s*\ze{/ end=/}\@<=/
    \ contains=rqlJSBraces keepend
syntax region rqlJSBlock matchgroup=rqlKeyword
    \ start=/\<declare\_s\+function\>/ end=/}\@<=/
    \ contains=rqlJSFunctionHead,rqlJSBraces
syntax match rqlJSFunctionHead /\_s*[A-Za-z_$][A-Za-z0-9_$]*\_s*([^)]*)\_s*/
    \ contained contains=rqlParameter

highlight default link rqlKeyword Keyword
highlight default link rqlOperator Operator
highlight default link rqlOrder Keyword
highlight default link rqlBoolean Boolean
highlight default link rqlNull Constant
highlight default link rqlFunction Function
highlight default link rqlSpecialCollection Special
highlight default link rqlMetadata Special
highlight default link rqlParameter Identifier
highlight default link rqlNumber Number
highlight default link rqlComparison Operator
highlight default link rqlString String
highlight default link rqlComment Comment
highlight default link rqlJSFunctionHead Function

let b:current_syntax = "rql"
