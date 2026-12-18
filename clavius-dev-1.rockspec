rockspec_format = '3.0'
package = 'clavius'
version = 'dev-1'

source = {
    url = 'git+https://github.com/dearoneesama/clavius.git',
}

description = {
    summary = 'Deductive program verifier for subset of LuaJIT.',
    detailed = 'Clavius checks that LuaJIT programs are correct. One states what their code should do as LuaLS-style '
        .. 'comment annotations, and Clavius checks, without running the code, that it does so on every possible '
        .. 'execution. It can prove facts that LuaJIT itself never checks, such as that integer arithmetic stays '
        .. 'within ±2^53, where doubles hold every integer exactly.',
    homepage = 'https://github.com/dearoneesama/clavius',
    license = 'MIT',
}

dependencies = {
    'lua ~> 5.1', -- LuaJIT reports itself as Lua 5.1
    'argparse == 0.7.2',
    'luacheck == 1.2.0',
}

test_dependencies = {
    'busted == 2.3.0',
    'penlight == 1.15.0',
    'luacov == 0.17.0',
}

test = {
    type = 'busted',
}

build = {
    type = 'builtin',
    install = {
        -- an install table turns off LuaRocks' search of bin/
        bin = { clavius = 'bin/clavius' },
        lua = {
            ['clavius.luals.clavius.config'] = 'luals/clavius/config.json',
            ['clavius.luals.clavius.library.clavius'] = 'luals/clavius/library/clavius.lua',
            ['clavius.luals.clavius.library.seq'] = 'luals/clavius/library/seq.lua',
            ['clavius.luals.clavius.library.str'] = 'luals/clavius/library/str.lua',
            ['clavius.meta.LICENSE-luals'] = 'src/clavius/meta/LICENSE-luals.txt',
        },
    },
}
