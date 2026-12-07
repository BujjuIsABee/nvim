-- Gets the link to a GitHub repository.
-- @param repo string
-- @return string
_G.gh = function(repo) return "https://github.com/" .. repo end

require("options")
require("plugins.diagnostic")
require("plugins.lsp")
require("plugins.snacks")
require("plugins.ui")
