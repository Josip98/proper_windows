# Neovim replaces Vim as the editor
Set-Alias -Name vim -Value nvim
Set-Alias -Name vi  -Value nvim
$env:EDITOR = 'nvim'
$env:VISUAL = 'nvim'
