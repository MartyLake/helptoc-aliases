vim9script

# Override the :HelpToc command installed by Vim's bundled opt/helptoc/
# package (auto-loaded on startup in MacVim 9.2 / Vim 9 defaults).
#
# Two reasons this override is necessary, not just cosmetic:
#
# 1. The bundled plugin/helptoc.vim runs after our bundle's plugin/, so
#    if we also define :HelpToc there the second definition raises E174.
#
# 2. The bundled plugin uses `import autoload '../autoload/helptoc.vim'`,
#    a script-relative path that always resolves to the bundled
#    autoload, bypassing our patched copy in autoload/helptoc.vim. The
#    import below uses an rtp-relative path so the lookup hits this
#    bundle (which precedes pack/dist/opt in 'runtimepath').

import autoload 'helptoc.vim'

command! -bar HelpToc helptoc.Open()
