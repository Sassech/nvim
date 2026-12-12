-- Locate installed Java homes by reading each JDK's `release` file.
local M = {}

local function homes()
  return vim.list_extend(
    vim.fn.glob("/usr/lib/jvm/*", false, true),
    vim.fn.glob("/Library/Java/JavaVirtualMachines/*/Contents/Home", false, true)
  )
end

local function major_of(home)
  local ok, lines = pcall(vim.fn.readfile, home .. "/release")
  return ok and tonumber(table.concat(lines, "\n"):match('JAVA_VERSION="(%d+)')) or nil
end

--- Newest Java home with min <= major <= max (max optional), preferring full JDKs (javac).
---@param min integer
---@param max? integer
---@return string?
function M.find_home(min, max)
  local best, best_score = nil, -1
  for _, home in ipairs(homes()) do
    local major = major_of(home)
    if major and major >= min and (not max or major <= max) and vim.fn.executable(home .. "/bin/java") == 1 then
      local score = major + (vim.fn.executable(home .. "/bin/javac") == 1 and 1000 or 0)
      if score > best_score then
        best, best_score = vim.fn.resolve(home), score
      end
    end
  end
  return best
end

return M
