if not game:IsLoaded() then
  game.Loaded:Wait()
end

local getgenv = getgenv or function()
  return _G
end

local arguments = ...; if not arguments then
  return
end

local scripts = {
  ["dandy's world autofarm"] = "https://raw.githubusercontent.com/sehrviz/quote/refs/heads/main/scripts/dandy's-world-autofarm.lua"
}

if scripts[arguments.load] then
  getgenv().quoteLoadArguments = arguments
  loadstring(game:HttpGet(scripts[arguments.load]))()
end
