local function deep_equal(a, b)
    local function iter(a, b, path)
        if a == b then return true end
        if type(a) == "table" and type(b) == "table" then
            for k, v in pairs(b) do
                -- check if all keys in `b` exist in `a`.
                if type(a[k]) == "nil" then
                    -- print("differ: not on a:", path .. "." .. k)
                    return false
                end
            end
            for k, v in pairs(a) do
                if not iter(b[k], a[k], path .. "." .. k) then return false end
            end
            return true
        end
        -- print("differ:", tostring(a) .. " ~= " .. tostring(b))
        return false
    end
    return iter(a, b, "")
end

local function serialize_iter(a, output, indent)
    local inner_indent = indent .. "    "
    if type(a) == "table" then
        output("{\n")
        for k, v in pairs(a) do
            output(inner_indent)
            if type(k) == "string" then
                output(string.format("[%q] = ", k))
            else
                output(string.format("[%3s] = ", k))
            end
            serialize_iter(v, output, inner_indent)
            output(",\n")
        end
        output(indent .. "}")
    elseif type(a) == "string" then
        output(string.format("%q", a))
    else
        output(tostring(a))
    end
end

local function serialize(a)
    local output = ""
    serialize_iter(a, function(x)
            output = output .. x
    end, "")
    return output
end

local logger = print
local function log(...)
    if logger then
        logger(...)
    end
end

local function set_logger(proc)
    logger = proc
end

local module = {
    new_class = function(prototype)
        return {
            new = function(self, o)
                o = o or {}
                setmetatable(o, self)
                self.__index = self
                self.__newindex = function(tbl, key, value)
                    assert(type(tbl) == "table")
                    if type(rawget(prototype, key)) == "nil" then
                        error("Unknown key: " .. key)
                    end
                    rawset(tbl, key, value)
                end
                return o
            end
        }
    end,

    shuffle = function(tbl)
        for i = #tbl, 1, -1 do
            local m = math.random(i)
            tbl[i], tbl[m] = tbl[m], tbl[i]
        end
    end,

    deep_equal = deep_equal,

    serialize = serialize,

    clone_table = function(tbl)
        return loadstring("return " .. serialize(tbl))()
    end,

    log = log,
    set_logger = set_logger,
}

return module
