if executable('forge')
	augroup lsp_solidity
		autocmd!
		autocmd User lsp_setup call lsp#register_server({
			\ 'name': 'solidity',
			\ 'cmd': {server_info->['forge','lsp', '--stdio']},
			\ 'root_uri': {server_info->lsp#utils#path_to_uri(
			\   lsp#utils#find_nearest_parent_file_directory(
			\     lsp#utils#get_buffer_path(),
			\     ['foundry.toml', 'hardhat.config.js', 'hardhat.config.ts', 'package.json', '.git/']
			\   )
			\ )},
			\ 'whitelist': ['solidity'],
			\ })
	augroup END
endif
