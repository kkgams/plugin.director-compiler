" Vim syntax file
" Language: Director

if exists("b:current_syntax")
  finish
endif

syntax case ignore

" Names are case-insensitive. Entity identifiers may contain _, -, :, and +.
syntax match directorEntity /\<[A-Za-z][A-Za-z0-9_:+-]*\>/

" Rule sections must start at column 1 and include the trailing colon.
syntax match directorDirective /^\%(ON\|IF\|DO\)\ze:/

" Property names follow a dot, optionally prefixed by ! (query negation)
" or - (property removal).
syntax match directorProperty /[A-Za-z0-9_:][A-Za-z0-9_:]*/ contained

syntax match directorSelector /[$*]/
syntax match directorNumber /-\?\<\d\+\>/
syntax match directorOperator /[=<>+!-]/
syntax match directorDelimiter /[().:]/
syntax match directorPropertyContainer /\.\s*[!-]\?\s*[A-Za-z0-9_:][A-Za-z0-9_:]*/ contains=directorProperty,directorOperator,directorDelimiter

" Signals are printable ASCII strings; only quote and backslash escapes are valid.
syntax region directorSignal start=/"/ skip=/\\["\\]/ end=/"/ oneline contains=directorEscape
syntax match directorEscape /\\["\\]/ contained
syntax match directorComment /#.*/ contains=@Spell

highlight default link directorDirective Keyword
highlight default link directorEntity Constant
highlight default link directorProperty Identifier
highlight default link directorSelector Special
highlight default link directorNumber Number
highlight default link directorOperator Operator
highlight default link directorDelimiter Delimiter
highlight default link directorSignal String
highlight default link directorEscape SpecialChar
highlight default link directorComment Comment

let b:current_syntax = "director"
