" Plugin Manager Bootstrap
let s:vimplug_path = expand(g:vim_config_dir . "/autoload/plug.vim")

if !filereadable(s:vimplug_path)
    let s:curl = has("win32") ? "curl.exe" : "curl"
    let s:vimplug_url = "https://raw.githubusercontent.com" . 
                \ "/junegunn/vim-plug/master/plug.vim"
    let s:install_vimplug_command = 
                \ printf("%s -flo %s --create-dirs %s", s:curl, s:vimplug_path, s:vimplug_url)
    let g:plug_result = system(s:install_vimplug_command)
endif

let s:iceberg_path = expand(g:vim_config_dir . "/colors/iceberg.vim")
if !filereadable(s:iceberg_path)
    let s:curl = has("win32") ? "curl.exe" : "curl"
    let s:iceberg_url = "https://raw.githubusercontent.com" . 
                \ "/cocopon/iceberg.vim/master/colors/iceberg.vim"
    let s:install_iceberg_command =
                \ printf("%s -flo %s --create-dirs %s", s:curl, s:iceberg_path, s:iceberg_url)
    let s:resp = system(s:install_iceberg_command)
    colorscheme iceberg
endif
