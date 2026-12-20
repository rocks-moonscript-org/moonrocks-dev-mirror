rockspec_format = "3.0"
package = "neotest-kotlin-jvm"
version = "scm-1"

source = {
  url = "git+https://github.com/ajmal-amirzad/neotest-kotlin",
}

description = {
  summary = "neotest adapter for Kotlin: Kotest, kotlin.test and JUnit 4/5/6 with Gradle and Maven",
  detailed = [[
Run and debug Kotlin tests from Neovim with neotest. Supports Kotest (all spec
styles, nested containers), kotlin.test and JUnit 4, 5 and 6 (including
@Nested, @ParameterizedTest and @DisplayName), in Gradle and Maven projects.
Failures are shown on the line that failed. Requires the Kotlin tree-sitter
parser. The Lua module is require("neotest-kotlin").
]],
  homepage = "https://github.com/ajmal-amirzad/neotest-kotlin",
  issues_url = "https://github.com/ajmal-amirzad/neotest-kotlin/issues",
  license = "MIT",
  labels = { "neovim", "neotest", "kotlin", "kotest", "junit", "gradle", "maven" },
}

dependencies = {
  "lua >= 5.1",
  "neotest",
  "nvim-nio",
}

build = {
  type = "builtin",
  modules = {
    ["neotest-kotlin"] = "lua/neotest-kotlin/init.lua",
    ["neotest-kotlin.command"] = "lua/neotest-kotlin/command.lua",
    ["neotest-kotlin.config"] = "lua/neotest-kotlin/config.lua",
    ["neotest-kotlin.discover"] = "lua/neotest-kotlin/discover.lua",
    ["neotest-kotlin.project"] = "lua/neotest-kotlin/project.lua",
    ["neotest-kotlin.reports"] = "lua/neotest-kotlin/reports.lua",
    ["neotest-kotlin.results"] = "lua/neotest-kotlin/results.lua",
    ["neotest-kotlin.util"] = "lua/neotest-kotlin/util.lua",
  },
  -- the Gradle init script and the :help file
  copy_directories = { "doc", "scripts" },
}
