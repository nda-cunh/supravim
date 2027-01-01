vim9script noclear

if exists('b:did_supravim_html_context_ftplugin')
	finish
endif
b:did_supravim_html_context_ftplugin = true

def UpdateCommentString(lnum: number = line('.')): string
	const column = max([1, match(getline(lnum), '\S') + 1])
	const syn = synIDattr(synID(lnum, column, 1), 'name')

	if syn =~? '^css'
		return '/* %s */'
	elseif syn =~? '^\(javascript\|js\)'
		return '// %s'
	endif
	return '<!-- %s -->'
enddef

b:UpdateCommentString = UpdateCommentString
&l:commentstring = '<!-- %s -->'
