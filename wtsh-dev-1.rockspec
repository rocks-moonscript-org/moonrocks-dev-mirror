package = "wtsh"
version = "dev-1"
source = {
   url = "https://git.sr.ht/~rosell/wtsh"
}
description = {
   detailed = [[
This is inspired by the eDEX-UI project but more usable and runs on a terminal
(a terminal terminal emulator) and provides some utilities like a launcher and
multiple windows and a browser.]],
   homepage = "https://mariorosell.es/wiki/wtsh",
   license = "h0bsd"
}
dependencies = {
    "luaposix", "lcurses"
}
build = {
   type = "builtin",
   modules = {
      wtsh = "wtsh.lua"
   }
}
