vim9script

export def Gdbf()
	if !exists(':Termdebug')
		packadd termdebug
	endif
	g:termdebug_config = extend(get(g:, 'termdebug_config', {}), {wide: 1})

    var save_sb = &splitbelow
    var save_sr = &splitright

    set nosplitbelow
    set nosplitright

	if &filetype != 'c' && &filetype != 'cpp' && &filetype != 'vala' && &filetype != 'hpp'
		echo g:SupraGettext("What exactly do you want to debug?")
	else
		set splitbelow nosplitbelow
		set splitright nosplitright
		SupraTreeClose
		if !filereadable("Makefile")
			exec ":Termdebug -n ./a.out"
		else
			exec ":Termdebug -n"
		endif
	endif

    &splitbelow = save_sb
    &splitright = save_sr
enddef
