vim9script

# Personal-fork default aliases: route xmd and vimwiki buffers through
# helptoc's markdown parser. Sourced before plugin/helptoc.vim and before
# the autoload script's UpdateUserSettings(), which uses get() so this
# pre-seeded value is preserved instead of being replaced by an empty dict.

g:helptoc = exists('g:helptoc') ? g:helptoc : {}
g:helptoc.filetype_aliases = get(g:helptoc, 'filetype_aliases', {
    xmd: 'markdown',
    vimwiki: 'markdown',
})
