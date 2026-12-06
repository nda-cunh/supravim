vim9script

export def Check()
	var msg = [
		"━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━",
		" ⚠️  " .. g:SupraGettext("Error: Unsupported Vim Version Detected!") .. " ⚠️ ",
		" " .. g:SupraGettext("SupraVim needs Vim version 9.0 or higher to function properly."),
		"━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
	]

	echohl ErrorMsg
	for line in msg
		echo line
	endfor
	echohl None

	var choice = confirm(
		g:SupraGettext("Do you want to update Vim now? with suprapack"),
		g:SupraGettext("&Yes") .. "\n" .. g:SupraGettext("&No"), 1)

	if choice == 1
		!suprapack add vim
		
		echohl Question
		echo g:SupraGettext("Installation complete. Please restart Vim.")
		echohl None
	else
		echohl WarningMsg
		echo g:SupraGettext("SupraVim will not be loaded. Falling back to minimal mode.")
		echohl None
	endif
enddef
