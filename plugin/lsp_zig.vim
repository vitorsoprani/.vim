if executable('zls')
	augroup lsp_zls
		autocmd!
		autocmd User lsp_setup call lsp#register_server({
				\ 'name': 'zls',
				\ 'cmd': {server_info->['zls']},
				\ 'whitelist': ['zig'],
				\ })
		autocmd FileType zig setlocal omnifunc=lsp#complete
	augroup end
endif
