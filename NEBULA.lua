-- NEBULA loader: downloads the menu from GitHub and runs it
-- Usage in executor: loadstring(readfile("NEBULA.lua"))()
-- or paste into NEBULA menu once. The menu itself is NOT stored here.

local MENU_URL = "https://raw.githubusercontent.com/wepogp/nebula/refs/heads/main/NEBULA_menu_fixed.lua"
local CACHE_FILE = "NEBULA_menu_cache.lua"

local function isMenuCode(s)
    return type(s) == "string"
        and #s > 200
        and s:find("ScreenGui", 1, true) ~= nil
        and s:find("NEBULA", 1, true) ~= nil
        and s:sub(1, 1) ~= "<"
end

local function httpGet(url)
    -- 1) standard executor helper
    local ok, res = pcall(function()
        return game:HttpGet(url)
    end)
    if ok and isMenuCode(res) then
        return res
    end

    -- 2) request (Delta / Synapse-style)
    if type(request) == "function" then
        local ok2, r = pcall(function()
            return request({ Url = url, Method = "GET" })
        end)
        if ok2 and type(r) == "table" and isMenuCode(r.Body) then
            return r.Body
        end
    end

    -- 3) http_request (older executors)
    if type(http_request) == "function" then
        local ok3, r = pcall(function()
            return http_request({ Url = url, Method = "GET" })
        end)
        if ok3 and type(r) == "table" and isMenuCode(r.Body) then
            return r.Body
        end
    end

    -- 4) syn.request
    if type(syn) == "table" and type(syn.request) == "function" then
        local ok4, r = pcall(function()
            return syn.request({ Url = url, Method = "GET" })
        end)
        if ok4 and type(r) == "table" and isMenuCode(r.Body) then
            return r.Body
        end
    end

    return nil
end

local code = httpGet(MENU_URL .. "?t=" .. tostring(os.time()))

if not code then
    -- offline fallback: last successfully downloaded copy
    if type(readfile) == "function" then
        local ok, cached = pcall(readfile, CACHE_FILE)
        if ok and isMenuCode(cached) then
            code = cached
            warn("NEBULA_LOADER cache_fallback")
        end
    end
end

if not code then
    warn("NEBULA_LOADER failed: could not download menu")
    return
end

if type(writefile) == "function" then
    pcall(writefile, CACHE_FILE, code)
end

local fn, err = loadstring(code, "@NEBULA_menu")
if not fn then
    warn("NEBULA_LOADER compile_err " .. tostring(err))
    return
end

local ok, runErr = pcall(fn)
if not ok then
    warn("NEBULA_LOADER run_err " .. tostring(runErr))
    return
end

warn("NEBULA_LOADER ok")
