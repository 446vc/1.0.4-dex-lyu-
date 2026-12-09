---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
local function __DEXUTILITYUR67()
  ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
  local _type, _typeof, _pcall, _warn = type, typeof, pcall, warn
  local function fail()
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    _warn("[DEXUTILITYNN31] Environment Check Failed")
    return false
  end
  local function check(f)
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    local s, r = _pcall(f)
    if (((not s)) or ((r ~= true))) then
      return fail()
    end
    return true
  end
  if (not check(function()
  if (((_type("") ~= "string") or (_type(0) ~= "number")) or (_type(nil) ~= "nil")) then
    return false
  end
  if (((_type(true) ~= "boolean") or (_type({}) ~= "table")) or (_type(print) ~= "function")) then
    return false
  end
  if ((math["floor"]((-1.25)) ~= (-2)) or (math["floor"](1.9) ~= 1)) then
    return false
  end
  if ((math["ceil"](1.2) ~= 2) or (math["abs"]((-17)) ~= 17)) then
    return false
  end
  if ((select("#", nil, false, nil) ~= 3) or (select(2, 7, 8, 9) ~= 8)) then
    return false
  end
  if ((tonumber(" -23 ") ~= (-23)) or (tonumber("ff", 16) ~= 255)) then
    return false
  end
  if ((tostring(1) ~= "1") or (tostring(true) ~= "true")) then
    return false
  end
  if ((not rawequal(print, print)) or rawequal({}, {})) then
    return false
  end
  return true
end)) then
    return false
  end
  if (not check(function()
  local ok, a, b, c = _pcall(function()
  return 1, nil, 3
end)
  if ((((not ok) or (a ~= 1)) or (b ~= nil)) or (c ~= 3)) then
    return false
  end
  local eok, e = _pcall(function()
  error(17, 0)
end)
  if (eok or (e ~= 17)) then
    return false
  end
  local r = table["pack"](_pcall(function(p, q, s)
  if (((p ~= 11) or (q ~= nil)) or (s ~= 33)) then
    error(29, 0)
  end
  return nil, "ok", nil, 77, nil
end, 11, nil, 33))
  if ((((r["n"] ~= 6) or (r[1] ~= true)) or (r[2] ~= nil)) or (r[3] ~= "ok")) then
    return false
  end
  if (((r[4] ~= nil) or (r[5] ~= 77)) or (r[6] ~= nil)) then
    return false
  end
  local xok, xv = xpcall(function()
  error(23, 0)
end, function(v)
  return (v * 2)
end)
  if (xok or (xv ~= 46)) then
    return false
  end
  return true
end)) then
    return false
  end
  if (not check(function()
  local t = {10, 20, 30}
  if (((#t) ~= 3) or (rawlen(t) ~= 3)) then
    return false
  end
  table["insert"](t, 2, 99)
  if ((t[2] ~= 99) or ((#t) ~= 4)) then
    return false
  end
  local rm = table["remove"](t, 2)
  if ((rm ~= 99) or ((#t) ~= 3)) then
    return false
  end
  local s = {3, 1, 2}
  table["sort"](s)
  if (((s[1] ~= 1) or (s[2] ~= 2)) or (s[3] ~= 3)) then
    return false
  end
  if (table["concat"]({"a", "b", "c"}, ",") ~= "a,b,c") then
    return false
  end
  local mt = {["__index"] = function(_, k)
  return (k .. "!")
end, ["__newindex"] = function(tt, k, v)
  rawset(tt, ("_" .. k), v)
end, ["__add"] = function()
  return 42
end, ["__tostring"] = function()
  return "obj"
end}
  local p = setmetatable({}, mt)
  if (p["abc"] ~= "abc!") then
    return false
  end
  p["k"] = 7
  if (rawget(p, "_k") ~= 7) then
    return false
  end
  if ((((p + p)) ~= 42) or (tostring(p) ~= "obj")) then
    return false
  end
  return true
end)) then
    return false
  end
  if (not check(function()
  if (string["char"](65, 66, 67) ~= "ABC") then
    return false
  end
  if (string["byte"]("ABC", 2) ~= 66) then
    return false
  end
  if (string["sub"]("abcdef", 2, 4) ~= "bcd") then
    return false
  end
  if (string["rep"]("xy", 3) ~= "xyxyxy") then
    return false
  end
  if (string["reverse"]("abc\000") ~= "\000cba") then
    return false
  end
  if (string["format"]("%02x:%s", 15, "ok") ~= "0f:ok") then
    return false
  end
  return true
end)) then
    return false
  end
  if (not check(function()
  if ((math["min"](9, 3, 7) ~= 3) or (math["max"](9, 3, 7) ~= 9)) then
    return false
  end
  local nan = (0 / 0)
  if ((not ((nan ~= nan))) or (not ((math["huge"] > 1e+308)))) then
    return false
  end
  if (((((7 % 3)) ~= 1) or (((2 ^ 10)) ~= 1024)) or (math["floor"]((7 / 2)) ~= 3)) then
    return false
  end
  if ((((-(3)) ~= (-3)) or (((not nil)) ~= true)) or (((not 0)) ~= false)) then
    return false
  end
  if ((_type(bit32) == "table") and (_type(bit32["bxor"]) == "function")) then
    if (bit32["bxor"](1431655765, 252645135) ~= 1515870810) then
      return false
    end
    if ((bit32["band"](255, 15) ~= 15) or (bit32["bor"](1, 2) ~= 3)) then
      return false
    end
  end
  return true
end)) then
    return false
  end
  if (not check(function()
  local co = coroutine["create"](function(a, b)
  local c = coroutine["yield"]((a + b))
  return (c * 2)
end)
  local ok, v = coroutine["resume"](co, 2, 3)
  if ((not ok) or (v ~= 5)) then
    return false
  end
  local ok2, v2 = coroutine["resume"](co, 4)
  if ((not ok2) or (v2 ~= 8)) then
    return false
  end
  if (coroutine["status"](co) ~= "dead") then
    return false
  end
  local w = coroutine["wrap"](function()
  coroutine["yield"](1)
  return 2
end)
  if ((w() ~= 1) or (w() ~= 2)) then
    return false
  end
  return true
end)) then
    return false
  end
  if (not check(function()
  local g = game
  if ((_type(g) ~= "userdata") and (_typeof(g) ~= "Instance")) then
    return false
  end
  if (g["ClassName"] ~= "DataModel") then
    return false
  end
  if ((_typeof(workspace) ~= "Instance") or (workspace["Parent"] ~= g)) then
    return false
  end
  local rs = g:GetService("RunService")
  if ((_typeof(rs) ~= "Instance") or (rs["ClassName"] ~= "RunService")) then
    return false
  end
  if (g:GetService("Players") ~= g:GetService("Players")) then
    return false
  end
  if ((Enum["KeyCode"]["W"]["Name"] ~= "W") or (_type(Enum["KeyCode"]["W"]["Value"]) ~= "number")) then
    return false
  end
  if (_typeof(Vector3["new"]()) ~= "Vector3") then
    return false
  end
  return true
end)) then
    return false
  end
  if (not check(function()
  local pl = game:GetService("Players")
  if (_typeof(pl) ~= "Instance") then
    return false
  end
  local lp = pl["LocalPlayer"]
  if ((_typeof(lp) ~= "Instance") or (lp["ClassName"] ~= "Player")) then
    return false
  end
  return true
end)) then
    return false
  end
  if (not check(function()
  local p = Instance["new"]("Part")
  p["Name"] = "fuck your env logger"
  local nameOk = (p["Name"] == "fuck your env logger")
  if (((not nameOk) or (not p:IsA("BasePart"))) or (not p:IsA("PVInstance"))) then
    p:Destroy()
    return false
  end
  p:Destroy()
  return true
end)) then
    return false
  end
  if (not check(function()
  return ((workspace["ClassName"] == "Workspace") and (game["ClassName"] == "DataModel"))
end)) then
    return false
  end
  if (not check(function()
  local p = Instance["new"]("Part")
  p["Name"] = "wow still logging this shit?"
  local sig = p:GetPropertyChangedSignal("Position")
  local ok = ((p["Name"] == "wow still logging this shit?") and (_typeof(sig) == "RBXScriptSignal"))
  p:Destroy()
  return ok
end)) then
    return false
  end
  if (not check(function()
  local f = Instance["new"]("Folder")
  f:SetAttribute("x", 123)
  local v = f:GetAttribute("x")
  f:Destroy()
  return (v == 123)
end)) then
    return false
  end
  if (not check(function()
  local t = setmetatable({}, {["__tostring"] = function()
  return "ok"
end})
  return (tostring(t) == "ok")
end)) then
    return false
  end
  if (not check(function()
  return (Enum["EasingStyle"]["Bounce"]["Name"] == "Bounce")
end)) then
    return false
  end
  if (not check(function()
  local ld = (loadstring or load)
  return ((_type(ld) == "function") and (_type(pcall) == "function"))
end)) then
    return false
  end
  return true
end
local function DEXUTILITYBB81()
  ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
  local _type, _typeof, _pcall = type, typeof, pcall
  local function _check(_fn)
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    local _ok, _result = _pcall(_fn)
    return (_ok and (_result == true))
  end
  local _mark = "wkhX2NmalSm1LL6017pSrXo8jrFD7GRbroo0BYK2olgFOYwp0OGfZdid3OoRImc0"
  if ((#_mark) ~= 64) then
    return false
  end
  local _markHash = 0
  for _i = 1, (#_mark) do
    _markHash = (((((_markHash * 131) + string["byte"](_mark, _i)) + _i)) % 2147483647)
  end
  if (_markHash ~= 635298918) then
    return false
  end
  local _seedSet = {{32, 251, 74, 75, 168, 116, 173, 135, 221, 41, 202, 106, 18, 183, 95, 91}, {63, 23, 179, 38, 180, 203, 250, 116, 58, 199, 98, 230, 59, 235, 32, 150, 67, 186, 232, 46, 100}, {39, 60, 237, 184, 63, 213, 158, 194, 255, 228, 19, 254, 78, 136, 65, 191}}
  local _seedHash, _seedCount = 0, 0
  for _si, _seed in ipairs(_seedSet) do
    if (((_type(_seed) ~= "table") or ((#_seed) < 12)) or ((#_seed) > 24)) then
      return false
    end
    for _i = 1, (#_seed) do
      local _byte = _seed[_i]
      if ((((_type(_byte) ~= "number") or ((_byte % 1) ~= 0)) or (_byte < 1)) or (_byte > 255)) then
        return false
      end
      _seedCount = (_seedCount + 1)
      _seedHash = (((((_seedHash * 257) + _byte) + _seedCount)) % 2147483647)
    end
    if ((_si == 1) or (_si == 2)) then
      _seedCount = (_seedCount + 1)
      local _sep = ((((_si == 1) and 257) or 263))
      _seedHash = (((((_seedHash * 257) + _sep) + _seedCount)) % 2147483647)
    end
  end
  if (_seedHash ~= 414635088) then
    return false
  end
  local function _fold(_seed, _mul, _add, _mod)
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    local _value = 0
    for _i = 1, (#_seed) do
      _value = (((((_value * _mul) + _seed[_i]) + _add)) % _mod)
    end
    return _value
  end
  local _mult = {3, 5, 7, 9, 11, 13, 17, 19, 21, 23, 29, 31, 37, 41, 43, 47, 53, 59}
  local _a, _b, _c = _seedSet[1], _seedSet[2], _seedSet[3]
  local _v1 = _fold(_a, 23, 14, 239)
  if (_v1 == 0) then
    _v1 = 1
  end
  local _v2 = _mult[(((_fold(_a, 37, 3, 18) % 18)) + 1)]
  local _v3 = _fold(_a, 23, 3, 250)
  if (_v3 == 0) then
    _v3 = 1
  end
  local _v4 = _fold(_b, 37, 17, 241)
  if (_v4 == 0) then
    _v4 = 1
  end
  local _v5 = _mult[(((_fold(_b, 13, 3, 18) % 18)) + 1)]
  local _v6 = _fold(_b, 37, 11, 250)
  if (_v6 == 0) then
    _v6 = 1
  end
  local _v7 = _fold(_c, 31, 7, 241)
  if (_v7 == 0) then
    _v7 = 1
  end
  local _v8 = _mult[(((_fold(_c, 17, 9, 18) % 18)) + 1)]
  local _v9 = _fold(_c, 17, 13, 250)
  if (_v9 == 0) then
    _v9 = 1
  end
  local _odd = (((((((((_v1 + _v7) + _v2) + _v8)) % 8)) * 2)) + 1)
  local _offset = ((((_v4 + _v6) + _v9)) % 16)
  local _inverse = 0
  for _candidate = 1, 15 do
    if ((((_odd * _candidate)) % 16) == 1) then
      _inverse = _candidate
      break
    end
  end
  local _schedule = {_v1, _v2, _v3, _v4, _v5, _v6, _v7, _v8, _v9, _odd, _offset, _inverse}
  local _scheduleHash = 0
  for _i = 1, (#_schedule) do
    local _value = _schedule[_i]
    if ((((_type(_value) ~= "number") or ((_value % 1) ~= 0)) or (_value < 0)) or (_value > 255)) then
      return false
    end
    _scheduleHash = (((((_scheduleHash * 193) + _value) + _i)) % 2147483647)
  end
  if (_scheduleHash ~= 1297582378) then
    return false
  end
  if (((((((_odd % 2) ~= 1) or (_offset < 0)) or (_offset > 15)) or (_inverse < 1)) or (_inverse > 15)) or ((((_odd * _inverse)) % 16) ~= 1)) then
    return false
  end
  local function _xor(_x, _y)
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    _x, _y = (_x % 256), (_y % 256)
    local _result, _power = 0, 1
    for _i = 1, 8 do
      local _xb, _yb = (_x % 2), (_y % 2)
      if (_xb ~= _yb) then
        _result = (_result + _power)
      end
      _x = math["floor"]((((_x - _xb)) / 2))
      _y = math["floor"]((((_y - _yb)) / 2))
      _power = (_power * 2)
    end
    return _result
  end
  if ((_xor(165, 60) ~= 153) or (_xor(153, 60) ~= 165)) then
    return false
  end
  if (not _check(function()
  if ((_type(_VERSION) ~= "string") or (_type(task) ~= "table")) then
    return false
  end
  return ((((_type(task["spawn"]) == "function") and (_type(task["defer"]) == "function")) and (_type(task["delay"]) == "function")) and (_type(task["wait"]) == "function"))
end)) then
    return false
  end
  if (not _check(function()
  local _cf = CFrame["new"](5, 2, 1)
  local _point = Vector3["new"](1, 0, 0)
  local _roundTrip = _cf:PointToObjectSpace(_cf:PointToWorldSpace(_point))
  return ((_typeof(_roundTrip) == "Vector3") and (((_roundTrip - _point))["Magnitude"] < 1e-05))
end)) then
    return false
  end
  if (not _check(function()
  return ((Enum["Font"]["SourceSans"]["Name"] == "SourceSans") and (Enum["EasingStyle"]["Bounce"]["Name"] == "Bounce"))
end)) then
    return false
  end
  if (not _check(function()
  local _part = Instance["new"]("Part")
  local _ok = (_part:IsA("BasePart") and _part:IsA("PVInstance"))
  _part:Destroy()
  return _ok
end)) then
    return false
  end
  if (not _check(function()
  local _tweenService = game:GetService("TweenService")
  local _part = Instance["new"]("Part")
  local _tween = _tweenService:Create(_part, TweenInfo["new"](0.1), {["Transparency"] = 1})
  local _ok = ((_typeof(_tween) == "Instance") and _tween:IsA("Tween"))
  _part:Destroy()
  return _ok
end)) then
    return false
  end
  if (not _check(function()
  return ((_typeof(game:GetService("SoundService")["AmbientReverb"]) == "EnumItem") and (_type(game:GetService("Lighting"):GetMinutesAfterMidnight()) == "number"))
end)) then
    return false
  end
  if (not _check(function()
  local _event = Instance["new"]("BindableEvent")
  local _signalOk = (_typeof(_event["Event"]) == "RBXScriptSignal")
  local _connection = _event["Event"]:Connect(function()

end)
  local _connected = ((_typeof(_connection) == "RBXScriptConnection") and (_connection["Connected"] == true))
  _connection:Disconnect()
  local _disconnected = (_connection["Connected"] == false)
  _event:Destroy()
  return ((_signalOk and _connected) and _disconnected)
end)) then
    return false
  end
  if (not _check(function()
  local _input = game:GetService("UserInputService")
  return ((((_typeof(_input) == "Instance") and (_type(_input["TouchEnabled"]) == "boolean")) and (_type(_input["KeyboardEnabled"]) == "boolean")) and (_typeof(_input:GetLastInputType()) == "EnumItem"))
end)) then
    return false
  end
  if (not _check(function()
  local _gui = game:GetService("GuiService")
  local _topLeft, _bottomRight = _gui:GetGuiInset()
  return ((_typeof(_topLeft) == "Vector2") and (_typeof(_bottomRight) == "Vector2"))
end)) then
    return false
  end
  if (not _check(function()
  local _http = game:GetService("HttpService")
  local _first = _http:GenerateGUID(false)
  local _second = _http:GenerateGUID(false)
  return (((_type(_first) == "string") and ((#_first) == 36)) and (_first ~= _second))
end)) then
    return false
  end
  if (not _check(function()
  local _raycast = RaycastParams["new"]()
  _raycast["CollisionGroup"] = "Default"
  return ((_raycast["IgnoreWater"] == false) and (_raycast["CollisionGroup"] == "Default"))
end)) then
    return false
  end
  local _camera = workspace["CurrentCamera"]
  if (_camera ~= nil) then
    if (not _check(function()
  local _ray = _camera:ScreenPointToRay(100, 100)
  return ((_typeof(_ray["Origin"]) == "Vector3") and (_typeof(_ray["Direction"]) == "Vector3"))
end)) then
      return false
    end
  end
  if (not _check(function()
  local _sample = function(a, b)
  return a, b
end
  return ((_type(debug) == "table") and (_type(debug["info"]) == "function"))
end)) then
    return false
  end
  if (not _check(function()
  local _sample = function(a, b)
  return a, b
end
  local _source, _line, _name = debug["info"](_sample, "sln")
  return (((_type(_source) == "string") and (_type(_line) == "number")) and (_type(_name) == "string"))
end)) then
    return false
  end
  if (not _check(function()
  local _sample = function(a, b)
  return a, b
end
  local _count, _vararg = debug["info"](_sample, "a")
  return ((_type(_count) == "number") and (_type(_vararg) == "boolean"))
end)) then
    return false
  end
  if (not _check(function()
  local _source = debug["info"](1, "s")
  return (_type(_source) == "string")
end)) then
    return false
  end
  if (not _check(function()
  return (((_type(islclosure) == "function") and (islclosure(function()

end) == true)) and (islclosure(print) == false))
end)) then
    return false
  end
  if (not _check(function()
  return (((_type(iscclosure) == "function") and (iscclosure(print) == true)) and (iscclosure(function()

end) == false))
end)) then
    return false
  end
  if (not _check(function()
  return (_type(newcclosure) == "function")
end)) then
    return false
  end
  if (not _check(function()
  local _wrapped = newcclosure(function(_a, _b)
  return (_a + _b)
end)
  return ((_type(_wrapped) == "function") and (_wrapped(19, 23) == 42))
end)) then
    return false
  end
  if (not _check(function()
  local _wrapped = newcclosure(function()
  return true
end)
  return ((iscclosure(_wrapped) == true) and (islclosure(_wrapped) == false))
end)) then
    return false
  end
  if (not _check(function()
  local _sample = function()

end
  local _result = isexecutorclosure(_sample)
  return ((_type(isexecutorclosure) == "function") and (_type(_result) == "boolean"))
end)) then
    return false
  end
  if (not _check(function()
  return ((_type(checkcaller) == "function") and (_type(checkcaller()) == "boolean"))
end)) then
    return false
  end
  if (not _check(function()
  return ((_type(getgenv) == "function") and (_type(getgenv()) == "table"))
end)) then
    return false
  end
  if (not _check(function()
  return ((_type(getrenv) == "function") and (_type(getrenv()) == "table"))
end)) then
    return false
  end
  if (not _check(function()
  return ((_type(getfenv) == "function") and (_type(getfenv(0)) == "table"))
end)) then
    return false
  end
  if (not _check(function()
  if (_type(identifyexecutor) ~= "function") then
    return false
  end
  local _name, _version = identifyexecutor()
  return (_type(_name) == "string")
end)) then
    return false
  end
  if (not _check(function()
  return (_type(hookfunction) == "function")
end)) then
    return false
  end
  if (not _check(function()
  return (_type(getgc) == "function")
end)) then
    return false
  end
  if (not _check(function()
  return (_type(getconnections) == "function")
end)) then
    return false
  end
  if (not _check(function()
  return (_type(getnamecallmethod) == "function")
end)) then
    return false
  end
  if (not _check(function()
  return (_type(printidentity) == "function")
end)) then
    return false
  end
  if (not _check(function()
  if ((_type(setidentity) ~= "function") or (_type(printidentity) ~= "function")) then
    return false
  end
  local _oldIdentity
  local _identityGetter = (getthreadidentity or getidentity)
  if (_type(_identityGetter) == "function") then
    local _got, _value = _pcall(_identityGetter)
    if (_got and (_type(_value) == "number")) then
      _oldIdentity = _value
    end
  end
  local _setOk, _setError = _pcall(setidentity, 5)
  if (not _setOk) then
    return false
  end
  local _printOk, _reported = _pcall(printidentity)
  local _verified = true
  if (_printOk and (_type(_reported) == "number")) then
    _verified = ((_reported == 5))
  elseif (_printOk and (_type(_identityGetter) == "function")) then
    local _readOk, _actual = _pcall(_identityGetter)
    if (_readOk and (_type(_actual) == "number")) then
      _verified = ((_actual == 5))
    end
  end
  if (_oldIdentity ~= nil) then
    _pcall(setidentity, _oldIdentity)
  end
  return (_printOk and _verified)
end)) then
    return false
  end
  return true
end
do
  local ok, res = pcall(function()
  return (__DEXUTILITYUR67() and __DEXUTILITYBB81())
end)
  if ((not ok) or (res ~= true)) then
    warn("[DEXUTILITYNN31] Environment Check Failed")
    return 
  end
  warn("[DEXUTILITYNN31] Environment Tested")
end
return (function()
  local A9b8Jy = function(u, v)
  local r, p = 0, 1
  for _ = 1, 24 do
    local ub, vb = (u % 2), (v % 2)
    if (ub ~= vb) then
      r = (r + p)
    end
    u = (((u - ub)) / 2)
    v = (((v - vb)) / 2)
    p = (p * 2)
  end
  return r
end
  local cRy2ZZ = function(x, y, z)
  local h = ((((((x * 1103515) + (y * 12345)) + (z * 7919)) + 17)) % 16777216)
  h = ((((h * 2654435) + 97)) % 16777216)
  h = (((h + math["floor"]((h / 8192)))) % 16777216)
  h = ((((h * 40503) + 12345)) % 16777216)
  return h
end
  local r5B8j = {152, 155, 165, 136, 152, 13, 90, 195, 187, 235, 52, 55, 231, 179, 237, 185}
  local oqyO = function(s)
  local v = 0
  for i = (#s), 1, (-1) do
    local h = ((((13621543 * i) + 16118597)) % 16777216)
    h = ((((h * 2654435) + 97)) % 16777216)
    h = (((h + math["floor"]((h / 8192)))) % 16777216)
    local k = (((r5B8j[((h % 16) + 1)] + (math["floor"]((h / 65536)) % 256))) % 256)
    v = ((v * 256) + (((string["byte"](s, i) - k)) % 256))
  end
  return v
end
  local OgJU = function(k1, k2, k3, k4)
  local e1 = k1
  local a1, b1 = (k1 % 16777216), (math["floor"]((k1 / 16777216)) % 16777216)
  local a2 = (k2 % 16777216)
  local a3, b3 = (k3 % 16777216), (math["floor"]((k3 / 16777216)) % 16777216)
  local a4 = (k4 % 16777216)
  local dR3T, v2Zo21, cx7 = 0, a3, b3
  local pF5ynG = {}
  local utEOt = 256
  local uxX4Ta, zIb = a1, b1
  local hQs, SWrUF1, RuN9 = 0, 99067, 4782629
  local ADjcR = {}
  return {function(v, fid)
  return A9b8Jy(v, cRy2ZZ(a3, b3, (fid + 1)))
end, function(id)
  local s = cRy2ZZ(a1, (id + 1), b1)
  return ((2 * ((s % 128))) + 1), (math["floor"]((s / 256)) % 256)
end, function(i)
  while (dR3T <= i) do
    v2Zo21, cx7 = cx7, (((((v2Zo21 * 1103515) + (cx7 * 12345)) + 7919)) % 16777216)
    pF5ynG[dR3T] = (cx7 % 256)
    dR3T = (dR3T + 1)
  end
  return pF5ynG[i]
end, function(i, ch, x, ln)
  local sk = cRy2ZZ((((a3 + 1)) % 16777216), i, (((ch + b3)) % 16777216))
  return cRy2ZZ((sk + 1), (x + 1), ln)
end, function(j)
  return (((((j * 7) + (a3 * 31)) + (b3 * 17))) % 1000003)
end, function(n, sm)
  return ((((((a3 * 29) + (b3 * 43)) + (n * 131)) + sm)) % 65536)
end, function(x, t, n, pm, pi)
  return A9b8Jy(t[((((x + e1)) % n) + 1)], ((((x * pm) + pi)) % 256))
end, function(x, t, n, pm, pi)
  return (((t[((((x + e1)) % n) + 1)] + ((((x * pm) + pi)) % 256))) % 256)
end, function(c, s)
  return (((((a2 * 8191) + (c * 65537)) + (s * 257))) % 16777216)
end, function(s)
  return ((((s * 97) + (a2 * 37))) % 256)
end, function(s)
  return ((((s * 131) + (a2 * 53))) % 256)
end, function(i, pm, pi)
  return (((((i * pm) + pi) + (a2 * 37))) % 256)
end, function(i, s)
  return (((a4 + (i * s))) % 256)
end, function(i)
  while (hQs <= i) do
    SWrUF1, RuN9 = RuN9, (((((SWrUF1 * 1103515) + (RuN9 * 12345)) + 7919)) % 16777216)
    ADjcR[hQs] = (RuN9 % 256)
    hQs = (hQs + 1)
  end
  return ADjcR[i]
end, function(i)
  utEOt = (utEOt - 1)
  uxX4Ta, zIb = zIb, (((((uxX4Ta * 1103515) + (zIb * 12345)) + 7919)) % 16777216)
  return (zIb % ((utEOt + 1)))
end}
end
  local UfGmvE = function(T)
  if (type(T) ~= "table") then
    return nil
  end
  local tok, s1, s2, s3, s4 = T[1], T[2], T[3], T[4], T[5]
  if (((((type(tok) ~= "number") or (type(s1) ~= "number")) or (type(s2) ~= "number")) or (type(s3) ~= "number")) or (type(s4) ~= "number")) then
    return nil
  end
  local tl = (tok % 16777216)
  local th = (math["floor"]((tok / 16777216)) % 16777216)
  return OgJU((A9b8Jy(s1, tl) + (A9b8Jy(oqyO("\007\132\001\030E\139"), th) * 16777216)), (A9b8Jy(s2, tl) + (A9b8Jy(oqyO("s5\219\030E\139"), th) * 16777216)), (A9b8Jy(s3, tl) + (A9b8Jy(oqyO("<\138\205\030E\139"), th) * 16777216)), (A9b8Jy(s4, tl) + (A9b8Jy(oqyO("\169C\001\030E\139"), th) * 16777216)))
end
  local xhu
  do
    local function _nFr(a, b)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      local r, p = 0, 1
      for _ = 1, 24 do
        local ab, bb = (a % 2), (b % 2)
        if (ab ~= bb) then
          r = (r + p)
        end
        a = (((a - ab)) / 2)
        b = (((b - bb)) / 2)
        p = (p * 2)
      end
      return r
    end
    xhu = _nFr
  end
  local DTC = (unpack or table["unpack"])
  local laZ = (((getfenv and getfenv())) or _G)
  local EXm
  local FZa
  local rmv
  local lDG
  local sq4
  local JRG
  do
    local function _bx(a, b)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      local r, p = 0, 1
      for _ = 1, 32 do
        local ab, bb = (a % 2), (b % 2)
        if (ab ~= bb) then
          r = (r + p)
        end
        a = (((a - ab)) / 2)
        b = (((b - bb)) / 2)
        p = (p * 2)
      end
      return r
    end
    local function _ba(a, b)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      local r, p = 0, 1
      for _ = 1, 32 do
        local ab, bb = (a % 2), (b % 2)
        if ((ab == 1) and (bb == 1)) then
          r = (r + p)
        end
        a = (((a - ab)) / 2)
        b = (((b - bb)) / 2)
        p = (p * 2)
      end
      return r
    end
    local function _bo(a, b)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      local r, p = 0, 1
      for _ = 1, 32 do
        local ab, bb = (a % 2), (b % 2)
        if ((ab == 1) or (bb == 1)) then
          r = (r + p)
        end
        a = (((a - ab)) / 2)
        b = (((b - bb)) / 2)
        p = (p * 2)
      end
      return r
    end
    EXm = _ba
    FZa = _bo
    JRG = _bx
    rmv = function(a)
  return (4294967295 - ((a % 4294967296)))
end
    lDG = function(a, c)
  return (((a * ((2 ^ c)))) % 4294967296)
end
    sq4 = function(a, c)
  return math["floor"]((a / ((2 ^ c))))
end
  end
  local RTA = setmetatable({}, {["__call"] = function()

end, ["__tostring"] = function()
  return ""
end})
  RTA = nil
  local function g1s(K7Z, RFw, aHH, qWs, dZT, aYu, arn, HlN, Sp8, i8d, pLn, Lhl, bU2, IVH, K9T, o6H, lHn, lMb, T9V, CzR, Vmq, Wam, VvZ, Pty, uSM, dxN, uZV, XLx)
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    local u4A = function(s, alpha, _WWPTenhD, _fjhUXXqre)
  local _qooncm = {}
  local _SjTKDN = 0
  for _, cp in utf8["codes"](alpha) do
    _SjTKDN = (_SjTKDN + 1)
    _qooncm[cp] = (_SjTKDN - 1)
  end
  local _PtFuP = {}
  local _JWrkaLBpr = 0
  for _, cp in utf8["codes"](s) do
    _JWrkaLBpr = (_JWrkaLBpr + 1)
    _PtFuP[_JWrkaLBpr] = cp
  end
  local _gJNLVnjeA = buffer["create"](_JWrkaLBpr)
  local _zuBBtdDEZ = 0
  local _nbAlP = 1
  while (_nbAlP <= _JWrkaLBpr) do
    local _mENPNxMaS = ((_JWrkaLBpr - _nbAlP) + 1)
    if (_mENPNxMaS > 5) then
      _mENPNxMaS = 5
    end
    if (_mENPNxMaS < 2) then
      break
    end
    local _sSbNTUaSX = 0
    for _xlZSP = 0, (_mENPNxMaS - 1) do
      _sSbNTUaSX = ((_sSbNTUaSX * 85) + _qooncm[_PtFuP[(_nbAlP + _xlZSP)]])
    end
    for _xlZSP = _mENPNxMaS, 4 do
      _sSbNTUaSX = ((_sSbNTUaSX * 85) + 84)
    end
    local _srYYIxWkn = (_mENPNxMaS - 1)
    if (_srYYIxWkn >= 1) then
      _zuBBtdDEZ = (_zuBBtdDEZ + 1)
      local _uwIUdjT = (math["floor"]((_sSbNTUaSX / (bit32["bxor"](16796852, 19636)))) % 256)
      buffer["writeu8"](_gJNLVnjeA, (_zuBBtdDEZ - 1), bit32["bxor"](_uwIUdjT, (((_WWPTenhD + (((_zuBBtdDEZ - 1)) * _fjhUXXqre))) % 256)))
    end
    if (_srYYIxWkn >= 2) then
      _zuBBtdDEZ = (_zuBBtdDEZ + 1)
      local _uwIUdjT = (math["floor"]((_sSbNTUaSX / 65536)) % 256)
      buffer["writeu8"](_gJNLVnjeA, (_zuBBtdDEZ - 1), bit32["bxor"](_uwIUdjT, (((_WWPTenhD + (((_zuBBtdDEZ - 1)) * _fjhUXXqre))) % 256)))
    end
    if (_srYYIxWkn >= 3) then
      _zuBBtdDEZ = (_zuBBtdDEZ + 1)
      local _uwIUdjT = (math["floor"]((_sSbNTUaSX / 256)) % 256)
      buffer["writeu8"](_gJNLVnjeA, (_zuBBtdDEZ - 1), bit32["bxor"](_uwIUdjT, (((_WWPTenhD + (((_zuBBtdDEZ - 1)) * _fjhUXXqre))) % 256)))
    end
    if (_srYYIxWkn >= 4) then
      _zuBBtdDEZ = (_zuBBtdDEZ + 1)
      local _uwIUdjT = (_sSbNTUaSX % 256)
      buffer["writeu8"](_gJNLVnjeA, (_zuBBtdDEZ - 1), bit32["bxor"](_uwIUdjT, (((_WWPTenhD + (((_zuBBtdDEZ - 1)) * _fjhUXXqre))) % 256)))
    end
    _nbAlP = (_nbAlP + 5)
  end
  return buffer["readstring"](_gJNLVnjeA, 0, _zuBBtdDEZ)
end
    local pRV = function(_ogtTlf, _LiJxVoWB)
  local _SmIwTT = {["_ogtTlf"] = _ogtTlf, ["_LiJxVoWB"] = _LiJxVoWB, ["_fvnnfGH"] = 0, ["_bdAwRXf"] = 0, ["_iakbI"] = 4294967295}
  return _SmIwTT
end
    local hAV = function(_iCHgwGhI)
  local _uwIUdjT
  if (_iCHgwGhI["_fvnnfGH"] < _iCHgwGhI["_LiJxVoWB"]) then
    _uwIUdjT = buffer["readu8"](_iCHgwGhI["_ogtTlf"], _iCHgwGhI["_fvnnfGH"])
  else
    _uwIUdjT = 0
  end
  _iCHgwGhI["_fvnnfGH"] = (_iCHgwGhI["_fvnnfGH"] + 1)
  return _uwIUdjT
end
    local PEB = function(_iCHgwGhI)
  if (_iCHgwGhI["_iakbI"] < (bit32["bxor"](16829474, 52258))) then
    _iCHgwGhI["_iakbI"] = bit32["lshift"](_iCHgwGhI["_iakbI"], 8)
    _iCHgwGhI["_bdAwRXf"] = bit32["bor"](bit32["lshift"](_iCHgwGhI["_bdAwRXf"], 8), hAV(_iCHgwGhI))
  end
end
    local swS = function(_iCHgwGhI, probs, _SjTKDN)
  local _fvnnfGH = probs[_SjTKDN]
  local _kRtDZu = (bit32["rshift"](_iCHgwGhI["_iakbI"], 11) * _fvnnfGH)
  local _kuOuk
  if (_iCHgwGhI["_bdAwRXf"] < _kRtDZu) then
    _iCHgwGhI["_iakbI"] = _kRtDZu
    probs[_SjTKDN] = (_fvnnfGH + bit32["rshift"]((2048 - _fvnnfGH), 5))
    _kuOuk = 0
  else
    _iCHgwGhI["_iakbI"] = (_iCHgwGhI["_iakbI"] - _kRtDZu)
    _iCHgwGhI["_bdAwRXf"] = (_iCHgwGhI["_bdAwRXf"] - _kRtDZu)
    probs[_SjTKDN] = (_fvnnfGH - bit32["rshift"](_fvnnfGH, 5))
    _kuOuk = 1
  end
  PEB(_iCHgwGhI)
  return _kuOuk
end
    local yVR = function(_iCHgwGhI, nbits)
  local _jdtTqaIF = 0
  for _ = 1, nbits do
    _iCHgwGhI["_iakbI"] = bit32["rshift"](_iCHgwGhI["_iakbI"], 1)
    local _vFbZSPDr
    if (_iCHgwGhI["_bdAwRXf"] >= _iCHgwGhI["_iakbI"]) then
      _iCHgwGhI["_bdAwRXf"] = (_iCHgwGhI["_bdAwRXf"] - _iCHgwGhI["_iakbI"])
      _vFbZSPDr = 1
    else
      _vFbZSPDr = 0
    end
    _jdtTqaIF = ((_jdtTqaIF * 2) + _vFbZSPDr)
    PEB(_iCHgwGhI)
  end
  return _jdtTqaIF
end
    local wp0 = function(_iCHgwGhI, probs, _zjgKRC, nbits)
  local _GtfBwLmeC = 1
  for _ = 1, nbits do
    _GtfBwLmeC = ((_GtfBwLmeC * 2) + swS(_iCHgwGhI, probs, (_zjgKRC + _GtfBwLmeC)))
  end
  return (_GtfBwLmeC - bit32["lshift"](1, nbits))
end
    local Aya = function(_iCHgwGhI, probs, _zjgKRC, nbits)
  local _GtfBwLmeC = 1
  local _jdtTqaIF = 0
  for _SjTKDN = 0, (nbits - 1) do
    local _uwIUdjT = swS(_iCHgwGhI, probs, (_zjgKRC + _GtfBwLmeC))
    _GtfBwLmeC = ((_GtfBwLmeC * 2) + _uwIUdjT)
    _jdtTqaIF = (_jdtTqaIF + bit32["lshift"](_uwIUdjT, _SjTKDN))
  end
  return _jdtTqaIF
end
    local EEq = function(_THtvMlweD, _RIklani, _RkXyB, _YGhpgFFN, _uCFsvgF)
  local Q1x = (bit32["bxor"](11474, 10450))
  local gdc = (bit32["bxor"](22421, 21653))
  local _OKOzjlm = buffer["fromstring"](_THtvMlweD)
  local _kDFdst = (#_THtvMlweD)
  local _iCHgwGhI = pRV(_OKOzjlm, _kDFdst)
  hAV(_iCHgwGhI)
  for _ = 1, 4 do
    _iCHgwGhI["_bdAwRXf"] = bit32["bor"](bit32["lshift"](_iCHgwGhI["_bdAwRXf"], 8), hAV(_iCHgwGhI))
  end
  local _PxCipe = bit32["lshift"](1, _uCFsvgF)
  local _PMccPiIXF = (_PxCipe - 1)
  local _ykTsIfVy = (bit32["lshift"](1, _YGhpgFFN) - 1)
  local _GEHFAhwQ, _RmKZAYC = {}, {}
  for s = 0, 11 do
    _GEHFAhwQ[s] = {}
    _RmKZAYC[s] = {}
    for _fvnnfGH = 0, (_PxCipe - 1) do
      _GEHFAhwQ[s][_fvnnfGH] = Q1x
      _RmKZAYC[s][_fvnnfGH] = Q1x
    end
  end
  local _nwBPqI, _uvYfYhjd, _HtfBY, _iOTMQiUv = {}, {}, {}, {}
  for s = 0, 11 do
    _nwBPqI[s] = Q1x
    _uvYfYhjd[s] = Q1x
    _HtfBY[s] = Q1x
    _iOTMQiUv[s] = Q1x
  end
  local _lUnsdbiF = {}
  for _SjTKDN = 0, 3 do
    _lUnsdbiF[_SjTKDN] = {}
    for _xlZSP = 0, 64 do
      _lUnsdbiF[_SjTKDN][_xlZSP] = Q1x
    end
  end
  local _LZRmc = {}
  for _SjTKDN = 0, 114 do
    _LZRmc[_SjTKDN] = Q1x
  end
  local _JqaftFDT = {}
  for _SjTKDN = 0, 16 do
    _JqaftFDT[_SjTKDN] = Q1x
  end
  local function newLenDec()
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    local _HgEyklLUg = {["choice"] = {Q1x, Q1x}, ["low"] = {}, ["mid"] = {}, ["high"] = {}}
    for _fvnnfGH = 0, (_PxCipe - 1) do
      _HgEyklLUg["low"][_fvnnfGH] = {}
      _HgEyklLUg["mid"][_fvnnfGH] = {}
      for _SjTKDN = 0, 8 do
        _HgEyklLUg["low"][_fvnnfGH][_SjTKDN] = Q1x
        _HgEyklLUg["mid"][_fvnnfGH][_SjTKDN] = Q1x
      end
    end
    for _SjTKDN = 0, 256 do
      _HgEyklLUg["high"][_SjTKDN] = Q1x
    end
    return _HgEyklLUg
  end
  local function decodeLen(_HgEyklLUg, _esRdaPEfI)
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    if (swS(_iCHgwGhI, _HgEyklLUg["choice"], 1) == 0) then
      return wp0(_iCHgwGhI, _HgEyklLUg["low"][_esRdaPEfI], 0, 3)
    end
    if (swS(_iCHgwGhI, _HgEyklLUg["choice"], 2) == 0) then
      return (8 + wp0(_iCHgwGhI, _HgEyklLUg["mid"][_esRdaPEfI], 0, 3))
    end
    return (16 + wp0(_iCHgwGhI, _HgEyklLUg["high"], 0, 8))
  end
  local _NAOpbjgLz = newLenDec()
  local _IamTHzKXD = newLenDec()
  local _WqpgeHY = {}
  local _BAMTa = bit32["lshift"](gdc, (_RkXyB + _YGhpgFFN))
  for _SjTKDN = 0, _BAMTa do
    _WqpgeHY[_SjTKDN] = Q1x
  end
  local _MfJsIMa = 0
  local _eCYPpp, _TIxUhDKy, _gZtGC, _VrbHrx = 0, 0, 0, 0
  local _gJNLVnjeA = buffer["create"]((((_RIklani > 0) and _RIklani) or 1))
  local _SGTFcKjhW = 0
  while (_SGTFcKjhW < _RIklani) do
    local _esRdaPEfI = (_SGTFcKjhW % _PxCipe)
    if (swS(_iCHgwGhI, _GEHFAhwQ[_MfJsIMa], _esRdaPEfI) == 0) then
      local _LtajbQZO = 0
      if (_SGTFcKjhW > 0) then
        _LtajbQZO = buffer["readu8"](_gJNLVnjeA, (_SGTFcKjhW - 1))
      end
      local _QiKrb = (bit32["lshift"](bit32["band"](_SGTFcKjhW, _ykTsIfVy), _RkXyB) + bit32["rshift"](_LtajbQZO, (8 - _RkXyB)))
      local _zjgKRC = (_QiKrb * gdc)
      local _GtfBwLmeC = 1
      if (_MfJsIMa < 7) then
        while (_GtfBwLmeC < 256) do
          _GtfBwLmeC = ((_GtfBwLmeC * 2) + swS(_iCHgwGhI, _WqpgeHY, (_zjgKRC + _GtfBwLmeC)))
        end
      else
        local _GWnkHdcCB = buffer["readu8"](_gJNLVnjeA, ((_SGTFcKjhW - _eCYPpp) - 1))
        while (_GtfBwLmeC < 256) do
          _GWnkHdcCB = bit32["band"]((_GWnkHdcCB * 2), 511)
          local _DExxl = bit32["band"](bit32["rshift"](_GWnkHdcCB, 8), 1)
          local _uwIUdjT = swS(_iCHgwGhI, _WqpgeHY, ((_zjgKRC + bit32["lshift"]((1 + _DExxl), 8)) + _GtfBwLmeC))
          _GtfBwLmeC = ((_GtfBwLmeC * 2) + _uwIUdjT)
          if (_DExxl ~= _uwIUdjT) then
            while (_GtfBwLmeC < 256) do
              _GtfBwLmeC = ((_GtfBwLmeC * 2) + swS(_iCHgwGhI, _WqpgeHY, (_zjgKRC + _GtfBwLmeC)))
            end
            break
          end
        end
      end
      buffer["writeu8"](_gJNLVnjeA, _SGTFcKjhW, (_GtfBwLmeC % 256))
      _SGTFcKjhW = (_SGTFcKjhW + 1)
      if (_MfJsIMa < 4) then
        _MfJsIMa = 0
      elseif (_MfJsIMa < 10) then
        _MfJsIMa = (_MfJsIMa - 3)
      else
        _MfJsIMa = (_MfJsIMa - 6)
      end
    else
      local _gWTob
      if (swS(_iCHgwGhI, _nwBPqI, _MfJsIMa) == 1) then
        if (swS(_iCHgwGhI, _uvYfYhjd, _MfJsIMa) == 0) then
          if (swS(_iCHgwGhI, _RmKZAYC[_MfJsIMa], _esRdaPEfI) == 0) then
            _MfJsIMa = ((((_MfJsIMa < 7)) and 9) or 11)
            buffer["writeu8"](_gJNLVnjeA, _SGTFcKjhW, buffer["readu8"](_gJNLVnjeA, ((_SGTFcKjhW - _eCYPpp) - 1)))
            _SGTFcKjhW = (_SGTFcKjhW + 1)
            _gWTob = (-1)
          end
        else
          local _NiviHj
          if (swS(_iCHgwGhI, _HtfBY, _MfJsIMa) == 0) then
            _NiviHj = _TIxUhDKy
          else
            if (swS(_iCHgwGhI, _iOTMQiUv, _MfJsIMa) == 0) then
              _NiviHj = _gZtGC
            else
              _NiviHj = _VrbHrx
              _VrbHrx = _gZtGC
            end
            _gZtGC = _TIxUhDKy
          end
          _TIxUhDKy = _eCYPpp
          _eCYPpp = _NiviHj
        end
        if (_gWTob ~= (-1)) then
          _gWTob = (decodeLen(_IamTHzKXD, _esRdaPEfI) + 2)
          _MfJsIMa = ((((_MfJsIMa < 7)) and 8) or 11)
        end
      else
        _VrbHrx, _gZtGC, _TIxUhDKy = _gZtGC, _TIxUhDKy, _eCYPpp
        _gWTob = (decodeLen(_NAOpbjgLz, _esRdaPEfI) + 2)
        _MfJsIMa = ((((_MfJsIMa < 7)) and 7) or 10)
        local _MyItduN = (_gWTob - 2)
        if (_MyItduN > 3) then
          _MyItduN = 3
        end
        local _jqeRqq = wp0(_iCHgwGhI, _lUnsdbiF[_MyItduN], 0, 6)
        if (_jqeRqq < 4) then
          _eCYPpp = _jqeRqq
        else
          local _unfOXw = (bit32["rshift"](_jqeRqq, 1) - 1)
          _eCYPpp = bit32["lshift"](bit32["bor"](2, bit32["band"](_jqeRqq, 1)), _unfOXw)
          if (_jqeRqq < 14) then
            _eCYPpp = (_eCYPpp + Aya(_iCHgwGhI, _LZRmc, (_eCYPpp - _jqeRqq), _unfOXw))
          else
            _eCYPpp = (_eCYPpp + bit32["lshift"](yVR(_iCHgwGhI, (_unfOXw - 4)), 4))
            _eCYPpp = (_eCYPpp + Aya(_iCHgwGhI, _JqaftFDT, 0, 4))
          end
        end
      end
      if (_gWTob ~= (-1)) then
        for _ = 1, _gWTob do
          if (_SGTFcKjhW >= _RIklani) then
            break
          end
          buffer["writeu8"](_gJNLVnjeA, _SGTFcKjhW, buffer["readu8"](_gJNLVnjeA, ((_SGTFcKjhW - _eCYPpp) - 1)))
          _SGTFcKjhW = (_SGTFcKjhW + 1)
        end
      end
    end
  end
  return _gJNLVnjeA
end
    local hkA = function(_PGMwk, _CJsSu, maskKey, maskStep, _RIklani, _RkXyB, _YGhpgFFN, _uCFsvgF)
  return EEq(u4A(_PGMwk, _CJsSu, maskKey, maskStep), _RIklani, _RkXyB, _YGhpgFFN, _uCFsvgF)
end
    local bYz_unp
    local bYz_done
    local function bYz_rb(i)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      return (((string["byte"](i8d, (i + 1)) - K7Z[3](i))) % 256)
    end
    local function bYz_pm(pos)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      return (((((pos * 131) + (pLn * 17)) + 73)) % 256)
    end
    local function bYz_dec()
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      if bYz_done then
        return bYz_unp
      end
      bYz_done = true
      local bYz_buf = buffer["create"](K9T)
      local bYz_dl = (IVH - 3)
      local bYz_m = 7
      for bYz_i = 0, (bYz_dl - 1) do
        bYz_m = ((((((bYz_m * 131) + string["byte"](i8d, (bYz_i + 1))) + (bYz_i * 7)) + (K7Z[3](bYz_i) * 31))) % 1000003)
      end
      local bYz_t = ((string["byte"](i8d, (bYz_dl + 1)) + (string["byte"](i8d, (bYz_dl + 2)) * 256)) + (string["byte"](i8d, (bYz_dl + 3)) * 65536))
      if (bYz_t ~= bYz_m) then
        return nil
      end
      local bYz_n = (bYz_rb(12) + (bYz_rb(13) * 256))
      if ((bYz_n < 1) or ((25 + (bYz_n * 14)) > IVH)) then
        return nil
      end
      local bYz_hp = (14 + (bYz_n * 14))
      if ((bYz_hp + 8) ~= bYz_dl) then
        return nil
      end
      local bYz_h = 0
      for bYz_i = 1, bYz_n do
        local bYz_e = (14 + (((bYz_i - 1)) * 14))
        local bYz_f = {}
        local bYz_o = bYz_e
        for bYz_k = 1, 4 do
          local bYz_id = bYz_rb(((8 + bYz_k) - 1))
          local bYz_w = ((((bYz_id == 1)) and 2) or 4)
          local bYz_v = (bYz_rb(bYz_o) + (bYz_rb((bYz_o + 1)) * 256))
          if (bYz_w == 4) then
            bYz_v = ((bYz_v + (bYz_rb((bYz_o + 2)) * 65536)) + (bYz_rb((bYz_o + 3)) * 16777216))
          end
          bYz_f[bYz_id] = bYz_v
          bYz_o = (bYz_o + bYz_w)
        end
        local bYz_st = (bYz_f[0] - 1)
        local bYz_ln = bYz_f[1]
        local bYz_of = bYz_f[2]
        local bYz_wt = bYz_f[3]
        if (((((bYz_st < 0) or (bYz_ln < 1)) or (bYz_of < IVH)) or ((bYz_of + bYz_ln) > o6H)) or ((bYz_st + bYz_ln) > K9T)) then
          return nil
        end
        local bYz_d = 7
        for bYz_j = 0, (bYz_ln - 1) do
          local bYz_x = (bYz_st + bYz_j)
          local bYz_v = (((string["byte"](i8d, ((bYz_of + bYz_j) + 1)) - K7Z[4](bYz_i, bYz_h, bYz_x, bYz_ln))) % 256)
          bYz_v = (((bU2[(bYz_v + 1)] - K7Z[8](bYz_x, HlN, Sp8, VvZ, Pty))) % 256)
          bYz_v = xhu(bYz_v, K7Z[7](bYz_x, aYu, arn, Vmq, Wam))
          bYz_v = xhu(bYz_v, K7Z[13](bYz_x, lMb))
          buffer["writeu8"](bYz_buf, bYz_x, bYz_v)
          bYz_d = (((((bYz_d * 131) + bYz_v) + K7Z[5](bYz_j))) % 1000003)
        end
        if ((bYz_wt ~= 0) and (bYz_d ~= bYz_wt)) then
          return nil
        end
        bYz_h = bYz_d
      end
      local bYz_raw = EEq(buffer["tostring"](bYz_buf), lHn, uSM, dxN, uZV)
      if (not bYz_raw) then
        return nil
      end
      local bYz_mb = buffer["create"](lHn)
      for bYz_i = 0, (lHn - 1) do
        buffer["writeu8"](bYz_mb, bYz_i, (((buffer["readu8"](bYz_raw, bYz_i) + bYz_pm(bYz_i))) % 256))
      end
      bYz_raw = nil
      bYz_unp = bYz_mb
      return bYz_unp
    end
    local function Mw3(proto)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      local bYz_u = bYz_dec()
      if (not bYz_u) then
        return nil
      end
      local bYz_off = K7Z[1](proto["iqg"], 1)
      local bYz_bl = K7Z[1](proto["qFg"], 2)
      if (((bYz_off < 0) or (bYz_bl < 8)) or ((bYz_off + bYz_bl) > lHn)) then
        return nil
      end
      local bYz_pb = buffer["create"](bYz_bl)
      for bYz_i = 0, (bYz_bl - 1) do
        buffer["writeu8"](bYz_pb, bYz_i, (((buffer["readu8"](bYz_u, (bYz_off + bYz_i)) - bYz_pm((bYz_off + bYz_i)))) % 256))
      end
      return bYz_pb
    end
    for IsZ = 1, XLx do
      local jHy = dZT[IsZ]
      if (type(jHy) ~= "table") then
        do
          return function()

end
        end
      end
      if (type(jHy["o8V"]) ~= "table") then
        do
          return function()

end
        end
      end
      local jHy_off = K7Z[1](jHy["iqg"], 1)
      local jHy_bl = K7Z[1](jHy["qFg"], 2)
      if (((type(jHy_off) ~= "number") or (jHy_off < 0)) or (jHy_bl < 8)) then
        do
          return function()

end
        end
      end
      if ((jHy_off + jHy_bl) > lHn) then
        do
          return function()

end
        end
      end
    end
    for IsZ = 1, XLx do
      setmetatable(dZT[IsZ], {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    end
    local vzL = {}
    local YwD = {}
    for IsZ = 0, 255 do
      YwD[(IsZ + 1)] = IsZ
    end
    for IsZ = 255, 1, (-1) do
      local jMl = K7Z[15](IsZ)
      YwD[(IsZ + 1)], YwD[(jMl + 1)] = YwD[(jMl + 1)], YwD[(IsZ + 1)]
    end
    for IsZ = 0, 255 do
      vzL[(IsZ + 1)] = string["byte"](Lhl, (YwD[(IsZ + 1)] + 1))
    end
    local ivl
    ivl = function(yWs, ZUO, ...)
  local oxX = {...}
  local HSa = select("#", ...)
  local NlB = Mw3(yWs)
  if (not NlB) then
    return 
  end
  local NKN = (buffer["readu8"](NlB, 0) + (buffer["readu8"](NlB, 1) * 256))
  local Gtk = buffer["readu8"](NlB, 2)
  local ZQl = (buffer["readu8"](NlB, 4) + (buffer["readu8"](NlB, 5) * 256))
  local CgK = (buffer["readu8"](NlB, 6) + (buffer["readu8"](NlB, 7) * 256))
  local ZPW = {}
  local T2H = buffer["readu8"](NlB, 3)
  for IsZ = 1, NKN do
    ZPW[((T2H + IsZ) - 1)] = oxX[IsZ]
  end
  local mll = yWs["o8V"]
  local ctj = 1
  local Kb8 = (T2H + NKN)
  local raJ
  local FcP = K7Z[1](yWs["on1"], 3)
  local U5w = K7Z[1](yWs["U5w"], 4)
  local jct = K7Z[1](yWs["jct"], 5)
  local v8u = function(T9j)
  local _h = (((((((U5w * ((T9j + 1))) + (jct * 7919)) + (FcP * 2654435)) + (T9j * 40503)) + 17)) % 16777216)
  _h = ((((_h * 2654435) + 97)) % 16777216)
  _h = (((_h + math["floor"]((_h / 8192)))) % 16777216)
  return (_h % 65536)
end
  local YU5, H5I = K7Z[2](FcP)
  local why = 1
  for LlW = 1, 8 do
    why = (((why * ((2 - (YU5 * why))))) % 256)
  end
  local We8 = K7Z[1](yWs["qFg"], 2)
  local ELx = function(GZJ)
  if (GZJ <= 72) then
    if (GZJ <= 42) then
      if (GZJ <= 27) then
        if (GZJ <= 15) then
          if (GZJ <= 6) then
            if (GZJ <= 1) then
              if (GZJ == 1) then
                local lPv = 3635
                local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                ctj = (ctj + 2)
                local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                ctj = (ctj + 2)
                local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                ctj = (ctj + 2)
                ZPW[VuB] = (ZPW[BIY] - ZPW[XvC])
              else
                return 
              end
            else
              if (GZJ <= 4) then
                if (GZJ <= 3) then
                  if (GZJ == 3) then
                    local Aqv = 29634
                    local VuB = ((((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536)) - 32768)
                    ctj = (ctj + 2)
                    ctj = (ctj + VuB)
                  else
                    return 
                  end
                else
                  if (GZJ == 4) then
                    local Ahs = 6302
                    local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local I9Q = aHH[(BIY + 1)]
                    local wxs
                    if (I9Q and (I9Q[1] == 0)) then
                      wxs = RFw[I9Q[2]][I9Q[3]]
                    else
                      wxs = qWs((BIY + 1), FcP)
                    end
                    laZ[wxs] = ZPW[VuB]
                  else
                    return 
                  end
                end
              else
                if (GZJ <= 5) then
                  if (GZJ == 5) then
                    local W2s = 17057
                    local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    ZPW[VuB] = (ZPW[BIY] * ZPW[XvC])
                  else
                    return 
                  end
                else
                  if (GZJ == 6) then
                    local _junk = (((ctj % 7)) + 4)
                  else
                    return 
                  end
                end
              end
            end
          else
            if (GZJ <= 10) then
              if (GZJ <= 8) then
                if (GZJ <= 7) then
                  if (GZJ == 7) then
                    ZPW[(Kb8 + 1)] = ZPW[Kb8]
                  else
                    return 
                  end
                else
                  if (GZJ == 8) then
                    local ucF = 30291
                    local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local Hzj = aHH[(XvC + 1)]
                    local tgV
                    if (Hzj and (Hzj[1] == 0)) then
                      tgV = RFw[Hzj[2]][Hzj[3]]
                    else
                      tgV = qWs((XvC + 1), FcP)
                    end
                    ZPW[VuB] = ZPW[BIY][tgV]
                  else
                    return 
                  end
                end
              else
                if (GZJ <= 9) then
                  if (GZJ == 9) then
                    local rLl = 61185
                    local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local b4X = ZPW[BIY]
                    ZPW[VuB] = (b4X + ZPW[XvC])
                  else
                    return 
                  end
                else
                  if (GZJ == 10) then
                    local _junk = (((ctj % 7)) + 1)
                  else
                    return 
                  end
                end
              end
            else
              if (GZJ <= 11) then
                if (GZJ == 11) then
                  local C9W = 24337
                  local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local BIY = ((((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536)) - 32768)
                  ctj = (ctj + 2)
                  ZPW[VuB] = (ZPW[VuB] - ZPW[(VuB + 2)])
                  ctj = (ctj + BIY)
                else
                  return 
                end
              else
                if (GZJ <= 14) then
                  if (GZJ <= 13) then
                    if (GZJ == 13) then
                      local _junk = (((ctj % 7)) + 4)
                    else
                      return 
                    end
                  else
                    if (GZJ == 14) then
                      local QKw = 4467
                      local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                      ctj = (ctj + 2)
                      local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                      ctj = (ctj + 2)
                      local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                      ctj = (ctj + 2)
                      local _DM6 = ZPW[VuB]
                      local _QUm = (((XvC - 1)) * 50)
                      local _p7T = ((((BIY == 0)) and (((Kb8 - VuB) - 1))) or BIY)
                      for _Hmn = 1, _p7T do
                        _DM6[(_QUm + _Hmn)] = ZPW[(VuB + _Hmn)]
                      end
                    else
                      return 
                    end
                  end
                else
                  if (GZJ == 15) then
                    ZPW[32] = (((ZPW[45] or 0)) + 2)
                  else
                    return 
                  end
                end
              end
            end
          end
        else
          if (GZJ <= 19) then
            if (GZJ <= 16) then
              if (GZJ == 16) then
                local W4o = 27441
                local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                ctj = (ctj + 2)
                local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                ctj = (ctj + 2)
                ZPW[VuB][1] = ZPW[BIY]
              else
                return 
              end
            else
              if (GZJ <= 18) then
                if (GZJ == 18) then
                  ZPW[48] = (ZPW[23] or 0)
                else
                  return 
                end
              else
                if (GZJ == 19) then
                  local iWK = 33139
                  local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local ww7 = ZPW[BIY]
                  ZPW[VuB] = (ww7 - ZPW[XvC])
                else
                  return 
                end
              end
            end
          else
            if (GZJ <= 21) then
              if (GZJ <= 20) then
                if (GZJ == 20) then
                  local fu4 = 20540
                  local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  ZPW[VuB] = EXm((ZPW[BIY] % 4294967296), (ZPW[XvC] % 4294967296))
                else
                  return 
                end
              else
                if (GZJ == 21) then
                  local UT5 = 11723
                  local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local _XK8 = K7Z[1](mll[(BIY + 1)], ((16 + BIY) + 1))
                  local _QGJ = dZT[_XK8]
                  local _nb = Mw3(_QGJ)
                  local _il9 = 0
                  if _nb then
                    _il9 = (buffer["readu8"](_nb, 4) + (buffer["readu8"](_nb, 5) * 256))
                  end
                  local _VI4 = {}
                  for _Hmn = 1, _il9 do
                    local _r7V = (((why * ((((buffer["readu8"](NlB, (ctj + 7)) - H5I)) % 256)))) % 256)
                    ctj = (ctj + 1)
                    if (((_r7V == xhu(88, xhu(18, 64))) or (_r7V == xhu(100, xhu(100, 7))))) then
                      local _Eqn = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                      ctj = (ctj + 2)
                      local _Big = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                      ctj = (ctj + 2)
                      _VI4[_Hmn] = ZPW[_Big]
                    else
                      local _Big = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                      ctj = (ctj + 2)
                      local _Eqn = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                      ctj = (ctj + 2)
                      _VI4[_Hmn] = ZUO[(_Big + 1)]
                    end
                  end
                  local _XkF = _QGJ
                  ZPW[VuB] = function(...)
  return ivl(_XkF, _VI4, ...)
end
                else
                  return 
                end
              end
            else
              if (GZJ <= 25) then
                if (GZJ <= 23) then
                  if (GZJ <= 22) then
                    if (GZJ == 22) then
                      local Exo = 25439
                      local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                      ctj = (ctj + 2)
                      local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                      ctj = (ctj + 2)
                      local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                      ctj = (ctj + 2)
                      local IGr = ZPW[BIY]
                      ZPW[VuB] = (IGr - ZPW[XvC])
                    else
                      return 
                    end
                  else
                    if (GZJ == 23) then
                      local heA = 32708
                      local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                      ctj = (ctj + 2)
                      local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                      ctj = (ctj + 2)
                      local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                      ctj = (ctj + 2)
                      local HkA = aHH[(BIY + 1)]
                      local uf4
                      if (HkA and (HkA[1] == 0)) then
                        uf4 = RFw[HkA[2]][HkA[3]]
                      else
                        uf4 = qWs((BIY + 1), FcP)
                      end
                      ZPW[VuB][uf4] = ZPW[XvC]
                    else
                      return 
                    end
                  end
                else
                  if (GZJ <= 24) then
                    if (GZJ == 24) then
                      ZPW[29] = (ZPW[3] or 0)
                    else
                      return 
                    end
                  else
                    if (GZJ == 25) then
                      local yyr = 51795
                      local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                      ctj = (ctj + 2)
                      local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                      ctj = (ctj + 2)
                      local Eqi = aHH[(BIY + 1)]
                      local PED
                      if (Eqi and (Eqi[1] == 0)) then
                        PED = RFw[Eqi[2]][Eqi[3]]
                      else
                        PED = qWs((BIY + 1), FcP)
                      end
                      local _qJS = laZ[PED]
                      local _r9I = table["pack"](_qJS())
                      ZPW[VuB] = _r9I[1]
                    else
                      return 
                    end
                  end
                end
              else
                if (GZJ <= 26) then
                  if (GZJ == 26) then
                    local _junk = ZPW[10]
                    ZPW[52] = _junk
                  else
                    return 
                  end
                else
                  if (GZJ == 27) then
                    ZPW[53] = (((ZPW[62] or 0)) + 2)
                  else
                    return 
                  end
                end
              end
            end
          end
        end
      else
        if (GZJ <= 35) then
          if (GZJ <= 30) then
            if (GZJ <= 29) then
              if (GZJ <= 28) then
                if (GZJ == 28) then
                  local wIJ = 24612
                  local VuB = ((((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536)) - 32768)
                  ctj = (ctj + 2)
                  ctj = (ctj + VuB)
                else
                  return 
                end
              else
                if (GZJ == 29) then
                  local zof = 42592
                  local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local zRu = aHH[(XvC + 1)]
                  local Llz
                  if (zRu and (zRu[1] == 0)) then
                    Llz = RFw[zRu[2]][zRu[3]]
                  else
                    Llz = qWs((XvC + 1), FcP)
                  end
                  ZPW[VuB] = ZPW[BIY][Llz]
                else
                  return 
                end
              end
            else
              if (GZJ == 30) then
                local xpF = 2515
                local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                ctj = (ctj + 2)
                local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                ctj = (ctj + 2)
                local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                ctj = (ctj + 2)
                ZPW[VuB] = (ZPW[BIY] + ZPW[XvC])
              else
                return 
              end
            end
          else
            if (GZJ <= 32) then
              if (GZJ <= 31) then
                if (GZJ == 31) then
                  ZPW[(Kb8 + 1)] = ZPW[Kb8]
                else
                  return 
                end
              else
                if (GZJ == 32) then
                  local N96 = 49886
                  local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local _qJS = ZPW[VuB]
                  local _H2S
                  if (BIY == 0) then
                    _H2S = ((Kb8 - VuB) - 1)
                  else
                    _H2S = (BIY - 1)
                  end
                  local _r9I = table["pack"](_qJS(DTC(ZPW, (VuB + 1), (VuB + _H2S))))
                  local _V6v = _r9I["n"]
                  if (XvC == 0) then
                    for _Hmn = 1, _V6v do
                      ZPW[((VuB + _Hmn) - 1)] = _r9I[_Hmn]
                    end
                    Kb8 = (VuB + _V6v)
                  else
                    local _M9c = (XvC - 1)
                    for _Hmn = 1, _M9c do
                      ZPW[((VuB + _Hmn) - 1)] = _r9I[_Hmn]
                    end
                  end
                else
                  return 
                end
              end
            else
              if (GZJ <= 34) then
                if (GZJ <= 33) then
                  if (GZJ == 33) then
                    ZPW[(Kb8 + 1)] = ZPW[Kb8]
                  else
                    return 
                  end
                else
                  if (GZJ == 34) then
                    local iVQ = 4868
                    local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    ZPW[VuB] = ((ZPW[VuB] * ZPW[BIY]) - ZPW[XvC])
                  else
                    return 
                  end
                end
              else
                if (GZJ == 35) then
                  ZPW[36] = (ZPW[52] or 0)
                else
                  return 
                end
              end
            end
          end
        else
          if (GZJ <= 39) then
            if (GZJ <= 37) then
              if (GZJ <= 36) then
                if (GZJ == 36) then
                  local d0c = 23929
                  local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local bYs = aHH[(BIY + 1)]
                  local uwr
                  if (bYs and (bYs[1] == 0)) then
                    uwr = RFw[bYs[2]][bYs[3]]
                  else
                    uwr = qWs((BIY + 1), FcP)
                  end
                  ZPW[VuB] = uwr
                else
                  return 
                end
              else
                if (GZJ == 37) then
                  ZPW[32] = (((ZPW[32] or 0)) + 3)
                else
                  return 
                end
              end
            else
              if (GZJ <= 38) then
                if (GZJ == 38) then
                  local D4S = 35771
                  local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  ZPW[VuB] = FZa((ZPW[BIY] % 4294967296), (ZPW[XvC] % 4294967296))
                else
                  return 
                end
              else
                if (GZJ == 39) then
                  local NXm = 20270
                  local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  ZPW[VuB] = {ZPW[BIY]}
                else
                  return 
                end
              end
            end
          else
            if (GZJ <= 40) then
              if (GZJ == 40) then
                ZPW[27] = (ZPW[26] or 0)
              else
                return 
              end
            else
              if (GZJ <= 41) then
                if (GZJ == 41) then
                  local ErA = 53270
                  local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local h6n = ZPW[BIY]
                  ZPW[VuB] = (h6n % ZPW[XvC])
                else
                  return 
                end
              else
                if (GZJ == 42) then
                  local KJE = 52014
                  local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local _cY2 = ZPW[VuB]
                  local _DM6 = (((_cY2 ~= nil) and (_cY2 ~= false)))
                  if (_DM6 ~= ((BIY ~= 0))) then
                    ctj = ((ctj + 1) + 2)
                  end
                else
                  return 
                end
              end
            end
          end
        end
      end
    else
      if (GZJ <= 56) then
        if (GZJ <= 46) then
          if (GZJ <= 43) then
            if (GZJ == 43) then
              local _junk = ZPW[8]
              ZPW[40] = _junk
            else
              return 
            end
          else
            if (GZJ <= 45) then
              if (GZJ <= 44) then
                if (GZJ == 44) then
                  local _junk = (((ctj % 7)) + 8)
                else
                  return 
                end
              else
                if (GZJ == 45) then
                  local AgD = 60793
                  local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  ZPW[VuB] = ZPW[BIY][ZPW[XvC]]
                else
                  return 
                end
              end
            else
              if (GZJ == 46) then
                local hKJ = 41037
                local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                ctj = (ctj + 2)
                local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                ctj = (ctj + 2)
                local Clo = aHH[(BIY + 1)]
                local kJN
                if (Clo and (Clo[1] == 0)) then
                  kJN = RFw[Clo[2]][Clo[3]]
                else
                  kJN = qWs((BIY + 1), FcP)
                end
                ZPW[VuB] = laZ[kJN]
              else
                return 
              end
            end
          end
        else
          if (GZJ <= 50) then
            if (GZJ <= 48) then
              if (GZJ <= 47) then
                if (GZJ == 47) then
                  local cit = 11728
                  local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  ZPW[VuB] = ((BIY ~= 0))
                  if (XvC ~= 0) then
                    ctj = ((ctj + 1) + 6)
                  end
                else
                  return 
                end
              else
                if (GZJ == 48) then
                  ZPW[11] = nil
                else
                  return 
                end
              end
            else
              if (GZJ <= 49) then
                if (GZJ == 49) then
                  ZPW[53] = (ZPW[27] or 0)
                else
                  return 
                end
              else
                if (GZJ == 50) then
                  local SKF = 18191
                  local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  ZPW[VuB] = JRG((ZPW[BIY] % 4294967296), (ZPW[XvC] % 4294967296))
                else
                  return 
                end
              end
            end
          else
            if (GZJ <= 53) then
              if (GZJ <= 52) then
                if (GZJ <= 51) then
                  if (GZJ == 51) then
                    local JQn = 36605
                    local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local erT = ZPW[BIY]
                    ZPW[VuB] = erT
                  else
                    return 
                  end
                else
                  if (GZJ == 52) then
                    local oT6 = 20219
                    local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local _qJS = ZPW[VuB]
                    local _H2S
                    if (BIY == 0) then
                      _H2S = ((Kb8 - VuB) - 1)
                    else
                      _H2S = (BIY - 1)
                    end
                    local _r9I = table["pack"](_qJS(DTC(ZPW, (VuB + 1), (VuB + _H2S))))
                    local _V6v = _r9I["n"]
                    if (XvC == 0) then
                      for _Hmn = 1, _V6v do
                        ZPW[((VuB + _Hmn) - 1)] = _r9I[_Hmn]
                      end
                      Kb8 = (VuB + _V6v)
                    else
                      local _M9c = (XvC - 1)
                      for _Hmn = 1, _M9c do
                        ZPW[((VuB + _Hmn) - 1)] = _r9I[_Hmn]
                      end
                    end
                  else
                    return 
                  end
                end
              else
                if (GZJ == 53) then
                  local FEd = 49656
                  local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  ZPW[VuB][1] = ZPW[BIY]
                else
                  return 
                end
              end
            else
              if (GZJ <= 55) then
                if (GZJ <= 54) then
                  if (GZJ == 54) then
                    local YsT = 41999
                    local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local jth = aHH[(BIY + 1)]
                    local Tui
                    if (jth and (jth[1] == 0)) then
                      Tui = RFw[jth[2]][jth[3]]
                    else
                      Tui = qWs((BIY + 1), FcP)
                    end
                    ZPW[VuB] = Tui
                  else
                    return 
                  end
                else
                  if (GZJ == 55) then
                    ZPW[(Kb8 + 1)] = ZPW[Kb8]
                  else
                    return 
                  end
                end
              else
                if (GZJ == 56) then
                  ZPW[35] = (((ZPW[47] or 0)) + 5)
                else
                  return 
                end
              end
            end
          end
        end
      else
        if (GZJ <= 63) then
          if (GZJ <= 58) then
            if (GZJ <= 57) then
              if (GZJ == 57) then
                local _junk = (((ctj % 7)) + 8)
              else
                return 
              end
            else
              if (GZJ == 58) then
                ZPW[58] = (ZPW[37] or 0)
              else
                return 
              end
            end
          else
            if (GZJ <= 60) then
              if (GZJ <= 59) then
                if (GZJ == 59) then
                  local _junk = (((ctj % 7)) + 5)
                else
                  return 
                end
              else
                if (GZJ == 60) then
                  local _junk = (((ctj % 7)) + 4)
                else
                  return 
                end
              end
            else
              if (GZJ <= 62) then
                if (GZJ <= 61) then
                  if (GZJ == 61) then
                    local _junk = (((ctj % 7)) + 6)
                  else
                    return 
                  end
                else
                  if (GZJ == 62) then
                    local FNO = 47845
                    local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    ZPW[VuB] = ((ZPW[VuB] / ZPW[BIY]) + ZPW[XvC])
                  else
                    return 
                  end
                end
              else
                if (GZJ == 63) then
                  local tD4 = 24509
                  local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  ZPW[VuB] = JRG((ZPW[BIY] % 4294967296), (ZPW[XvC] % 4294967296))
                else
                  return 
                end
              end
            end
          end
        else
          if (GZJ <= 68) then
            if (GZJ <= 66) then
              if (GZJ <= 64) then
                if (GZJ == 64) then
                  local g73 = 27538
                  local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  ZPW[VuB] = FZa((ZPW[BIY] % 4294967296), (ZPW[XvC] % 4294967296))
                else
                  return 
                end
              else
                if (GZJ <= 65) then
                  if (GZJ == 65) then
                    local zpd = 56185
                    local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    ZPW[VuB] = rmv(ZPW[BIY])
                  else
                    return 
                  end
                else
                  if (GZJ == 66) then
                    local _junk = ZPW[48]
                    ZPW[15] = _junk
                  else
                    return 
                  end
                end
              end
            else
              if (GZJ <= 67) then
                if (GZJ == 67) then
                  local ZLR = 54650
                  local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  ZPW[VuB][ZPW[BIY]] = ZPW[XvC]
                else
                  return 
                end
              else
                if (GZJ == 68) then
                  local EXv = 63324
                  local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  if (BIY == 0) then
                    local _uor = (HSa - NKN)
                    if (_uor < 0) then
                      _uor = 0
                    end
                    for _Hmn = 1, _uor do
                      ZPW[((VuB + _Hmn) - 1)] = oxX[(NKN + _Hmn)]
                    end
                    Kb8 = (VuB + _uor)
                  else
                    local _M9c = (BIY - 1)
                    for _Hmn = 1, _M9c do
                      ZPW[((VuB + _Hmn) - 1)] = oxX[(NKN + _Hmn)]
                    end
                  end
                else
                  return 
                end
              end
            end
          else
            if (GZJ <= 70) then
              if (GZJ <= 69) then
                if (GZJ == 69) then
                  local Yyl = 63486
                  local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  ZPW[VuB] = ZPW[BIY]
                else
                  return 
                end
              else
                if (GZJ == 70) then
                  local _junk = ZPW[61]
                  ZPW[25] = _junk
                else
                  return 
                end
              end
            else
              if (GZJ <= 71) then
                if (GZJ == 71) then
                  local ATJ = 34856
                else
                  return 
                end
              else
                if (GZJ == 72) then
                  local ENZ = 60899
                  local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  ZPW[VuB] = math["floor"]((ZPW[BIY] / ZPW[XvC]))
                else
                  return 
                end
              end
            end
          end
        end
      end
    end
  else
    if (GZJ <= 118) then
      if (GZJ <= 94) then
        if (GZJ <= 81) then
          if (GZJ <= 77) then
            if (GZJ <= 75) then
              if (GZJ <= 74) then
                if (GZJ <= 73) then
                  if (GZJ == 73) then
                    local CtD = 61976
                    local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    if (((ZPW[BIY] < ZPW[XvC])) ~= ((VuB ~= 0))) then
                      ctj = ((ctj + 1) + 2)
                    end
                  else
                    return 
                  end
                else
                  if (GZJ == 74) then
                    local _junk = ZPW[13]
                    ZPW[61] = _junk
                  else
                    return 
                  end
                end
              else
                if (GZJ == 75) then
                  local fuY = 59650
                  local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local _Wah = ZPW[BIY]
                  for _Hmn = (BIY + 1), XvC do
                    _Wah = (_Wah .. ZPW[_Hmn])
                  end
                  ZPW[VuB] = _Wah
                else
                  return 
                end
              end
            else
              if (GZJ <= 76) then
                if (GZJ == 76) then
                  local kAG = 30136
                  local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  ZPW[VuB] = ZPW[BIY][1]
                else
                  return 
                end
              else
                if (GZJ == 77) then
                  local _junk = ZPW[17]
                  ZPW[50] = _junk
                else
                  return 
                end
              end
            end
          else
            if (GZJ <= 78) then
              if (GZJ == 78) then
                local AFw = 57283
                local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                ctj = (ctj + 2)
                local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                ctj = (ctj + 2)
                ZPW[VuB] = ((ZPW[BIY] ~= 0))
              else
                return 
              end
            else
              if (GZJ <= 79) then
                if (GZJ == 79) then
                  local VbW = 52503
                  local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local K6f = aHH[(XvC + 1)]
                  local O8C
                  if (K6f and (K6f[1] == 0)) then
                    O8C = RFw[K6f[2]][K6f[3]]
                  else
                    O8C = qWs((XvC + 1), FcP)
                  end
                  ZPW[(VuB + 1)] = ZPW[BIY]
                  ZPW[VuB] = ZPW[BIY][O8C]
                else
                  return 
                end
              else
                if (GZJ <= 80) then
                  if (GZJ == 80) then
                    local K9y = 40650
                    local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    ZPW[VuB] = {}
                  else
                    return 
                  end
                else
                  if (GZJ == 81) then
                    ZPW[60] = (ZPW[20] or 0)
                  else
                    return 
                  end
                end
              end
            end
          end
        else
          if (GZJ <= 88) then
            if (GZJ <= 84) then
              if (GZJ <= 83) then
                if (GZJ <= 82) then
                  if (GZJ == 82) then
                    ZPW[18] = (ZPW[13] or 0)
                  else
                    return 
                  end
                else
                  if (GZJ == 83) then
                    local MH3 = 8927
                    local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local cwi = ZPW[BIY]
                    ZPW[VuB] = math["floor"]((cwi / ZPW[XvC]))
                  else
                    return 
                  end
                end
              else
                if (GZJ == 84) then
                  local aJz = 11073
                  local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local _qJS = ZPW[VuB]
                  local _H2S
                  if (BIY == 0) then
                    _H2S = ((Kb8 - VuB) - 1)
                  else
                    _H2S = (BIY - 1)
                  end
                  local _r9I = table["pack"](_qJS(DTC(ZPW, (VuB + 1), (VuB + _H2S))))
                  local _V6v = _r9I["n"]
                  if (XvC == 0) then
                    for _Hmn = 1, _V6v do
                      ZPW[((VuB + _Hmn) - 1)] = _r9I[_Hmn]
                    end
                    Kb8 = (VuB + _V6v)
                  else
                    local _M9c = (XvC - 1)
                    for _Hmn = 1, _M9c do
                      ZPW[((VuB + _Hmn) - 1)] = _r9I[_Hmn]
                    end
                  end
                else
                  return 
                end
              end
            else
              if (GZJ <= 85) then
                if (GZJ == 85) then
                  ZPW[(Kb8 + 1)] = ZPW[Kb8]
                else
                  return 
                end
              else
                if (GZJ <= 87) then
                  if (GZJ <= 86) then
                    if (GZJ == 86) then
                      local yQp = 24084
                      local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                      ctj = (ctj + 2)
                      local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                      ctj = (ctj + 2)
                      local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                      ctj = (ctj + 2)
                      ZPW[VuB] = ZPW[BIY][ZPW[XvC]]
                    else
                      return 
                    end
                  else
                    if (GZJ == 87) then
                      local hi6 = 32538
                      local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                      ctj = (ctj + 2)
                      local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                      ctj = (ctj + 2)
                      local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                      ctj = (ctj + 2)
                      local _cY2 = ZPW[BIY]
                      local _DM6 = (((_cY2 ~= nil) and (_cY2 ~= false)))
                      if (_DM6 == ((XvC ~= 0))) then
                        ZPW[VuB] = _cY2
                      else
                        ctj = ((ctj + 1) + 2)
                      end
                    else
                      return 
                    end
                  end
                else
                  if (GZJ == 88) then
                    local _junk = ZPW[19]
                    ZPW[15] = _junk
                  else
                    return 
                  end
                end
              end
            end
          else
            if (GZJ <= 92) then
              if (GZJ <= 90) then
                if (GZJ <= 89) then
                  if (GZJ == 89) then
                    local _junk = ZPW[26]
                    ZPW[0] = _junk
                  else
                    return 
                  end
                else
                  if (GZJ == 90) then
                    ZPW[(Kb8 + 1)] = ZPW[Kb8]
                  else
                    return 
                  end
                end
              else
                if (GZJ <= 91) then
                  if (GZJ == 91) then
                    ZPW[(Kb8 + 1)] = ZPW[Kb8]
                  else
                    return 
                  end
                else
                  if (GZJ == 92) then
                    local naU = 15375
                    local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    for _Hmn = VuB, (VuB + BIY) do
                      ZPW[_Hmn] = nil
                    end
                  else
                    return 
                  end
                end
              end
            else
              if (GZJ <= 93) then
                if (GZJ == 93) then
                  ZPW[(Kb8 + 1)] = ZPW[Kb8]
                else
                  return 
                end
              else
                if (GZJ == 94) then
                  local gb4 = 20886
                  local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local Z6L = ZPW[BIY]
                  ZPW[VuB] = (Z6L / ZPW[XvC])
                else
                  return 
                end
              end
            end
          end
        end
      else
        if (GZJ <= 108) then
          if (GZJ <= 103) then
            if (GZJ <= 97) then
              if (GZJ <= 95) then
                if (GZJ == 95) then
                  ZPW[40] = (((ZPW[58] or 0)) + 8)
                else
                  return 
                end
              else
                if (GZJ <= 96) then
                  if (GZJ == 96) then
                    local PjV = 20747
                    local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local BIY = ((((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536)) - 32768)
                    ctj = (ctj + 2)
                    ZPW[VuB] = (ZPW[VuB] + ZPW[(VuB + 2)])
                    local _edW = ZPW[(VuB + 2)]
                    local _Hmn = ZPW[VuB]
                    local _uZv = ZPW[(VuB + 1)]
                    if ((((_edW >= 0) and (_Hmn <= _uZv))) or (((_edW < 0) and (_Hmn >= _uZv)))) then
                      ZPW[(VuB + 3)] = _Hmn
                      ctj = (ctj + BIY)
                    end
                  else
                    return 
                  end
                else
                  if (GZJ == 97) then
                    ZPW[(Kb8 + 1)] = ZPW[Kb8]
                  else
                    return 
                  end
                end
              end
            else
              if (GZJ <= 100) then
                if (GZJ <= 99) then
                  if (GZJ <= 98) then
                    if (GZJ == 98) then
                      local _junk = ZPW[43]
                      ZPW[32] = _junk
                    else
                      return 
                    end
                  else
                    if (GZJ == 99) then
                      local vpJ = 20150
                    else
                      return 
                    end
                  end
                else
                  if (GZJ == 100) then
                    local rzi = 475
                    local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    ZPW[VuB] = ((-ZPW[BIY]) + ZPW[XvC])
                  else
                    return 
                  end
                end
              else
                if (GZJ <= 102) then
                  if (GZJ <= 101) then
                    if (GZJ == 101) then
                      ZPW[25] = nil
                    else
                      return 
                    end
                  else
                    if (GZJ == 102) then
                      ZPW[18] = (((ZPW[9] or 0)) + 1)
                    else
                      return 
                    end
                  end
                else
                  if (GZJ == 103) then
                    local tvV = 37283
                    local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    if (((ZPW[BIY] == ZPW[XvC])) ~= ((VuB ~= 0))) then
                      ctj = ((ctj + 1) + 2)
                    end
                  else
                    return 
                  end
                end
              end
            end
          else
            if (GZJ <= 104) then
              if (GZJ == 104) then
                local U0x = 56964
                local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                ctj = (ctj + 2)
                local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                ctj = (ctj + 2)
                local JiJ = aHH[(BIY + 1)]
                local z9s
                if (JiJ and (JiJ[1] == 0)) then
                  z9s = RFw[JiJ[2]][JiJ[3]]
                else
                  z9s = qWs((BIY + 1), FcP)
                end
                laZ[z9s] = ZPW[VuB]
              else
                return 
              end
            else
              if (GZJ <= 106) then
                if (GZJ <= 105) then
                  if (GZJ == 105) then
                    local gPN = 31074
                    local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    ZPW[VuB] = (ZPW[BIY] / ZPW[XvC])
                  else
                    return 
                  end
                else
                  if (GZJ == 106) then
                    local v0m = 3485
                    local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local OWN = ZPW[BIY]
                    ZPW[VuB] = (OWN ^ ZPW[XvC])
                  else
                    return 
                  end
                end
              else
                if (GZJ <= 107) then
                  if (GZJ == 107) then
                    ZPW[10] = (((ZPW[7] or 0)) + 1)
                  else
                    return 
                  end
                else
                  if (GZJ == 108) then
                    local nz8 = 20063
                    local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    ZUO[(BIY + 1)][1] = ZPW[VuB]
                  else
                    return 
                  end
                end
              end
            end
          end
        else
          if (GZJ <= 114) then
            if (GZJ <= 111) then
              if (GZJ <= 110) then
                if (GZJ <= 109) then
                  if (GZJ == 109) then
                    local qJk = 40875
                    local BIY = ((((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536)) - 32768)
                    ctj = (ctj + 2)
                    local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local _qJS = ZPW[VuB]
                    local _Wah = ZPW[(VuB + 1)]
                    local _cY2 = ZPW[(VuB + 2)]
                    local _r9I = {_qJS(_Wah, _cY2)}
                    if (_r9I[1] ~= nil) then
                      ZPW[(VuB + 2)] = _r9I[1]
                      for _Hmn = 1, XvC do
                        ZPW[((VuB + 2) + _Hmn)] = _r9I[_Hmn]
                      end
                      ctj = (ctj + BIY)
                    end
                  else
                    return 
                  end
                else
                  if (GZJ == 110) then
                    local rXv = 36842
                    local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    ZPW[VuB] = (ZPW[BIY] + ZPW[XvC])
                  else
                    return 
                  end
                end
              else
                if (GZJ == 111) then
                  local _junk = ZPW[11]
                  ZPW[22] = _junk
                else
                  return 
                end
              end
            else
              if (GZJ <= 112) then
                if (GZJ == 112) then
                  ZPW[18] = (((ZPW[42] or 0)) + 4)
                else
                  return 
                end
              else
                if (GZJ <= 113) then
                  if (GZJ == 113) then
                    ZPW[59] = (((ZPW[53] or 0)) + 5)
                  else
                    return 
                  end
                else
                  if (GZJ == 114) then
                    ZPW[(Kb8 + 1)] = ZPW[Kb8]
                  else
                    return 
                  end
                end
              end
            end
          else
            if (GZJ <= 115) then
              if (GZJ == 115) then
                local n7v = 52633
                local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                ctj = (ctj + 2)
                local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                ctj = (ctj + 2)
                ZUO[(BIY + 1)][1] = ZPW[VuB]
              else
                return 
              end
            else
              if (GZJ <= 117) then
                if (GZJ <= 116) then
                  if (GZJ == 116) then
                    local PzP = 42624
                    local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local _cY2 = ZPW[VuB]
                    local _DM6 = (((_cY2 ~= nil) and (_cY2 ~= false)))
                    if (_DM6 ~= ((BIY ~= 0))) then
                      ctj = ((ctj + 1) + 2)
                    end
                  else
                    return 
                  end
                else
                  if (GZJ == 117) then
                    ZPW[20] = (ZPW[23] or 0)
                  else
                    return 
                  end
                end
              else
                if (GZJ == 118) then
                  ZPW[29] = (ZPW[49] or 0)
                else
                  return 
                end
              end
            end
          end
        end
      end
    else
      if (GZJ <= 141) then
        if (GZJ <= 133) then
          if (GZJ <= 128) then
            if (GZJ <= 121) then
              if (GZJ <= 120) then
                if (GZJ <= 119) then
                  if (GZJ == 119) then
                    local CTS = 25632
                    local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    ZPW[VuB] = sq4(ZPW[BIY], ZPW[XvC])
                  else
                    return 
                  end
                else
                  if (GZJ == 120) then
                    ZPW[23] = nil
                  else
                    return 
                  end
                end
              else
                if (GZJ == 121) then
                  ZPW[32] = (((ZPW[10] or 0)) + 3)
                else
                  return 
                end
              end
            else
              if (GZJ <= 124) then
                if (GZJ <= 123) then
                  if (GZJ <= 122) then
                    if (GZJ == 122) then
                      ZPW[50] = nil
                    else
                      return 
                    end
                  else
                    if (GZJ == 123) then
                      ZPW[33] = (ZPW[10] or 0)
                    else
                      return 
                    end
                  end
                else
                  if (GZJ == 124) then
                    local _junk = ZPW[42]
                    ZPW[32] = _junk
                  else
                    return 
                  end
                end
              else
                if (GZJ <= 126) then
                  if (GZJ <= 125) then
                    if (GZJ == 125) then
                      local SWK = 45808
                      local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                      ctj = (ctj + 2)
                      local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                      ctj = (ctj + 2)
                      local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                      ctj = (ctj + 2)
                      ZPW[VuB][ZPW[BIY]] = ZPW[XvC]
                    else
                      return 
                    end
                  else
                    if (GZJ == 126) then
                      ZPW[(Kb8 + 1)] = ZPW[Kb8]
                    else
                      return 
                    end
                  end
                else
                  if (GZJ <= 127) then
                    if (GZJ == 127) then
                      local ZVk = 49193
                      local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                      ctj = (ctj + 2)
                      local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                      ctj = (ctj + 2)
                      ZPW[VuB] = ZPW[BIY][1]
                    else
                      return 
                    end
                  else
                    if (GZJ == 128) then
                      local _junk = (((ctj % 7)) + 9)
                    else
                      return 
                    end
                  end
                end
              end
            end
          else
            if (GZJ <= 130) then
              if (GZJ <= 129) then
                if (GZJ == 129) then
                  local QJh = 64474
                  local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  ZPW[VuB] = ZUO[(BIY + 1)][1]
                else
                  return 
                end
              else
                if (GZJ == 130) then
                  local DVK = 24052
                  local VuB = ((((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536)) - 32768)
                  ctj = (ctj + 2)
                  ctj = (ctj + VuB)
                else
                  return 
                end
              end
            else
              if (GZJ <= 131) then
                if (GZJ == 131) then
                  local z1x = 55099
                  local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  if (((ZPW[BIY] <= ZPW[XvC])) ~= ((VuB ~= 0))) then
                    ctj = ((ctj + 1) + 2)
                  end
                else
                  return 
                end
              else
                if (GZJ <= 132) then
                  if (GZJ == 132) then
                    local _junk = ZPW[14]
                    ZPW[9] = _junk
                  else
                    return 
                  end
                else
                  if (GZJ == 133) then
                    local gmC = 43074
                    local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    ZPW[VuB] = (#(ZPW[BIY]))
                  else
                    return 
                  end
                end
              end
            end
          end
        else
          if (GZJ <= 136) then
            if (GZJ <= 135) then
              if (GZJ <= 134) then
                if (GZJ == 134) then
                  local _junk = ZPW[55]
                  ZPW[36] = _junk
                else
                  return 
                end
              else
                if (GZJ == 135) then
                  local oEO = 35638
                  local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local Bpr = ZPW[XvC]
                  ZPW[VuB] = (Bpr * ZPW[BIY])
                else
                  return 
                end
              end
            else
              if (GZJ == 136) then
                local JBU = 24216
                local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                ctj = (ctj + 2)
                local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                ctj = (ctj + 2)
                ZPW[VuB] = ZUO[(BIY + 1)][1]
              else
                return 
              end
            end
          else
            if (GZJ <= 139) then
              if (GZJ <= 138) then
                if (GZJ <= 137) then
                  if (GZJ == 137) then
                    local _junk = ZPW[23]
                    ZPW[55] = _junk
                  else
                    return 
                  end
                else
                  if (GZJ == 138) then
                    local Aib = 26589
                    local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    if (((ZPW[BIY] == ZPW[XvC])) ~= ((VuB ~= 0))) then
                      ctj = ((ctj + 1) + 2)
                    end
                  else
                    return 
                  end
                end
              else
                if (GZJ == 139) then
                  local MFz = 40617
                  local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local Nz9 = aHH[(BIY + 1)]
                  local y1E
                  if (Nz9 and (Nz9[1] == 0)) then
                    y1E = RFw[Nz9[2]][Nz9[3]]
                  else
                    y1E = qWs((BIY + 1), FcP)
                  end
                  ZPW[VuB] = laZ[y1E]
                else
                  return 
                end
              end
            else
              if (GZJ <= 140) then
                if (GZJ == 140) then
                  local _junk = (((ctj % 7)) + 7)
                else
                  return 
                end
              else
                if (GZJ == 141) then
                  local t0g = 46300
                  local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  ZPW[VuB] = (((ZPW[VuB] - ZPW[BIY])) * ZPW[XvC])
                else
                  return 
                end
              end
            end
          end
        end
      else
        if (GZJ <= 148) then
          if (GZJ <= 143) then
            if (GZJ <= 142) then
              if (GZJ == 142) then
                local WU5 = 12021
                local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                ctj = (ctj + 2)
                local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                ctj = (ctj + 2)
                local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                ctj = (ctj + 2)
                if (((ZPW[BIY] < ZPW[XvC])) ~= ((VuB ~= 0))) then
                  ctj = ((ctj + 1) + 2)
                end
              else
                return 
              end
            else
              if (GZJ == 143) then
                local VQr = 1294
                local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                ctj = (ctj + 2)
                local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                ctj = (ctj + 2)
                local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                ctj = (ctj + 2)
                local oeg = aHH[(BIY + 1)]
                local PQ3
                if (oeg and (oeg[1] == 0)) then
                  PQ3 = RFw[oeg[2]][oeg[3]]
                else
                  PQ3 = qWs((BIY + 1), FcP)
                end
                ZPW[VuB][PQ3] = ZPW[XvC]
              else
                return 
              end
            end
          else
            if (GZJ <= 144) then
              if (GZJ == 144) then
                local Eta = 48646
                local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                ctj = (ctj + 2)
                local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                ctj = (ctj + 2)
                local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                ctj = (ctj + 2)
                local zm9 = aHH[(XvC + 1)]
                local Bep
                if (zm9 and (zm9[1] == 0)) then
                  Bep = RFw[zm9[2]][zm9[3]]
                else
                  Bep = qWs((XvC + 1), FcP)
                end
                local _o = ZPW[BIY]
                ZPW[(VuB + 1)] = _o
                local _qJS = _o[Bep]
                local _r9I = table["pack"](_qJS(_o))
                ZPW[VuB] = _r9I[1]
              else
                return 
              end
            else
              if (GZJ <= 145) then
                if (GZJ == 145) then
                  local YmO = 28940
                  local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  ZPW[VuB] = ((ZPW[VuB] * ZPW[BIY]) + ZPW[XvC])
                else
                  return 
                end
              else
                if (GZJ <= 147) then
                  if (GZJ <= 146) then
                    if (GZJ == 146) then
                      local qDT = 3299
                      local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                      ctj = (ctj + 2)
                      local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                      ctj = (ctj + 2)
                      local bsD = aHH[(BIY + 1)]
                      local Egw
                      if (bsD and (bsD[1] == 0)) then
                        Egw = RFw[bsD[2]][bsD[3]]
                      else
                        Egw = qWs((BIY + 1), FcP)
                      end
                      ZPW[VuB] = Egw
                    else
                      return 
                    end
                  else
                    if (GZJ == 147) then
                      local d4x = 51273
                      local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                      ctj = (ctj + 2)
                      local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                      ctj = (ctj + 2)
                      local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                      ctj = (ctj + 2)
                      ZPW[VuB] = lDG(ZPW[BIY], ZPW[XvC])
                    else
                      return 
                    end
                  end
                else
                  if (GZJ == 148) then
                    ZPW[19] = nil
                  else
                    return 
                  end
                end
              end
            end
          end
        else
          if (GZJ <= 154) then
            if (GZJ <= 151) then
              if (GZJ <= 149) then
                if (GZJ == 149) then
                  local _junk = ZPW[49]
                  ZPW[16] = _junk
                else
                  return 
                end
              else
                if (GZJ <= 150) then
                  if (GZJ == 150) then
                    ZPW[44] = (((ZPW[49] or 0)) + 6)
                  else
                    return 
                  end
                else
                  if (GZJ == 151) then
                    ZPW[47] = nil
                  else
                    return 
                  end
                end
              end
            else
              if (GZJ <= 152) then
                if (GZJ == 152) then
                  local asZ = 34489
                  local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  ZPW[VuB] = (-ZPW[BIY])
                else
                  return 
                end
              else
                if (GZJ <= 153) then
                  if (GZJ == 153) then
                    local mLS = 19550
                    local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    ZPW[VuB] = (not ZPW[BIY])
                  else
                    return 
                  end
                else
                  if (GZJ == 154) then
                    local qsK = 46306
                    local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                    ctj = (ctj + 2)
                    local _XK8 = K7Z[1](mll[(BIY + 1)], ((16 + BIY) + 1))
                    local _QGJ = dZT[_XK8]
                    local _nb = Mw3(_QGJ)
                    local _il9 = 0
                    if _nb then
                      _il9 = (buffer["readu8"](_nb, 4) + (buffer["readu8"](_nb, 5) * 256))
                    end
                    local _VI4 = {}
                    for _Hmn = 1, _il9 do
                      local _r7V = (((why * ((((buffer["readu8"](NlB, (ctj + 7)) - H5I)) % 256)))) % 256)
                      ctj = (ctj + 1)
                      if (((_r7V == xhu(214, xhu(214, xhu(134, 140)))) or (_r7V == xhu(207, xhu(207, 7))))) then
                        local _Eqn = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                        ctj = (ctj + 2)
                        local _Big = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                        ctj = (ctj + 2)
                        _VI4[_Hmn] = ZPW[_Big]
                      else
                        local _Big = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                        ctj = (ctj + 2)
                        local _Eqn = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                        ctj = (ctj + 2)
                        _VI4[_Hmn] = ZUO[(_Big + 1)]
                      end
                    end
                    local _XkF = _QGJ
                    ZPW[VuB] = function(...)
  return ivl(_XkF, _VI4, ...)
end
                  else
                    return 
                  end
                end
              end
            end
          else
            if (GZJ <= 158) then
              if (GZJ <= 155) then
                if (GZJ == 155) then
                  local Zzh = 28475
                  local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
                  ctj = (ctj + 2)
                  ZPW[VuB] = EXm((ZPW[BIY] % 4294967296), (ZPW[XvC] % 4294967296))
                else
                  return 
                end
              else
                if (GZJ <= 156) then
                  if (GZJ == 156) then
                    local Uee = 64693
                    do

                    end
                  else
                    return 
                  end
                else
                  if (GZJ == 158) then
                    local W9l = 38086
                    do

                    end
                  else
                    return 
                  end
                end
              end
            else
              if (GZJ <= 160) then
                if (GZJ == 160) then
                  local FPE = 59946
                  do

                  end
                else
                  return 
                end
              else
                if (GZJ == 162) then
                  local Tmr = 31359
                  do

                  end
                else
                  return 
                end
              end
            end
          end
        end
      end
    end
  end
end
  while true do
    if (ctj > (We8 - 8)) then
      return 
    end
    local yd0 = buffer["readu8"](NlB, (ctj + 7))
    ctj = (ctj + 1)
    local U7E = (((why * ((((yd0 - H5I)) % 256)))) % 256)
    if (vzL[(U7E + 1)] == 2) then
      local a0k = 36960
      local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
      ctj = (ctj + 2)
      local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
      ctj = (ctj + 2)
      if (BIY == 0) then
        return DTC(ZPW, VuB, (Kb8 - 1))
      elseif (BIY == 1) then
        return 
      else
        return DTC(ZPW, VuB, ((VuB + BIY) - 2))
      end
    else
      if (vzL[(U7E + 1)] == 12) then
        local zN2 = 63973
        local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
        ctj = (ctj + 2)
        local XvC = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
        ctj = (ctj + 2)
        local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
        ctj = (ctj + 2)
        local _qJS = ZPW[VuB]
        local _H2S
        if (BIY == 0) then
          _H2S = ((Kb8 - VuB) - 1)
        else
          _H2S = (BIY - 1)
        end
        return _qJS(DTC(ZPW, (VuB + 1), (VuB + _H2S)))
      else
        if (vzL[(U7E + 1)] == 17) then
          local nYx = 59158
          local VuB = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
          ctj = (ctj + 2)
          local BIY = (((((buffer["readu8"](NlB, (ctj + 7)) + (buffer["readu8"](NlB, (ctj + 8)) * 256)) - v8u((ctj - 1)))) % 65536))
          ctj = (ctj + 2)
          if (BIY == 0) then
            return DTC(ZPW, VuB, (Kb8 - 1))
          elseif (BIY == 1) then
            return 
          else
            return DTC(ZPW, VuB, ((VuB + BIY) - 2))
          end
        else
          local GZJ = (vzL[(U7E + 1)] or 0)
          if (GZJ ~= 0) then
            ELx(GZJ)
          else
            return 
          end
        end
      end
    end
  end
end
    return ivl
  end
  local VMT = {}
  local v5V = false
  local rW5 = function()
  local spJ = {249, 220, 199, 160, 212, 187, 2, 153, 27, 38, 124, 183, 254, 229, 155, 112}
  local mfL = function(s)
  local v = 0
  for i = (#s), 1, (-1) do
    local h = ((((11923537 * i) + 11547578)) % 16777216)
    h = ((((h * 2654435) + 97)) % 16777216)
    h = (((h + math["floor"]((h / 8192)))) % 16777216)
    local k = (((spJ[((h % 16) + 1)] + (math["floor"]((h / 65536)) % 256))) % 256)
    v = ((v * 256) + (((string["byte"](s, i) - k)) % 256))
  end
  return v
end
  local q6Z = function(u, v)
  local r, p = 0, 1
  for _ = 1, 24 do
    local ub, vb = (u % 2), (v % 2)
    if (ub ~= vb) then
      r = (r + p)
    end
    u = (((u - ub)) / 2)
    v = (((v - vb)) / 2)
    p = (p * 2)
  end
  return r
end
  local c3Z = function()
  local jBg = buffer["create"](4)
  local vPZ = buffer["readu32"]((function()
  local b = buffer["create"](4)
  buffer["writef32"](b, 0, 1.5)
  return b
end)(), 0)
  local se1 = buffer["readu32"]((function()
  local b = buffer["create"](4)
  buffer["writef32"](b, 0, 3.25)
  return b
end)(), 0)
  local s6z = (#tostring(16777216))
  local GX8 = (#tostring(999999))
  local EO5 = ((((((vPZ * 55) + (se1 * 49)) + (s6z * 54)) + 5554424)) % 16777216)
  EO5 = ((((EO5 * 2654435) + 97)) % 16777216)
  EO5 = (((EO5 + math["floor"]((EO5 / 8192)))) % 16777216)
  local KXy = ((((((s6z * 58) + (GX8 * 51)) + (vPZ * 64)) + 13564862)) % 16777216)
  KXy = ((((KXy * 2654435) + 97)) % 16777216)
  KXy = (((KXy + math["floor"]((KXy / 8192)))) % 16777216)
  return EO5, KXy
end
  local R3s = function()
  local q52, ukY, Mbg = pcall(c3Z)
  if ((((q52 and (type(ukY) == "number")) and (ukY == ukY)) and (type(Mbg) == "number")) and (Mbg == Mbg)) then
    return ukY, Mbg
  end
  return 765278, 765279
end
  local rk9 = function(_k1, _k2, _m1, _m2)
  return (q6Z(mfL(_k1), _m1) + (q6Z(mfL(_k2), _m2) * 16777216))
end
  local HyZ
  do
    local function _GsU(a, b)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      local r, p = 0, 1
      for _ = 1, 24 do
        local ab, bb = (a % 2), (b % 2)
        if (ab ~= bb) then
          r = (r + p)
        end
        a = (((a - ab)) / 2)
        b = (((b - bb)) / 2)
        p = (p * 2)
      end
      return r
    end
    HyZ = _GsU
  end
  local e2l = (unpack or table["unpack"])
  local Qtq = (((getfenv and getfenv())) or _G)
  local Pcq
  local Iv2
  local bOi
  local N1K
  local gFV
  local rhL
  do
    local function _bx(a, b)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      local r, p = 0, 1
      for _ = 1, 32 do
        local ab, bb = (a % 2), (b % 2)
        if (ab ~= bb) then
          r = (r + p)
        end
        a = (((a - ab)) / 2)
        b = (((b - bb)) / 2)
        p = (p * 2)
      end
      return r
    end
    local function _ba(a, b)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      local r, p = 0, 1
      for _ = 1, 32 do
        local ab, bb = (a % 2), (b % 2)
        if ((ab == 1) and (bb == 1)) then
          r = (r + p)
        end
        a = (((a - ab)) / 2)
        b = (((b - bb)) / 2)
        p = (p * 2)
      end
      return r
    end
    local function _bo(a, b)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      local r, p = 0, 1
      for _ = 1, 32 do
        local ab, bb = (a % 2), (b % 2)
        if ((ab == 1) or (bb == 1)) then
          r = (r + p)
        end
        a = (((a - ab)) / 2)
        b = (((b - bb)) / 2)
        p = (p * 2)
      end
      return r
    end
    Pcq = _ba
    Iv2 = _bo
    rhL = _bx
    bOi = function(a)
  return (4294967295 - ((a % 4294967296)))
end
    N1K = function(a, c)
  return (((a * ((2 ^ c)))) % 4294967296)
end
    gFV = function(a, c)
  return math["floor"]((a / ((2 ^ c))))
end
  end
  local function TBV()
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    local CQR = OgJU(rk9(",\183\252\145\223\218", "*z\140\145\223\218", R3s()), rk9("\219Sq\145\223\218", "a\172#\145\223\218", R3s()), rk9("\226\138v\145\223\218", "\163\186\193\145\223\218", R3s()), rk9("u\158H\145\223\218", ":\180\230\145\223\218", R3s()))
    local j3h = "ey*1./ANR?g{H!)<tl$pI:xF=Z85j_9PnSWBEC}wUz02sD(Gm7bfkr+63v4JcK;i,a%h#oX@&OTVYLdMuQ|q>"
    local vMd = {}
    for B9l = 1, (#j3h) do
      vMd[string["byte"](j3h, B9l)] = (B9l - 1)
    end
    local oRb = function(VUS)
  local lM1 = (#VUS)
  local iC8 = buffer["create"]((math["floor"](((lM1 * 4) / 5)) + 8))
  local EA1 = 0
  local B9l = 1
  while (B9l <= lM1) do
    local oh6 = ((lM1 - B9l) + 1)
    if (oh6 > 5) then
      oh6 = 5
    end
    if (oh6 < 2) then
      break
    end
    local lhV = 0
    for KKa = 0, (oh6 - 1) do
      lhV = ((lhV * 85) + vMd[string["byte"](VUS, (B9l + KKa))])
    end
    for KKa = oh6, 4 do
      lhV = ((lhV * 85) + 84)
    end
    local mQf = (oh6 - 1)
    if (mQf >= 1) then
      buffer["writeu8"](iC8, EA1, (math["floor"]((lhV / 16777216)) % 256))
      EA1 = (EA1 + 1)
    end
    if (mQf >= 2) then
      buffer["writeu8"](iC8, EA1, (math["floor"]((lhV / 65536)) % 256))
      EA1 = (EA1 + 1)
    end
    if (mQf >= 3) then
      buffer["writeu8"](iC8, EA1, (math["floor"]((lhV / 256)) % 256))
      EA1 = (EA1 + 1)
    end
    if (mQf >= 4) then
      buffer["writeu8"](iC8, EA1, (lhV % 256))
      EA1 = (EA1 + 1)
    end
    B9l = (B9l + 5)
  end
  return buffer["readstring"](iC8, 0, EA1)
end
    local yxx0 = {}
    yxx0[1] = HyZ(255, HyZ(255, HyZ(25, 61)))
    yxx0[2] = HyZ(99, HyZ(99, HyZ(220, 56)))
    yxx0[3] = HyZ(40, HyZ(40, HyZ(113, 252)))
    local pcX = HyZ(255, HyZ(37, 38721))
    yxx0[4] = HyZ(56, HyZ(56, HyZ(204, 23)))
    yxx0[5] = HyZ(4, HyZ(4, 13))
    yxx0[6] = HyZ(54, 80)
    local pEX0 = (#yxx0)
    setmetatable(yxx0, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local XAM0 = {}
    XAM0[1] = HyZ(134, HyZ(242, 191))
    local AIi = HyZ(143, HyZ(112, 50036))
    XAM0[2] = HyZ(87, HyZ(59, 66))
    XAM0[3] = HyZ(196, 62)
    XAM0[4] = HyZ(216, 137)
    local QI1 = HyZ(254, HyZ(177, 9798))
    XAM0[5] = HyZ(128, HyZ(128, HyZ(130, 162)))
    local ypB = HyZ(47, HyZ(23, 20869))
    local l8m0 = (#XAM0)
    setmetatable(XAM0, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local yxx1 = {}
    yxx1[1] = HyZ(190, 96)
    local FNs = HyZ(77, 35218)
    yxx1[2] = HyZ(160, HyZ(160, 52))
    yxx1[3] = HyZ(243, HyZ(243, 41))
    local HgC = HyZ(158, HyZ(57, 42872))
    yxx1[4] = HyZ(238, HyZ(187, 211))
    local wFW = HyZ(232, HyZ(232, 55817))
    yxx1[5] = HyZ(115, HyZ(249, 105))
    local nQu = HyZ(145, HyZ(145, 10722))
    yxx1[6] = HyZ(237, 167)
    local N7V = HyZ(149, 61717)
    yxx1[7] = HyZ(254, HyZ(254, HyZ(27, 216)))
    local pEX1 = (#yxx1)
    setmetatable(yxx1, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local XAM1 = {}
    XAM1[1] = HyZ(152, HyZ(152, 129))
    local ZSr = HyZ(133, HyZ(133, 7458))
    XAM1[2] = HyZ(50, HyZ(56, 75))
    XAM1[3] = HyZ(55, HyZ(55, HyZ(161, 38)))
    local clv = HyZ(105, 14442)
    XAM1[4] = HyZ(198, 160)
    local iB6 = HyZ(150, HyZ(150, HyZ(73, 32835)))
    XAM1[5] = HyZ(61, 3)
    XAM1[6] = HyZ(203, HyZ(109, 156))
    XAM1[7] = HyZ(130, HyZ(36, 59))
    XAM1[8] = HyZ(78, HyZ(78, HyZ(70, 132)))
    XAM1[9] = HyZ(212, HyZ(212, 74))
    XAM1[10] = HyZ(238, HyZ(238, HyZ(207, 220)))
    local Plo = HyZ(138, HyZ(138, HyZ(44, 3757)))
    local l8m1 = (#XAM1)
    setmetatable(XAM1, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local yxx2 = {}
    yxx2[1] = HyZ(198, 15)
    yxx2[2] = HyZ(161, HyZ(161, 154))
    yxx2[3] = HyZ(233, 87)
    yxx2[4] = HyZ(24, HyZ(24, HyZ(218, 6)))
    local qpE = HyZ(12, HyZ(162, 24365))
    local pEX2 = (#yxx2)
    setmetatable(yxx2, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local XAM2 = {}
    XAM2[1] = HyZ(13, HyZ(120, 132))
    XAM2[2] = HyZ(202, HyZ(120, 73))
    XAM2[3] = HyZ(143, HyZ(143, HyZ(201, 194)))
    XAM2[4] = HyZ(189, 95)
    XAM2[5] = HyZ(222, HyZ(11, 11))
    XAM2[6] = HyZ(62, HyZ(62, 163))
    local l8m2 = (#XAM2)
    setmetatable(XAM2, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local CuO = {}
    CuO[1] = {}
    CuO[1][5] = ((HyZ(6784705, CQR[9](0, 15)) + (((HyZ(11179357, CQR[9](0, 16)) + (((((0 / 0) ~= 0) and 0) or 0)))) * 16777216)))
    CuO[1][8] = ((HyZ(15779748, CQR[9](0, 24)) + (((HyZ(11181733, CQR[9](0, 25)) + (((((0 / 0) ~= 0) and 0) or 0)))) * 16777216)))
    CuO[1][11] = 8
    CuO[1][12] = ((HyZ(10419314, CQR[9](0, 36)) + (((HyZ(11184921, CQR[9](0, 37)) + (((((0 / 0) ~= 0) and 0) or 0)))) * 16777216)))
    CuO[1][14] = 32
    CuO[1][16] = ((-(((((HyZ(11141768, CQR[9](0, 48)) + (((((0 / 0) ~= 0) and 0) or 0))))) + 0.8000000000029104))))
    CuO[1][18] = "\148\225KS\145`dFp\221m\191\244f\153J"
    CuO[1][19] = (((HyZ(11167827, CQR[9](0, 57)) + (((((0 / 0) ~= 0) and 0) or 0)))))
    CuO[1][23] = ((HyZ(1598750, CQR[9](0, 69)) + (((HyZ(11193582, CQR[9](0, 70)) + (((((0 / 0) ~= 0) and 0) or 0)))) * 16777216)))
    CuO[1][25] = (HyZ(11194673, CQR[9](0, 75)))
    CuO[1][26] = (((HyZ(15649766, CQR[9](0, 78)) + (((((0 / 0) ~= 0) and 0) or 0)))))
    CuO[1][27] = ((HyZ(11196215, CQR[9](0, 81)) + (((HyZ(11196473, CQR[9](0, 82)) + (((((0 / 0) ~= 0) and 0) or 0)))) * 16777216)))
    CuO[1][28] = (((HyZ(11619514, CQR[9](0, 84)) + (((((0 / 0) ~= 0) and 0) or 0)))))
    CuO[1][29] = (((((HyZ(11197756, CQR[9](0, 87)) + (((((0 / 0) ~= 0) and 0) or 0))))) + 0.8999999999999999))
    CuO[1][31] = 1024
    CuO[1][32] = (((HyZ(16326750, CQR[9](0, 96)) + (((((0 / 0) ~= 0) and 0) or 0)))))
    CuO[2] = {}
    CuO[2][2] = ((HyZ(16641116, CQR[9](1, 6)) + (((HyZ(11242744, CQR[9](1, 7)) + (((((0 / 0) ~= 0) and 0) or 0)))) * 16777216)))
    CuO[2][3] = (((HyZ(3316200, CQR[9](1, 9)) + (((((0 / 0) ~= 0) and 0) or 0)))))
    CuO[2][5] = ((HyZ(16695715, CQR[9](1, 15)) + (((HyZ(11244962, CQR[9](1, 16)) + (((((0 / 0) ~= 0) and 0) or 0)))) * 16777216)))
    CuO[2][6] = (((((HyZ(11214403, CQR[9](1, 18)) + (((((0 / 0) ~= 0) and 0) or 0))))) + 0.6080000000001746))
    CuO[2][7] = 7
    CuO[2][11] = 3
    CuO[2][14] = ((HyZ(11251729, CQR[9](1, 42)) + (((HyZ(11252202, CQR[9](1, 43)) + (((((0 / 0) ~= 0) and 0) or 0)))) * 16777216)))
    CuO[2][16] = (((HyZ(1126295, CQR[9](1, 48)) + (((((0 / 0) ~= 0) and 0) or 0)))))
    CuO[2][19] = 10
    CuO[2][20] = 287
    CuO[2][21] = 46
    CuO[2][23] = 23
    CuO[2][24] = 29
    CuO[2][27] = 0
    CuO[2][30] = (((((HyZ(11264064, CQR[9](1, 90)) + (((((0 / 0) ~= 0) and 0) or 0))))) + 0.25))
    CuO[2][36] = 1
    CuO[2][37] = ((HyZ(15598023, CQR[9](1, 111)) + (((HyZ(11269746, CQR[9](1, 112)) + (((((0 / 0) ~= 0) and 0) or 0)))) * 16777216)))
    CuO[2][42] = 9
    CuO[2][43] = ((HyZ(16397178, CQR[9](1, 129)) + (((HyZ(11274257, CQR[9](1, 130)) + (((((0 / 0) ~= 0) and 0) or 0)))) * 16777216)))
    CuO[2][44] = 77
    CuO[2][47] = 2
    CuO[2][52] = (((((HyZ(11281026, CQR[9](1, 156)) + (((((0 / 0) ~= 0) and 0) or 0))))) + 0.19999999999999996))
    CuO[2][54] = ((HyZ(4319368, CQR[9](1, 162)) + (((HyZ(11282907, CQR[9](1, 163)) + (((((0 / 0) ~= 0) and 0) or 0)))) * 16777216)))
    CuO[2][55] = 15
    CuO[2][56] = 17
    CuO[3] = {}
    CuO[3][5] = "Q\030!\173\151\212G\150\"6\183/f\1950\182\240@V\026\007\155"
    CuO[3][15] = 16
    CuO[3][16] = ((HyZ(4684915, CQR[9](2, 48)) + (((HyZ(11319196, CQR[9](2, 49)) + (((((0 / 0) ~= 0) and 0) or 0)))) * 16777216)))
    CuO[3][19] = ((HyZ(9439861, CQR[9](2, 57)) + (((HyZ(11321435, CQR[9](2, 58)) + (((((0 / 0) ~= 0) and 0) or 0)))) * 16777216)))
    CuO[3][20] = 5
    CuO[3][22] = ((HyZ(10733349, CQR[9](2, 66)) + (((HyZ(11323684, CQR[9](2, 67)) + (((((0 / 0) ~= 0) and 0) or 0)))) * 16777216)))
    CuO[3][25] = 33
    CuO[3][32] = 6
    CuO[3][34] = 18
    CuO[3][35] = 255
    CuO[3][38] = (((HyZ(8853251, CQR[9](2, 114)) + (((((0 / 0) ~= 0) and 0) or 0)))))
    CuO[3][39] = "\145\169!l\215\223G\152\"8\183\174f\004\239\169\176\188"
    CuO[3][40] = ((HyZ(11337312, CQR[9](2, 120)) + (((HyZ(11337697, CQR[9](2, 121)) + (((((0 / 0) ~= 0) and 0) or 0)))) * 16777216)))
    CuO[3][42] = ((HyZ(12690157, CQR[9](2, 126)) + (((HyZ(11339235, CQR[9](2, 127)) + (((((0 / 0) ~= 0) and 0) or 0)))) * 16777216)))
    CuO[3][47] = 11
    CuO[3][50] = 4
    local ThK = {}
    ThK[1] = oRb("NEi1fMn")
    ThK[2] = oRb("%EicGkn")
    ThK[3] = oRb(",R_lq#%")
    ThK[4] = oRb("I(!dJ89")
    ThK[5] = oRb("Z<6s8vl")
    ThK[6] = oRb("DJrP/kn")
    ThK[7] = oRb("*p_,}5+")
    ThK[8] = oRb("G!}%)")
    ThK[9] = oRb("jiDb<")
    ThK[10] = oRb("8H:V!")
    ThK[11] = oRb("XWTGE")
    ThK[12] = oRb("Zh?k/}V")
    ThK[13] = oRb("KcSL.")
    ThK[14] = oRb(":O)itfE")
    ThK[15] = oRb("oHsLl")
    ThK[16] = oRb("&ps%:oi")
    ThK[17] = oRb("xr=n#")
    ThK[18] = oRb("*&+WHam")
    ThK[19] = oRb("lwGL@")
    ThK[20] = oRb("}>Bx$K/")
    ThK[21] = "r"
    ThK[22] = oRb("BJ(H1uVZ!%%D")
    ThK[23] = "8"
    ThK[24] = oRb(":M17wF|:lGOF")
    ThK[25] = "2"
    ThK[26] = oRb("_MZK_TUWQ&i8")
    ThK[27] = oRb("Nef3c(zBP*")
    ThK[28] = "\249\218"
    ThK[29] = oRb("v*&XB2mRN1")
    ThK[30] = ",\255"
    ThK[31] = "0\n\208"
    ThK[32] = oRb("lcn*gcB")
    ThK[33] = "\137"
    ThK[34] = oRb("To05/YM{T")
    ThK[35] = oRb("=Y&H12c")
    ThK[36] = "\207\146\024"
    ThK[37] = oRb("3K*s2&JM")
    ThK[38] = oRb("0FWFF+q_")
    ThK[39] = "O\005\142"
    ThK[40] = oRb(")B%qeOd")
    ThK[41] = oRb("la&i|")
    ThK[42] = oRb("lomG&")
    ThK[43] = oRb("<lZj$")
    ThK[44] = ""
    ThK[45] = oRb("*VkXT_cX")
    ThK[46] = oRb("3|TP*Jeh")
    ThK[47] = oRb("fXanFrO4")
    ThK[48] = "\251\242R"
    ThK[49] = oRb("<t#|cNa(}")
    ThK[50] = oRb("gaRQ=r*")
    ThK[51] = oRb("zBGBCs>")
    ThK[52] = oRb("eCWe{0i")
    ThK[53] = oRb("*<J6}n%")
    ThK[54] = "^A"
    ThK[55] = oRb("$hf/PeX$")
    ThK[56] = "\239\202"
    ThK[57] = oRb("Gt)GsRV&")
    ThK[58] = oRb("EBT=+")
    ThK[59] = oRb("j?y/%")
    ThK[60] = oRb("}>()1")
    ThK[61] = oRb("s2e&Vu_")
    ThK[62] = oRb("wkAmXZ/")
    ThK[63] = oRb(":pe4eA?")
    ThK[64] = oRb("p+cV/")
    ThK[65] = "\\\1571"
    ThK[66] = oRb("!kMZ0(>i")
    ThK[67] = "\193"
    ThK[68] = "5\t\234"
    ThK[69] = oRb("nn@RYZ/")
    ThK[70] = oRb("!bj+P_m")
    ThK[71] = "\\5"
    ThK[72] = "w\200^"
    ThK[73] = oRb("D&$y(Rv")
    ThK[74] = "Z"
    ThK[75] = oRb("*2d8Z")
    ThK[76] = "/"
    ThK[77] = oRb("F7pSTD81c")
    ThK[78] = oRb("b8h</:D")
    ThK[79] = oRb("NK|j=b%")
    ThK[80] = oRb("DWW1Xuv")
    ThK[81] = oRb("M.A%k")
    ThK[82] = "\192b"
    ThK[83] = "\247p"
    ThK[84] = "\204"
    ThK[85] = oRb("3YhspuSm")
    ThK[86] = "iDZ"
    ThK[87] = "\221\162:"
    ThK[88] = oRb("iv,a.")
    ThK[89] = oRb("D{JSP,d")
    ThK[90] = oRb("C17=s")
    ThK[91] = oRb("KqGm<:b%,")
    ThK[92] = oRb("Hu&62#;uL")
    ThK[93] = oRb("DBJ4XNc")
    ThK[94] = "\164f\198"
    ThK[95] = oRb("FDak8sr5C")
    ThK[96] = oRb("UK=Ki2:1v")
    ThK[97] = "\233\195"
    ThK[98] = oRb("!VCLJL/{")
    ThK[99] = oRb("{Ql#UP+B")
    ThK[100] = oRb("mWCX|#Rt")
    ThK[101] = "\195"
    ThK[102] = oRb("EH|3_3tk2R")
    ThK[103] = "\177\1970"
    ThK[104] = oRb("oedi<wD")
    ThK[105] = "p\172\232"
    ThK[106] = oRb("rq|oX!<")
    ThK[107] = oRb("OnC6pII_")
    ThK[108] = oRb("K}b$acfC9")
    ThK[109] = oRb("7tAXhbjiy")
    ThK[110] = oRb("SVl4M")
    ThK[111] = oRb("1.&>fzroc")
    ThK[112] = "\245"
    ThK[113] = oRb("=$F#;")
    ThK[114] = oRb("UA7HI$5")
    ThK[115] = oRb(")R4nJ<|QI")
    ThK[116] = "3\031!"
    ThK[117] = oRb("2@@4/oE*X")
    ThK[118] = oRb("4ZFIX")
    ThK[119] = oRb("SZIV*u/<")
    local WVL = function(K7M, l76)
  local i4h = ((((((K7M * 2654435) + (l76 * 40503)) + (8198215 * 7919)) + 17)) % 16777216)
  i4h = ((((i4h * 2654435) + 97)) % 16777216)
  i4h = (((i4h + math["floor"]((i4h / 8192)))) % 16777216)
  return i4h
end
    for bTj = 1, 3 do
      setmetatable(CuO[bTj], {["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end})
    end
    setmetatable(CuO, {["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end})
    local ihD = {}
    do
      local zDz = oRb(",hVQqex.?2$e4|HEA,>o+HtmS&$.wNRez_3Zid/F2X88eKVB3sMQFGZ<EfU#S01NSf7nMIor+,6/BO2wF<1cQzIx<sJ8gH<LJtlO!)N+WPp@>lf(MyKhPGl=Rrl1lI7>rs}q/Gt3KcjVThw!Bg7Y.pj_0D%(W<68,zi+xex.?D$e#1)Ec|QhJ=Zxm&&4v1!Hn(1Zio/=2oG@MKVs;,MQFG)<ifP|SsFm+fmey1o6m1{/BO2=F)29LzTh9(h3ZKCdy2{o$8l=L9Lrw17ryBvh._{r*@}#LI7>bs}q/G!he#3{VCRWEgL?N.jP&R1(W<68,wMwLex/nM$e7MHEAji%+Htmo&$.w*RenF38A{RF3*v@j;D.uGMQzJz<i0W#(>5wYffrBEXFZVZ/EA6@F)2wM0@a/1J8yeHdy2GQ8_!uTPpum.+g098h.IRF1zR.MIbsQA}6iBH3KfxaV?%Cw=KcmDj6DX3(K0,9,sr(Bex!<($*Z*OEAjca+HWcB&DPiNF?xtt8A{RFs{qq|Ku(/AMQnr)<ifUoBR(=yfG%LyXF=$i:z##&FzKwdD;+WFJ8yeHdy2Ro!)k|/9LrS*mqn)+h4T}_pT9E2:pr@(2!p@u3Kfj%V?%Z}g7vL4jj$46(W<6_,(ywmex!<($*AV>EAjca+HWcBO<e%.5=Wm_8A{RFDE<03KVBJsMQ=.8BvxT0So:gSfmeynor+h6)i?krF)M64zI!?sJ8e|{dysLW!z2%U9>}LamqzI3h.I{=I@8%mIbsQj}6iBH3Kcj%V?%CwPhKYhj6DOv(W<kW,wXEL*2F&f$y,vxEc>BF+wkiw&Zlt#Rez_vZidR=DE<%,KVBJsubLat<}rX1So:Z}T/?=XouQY3/E<KUF)WSdkz8&uJ8(j*LPO&h!)tvBPp@fA&C6LzhPGIZ1!Tq|IvVXn}6&zH3KcP%YWN_jg7vq1j6Dhv(CdgcaEhe*ZefFB$5LeHw=GDh+HtfS&$.&HSSw7m8A{RFs{qq>KqQ5}MQnr)<i0W#mbL>|fb}+ZXF=ou/iS,nFF.y@zIx<(J5A4$LPO&%!)ZiBPG<N(7Z#_;h!NMI*@GTLI7>J(mMu#(3%M#_V,E<3gL?NgjC<rr(WA7Z,wXELNeij%$e#1)ES38MQwZ7n&DP+.R5JnXZ&>AF2o3TYKVsaD*<{q5<i0j%So:gWfb}+ZXF=+V/B|7+F)2SLD;6ccJ8yeHdy2RoHOx0b9LrS*mqn)rh4T}_*@%*<I7>rszpZx:3hU!BV?%,mw2n}Aj6DOv(WA(E,wMwL.,(oi$e7MHES6&h+!4mr&$.w1Rez_38A{sB2oadWKVsaD*<HpW<i0j%W{mpBfm5p/Xbk=A/i=4}F=(yezIx<(J8yA)NuqQ:HOxz(PTzlp7Z#_@h)U&S*@3uLIbR;(2hV7U3KfZaV?%Yk0W:W<j6DX3(KS6w,b0C/exx:G$eJ1)z$z*H+Ht+W&$/RpzECpO8S}l=s{qQN;y;!,MQnr)<ifC#}+A0XfG%LyXF=fTU{ZQDFzKwdzG7=KJC+vBLP|d%!)tcBE.3Lzmqnl+hPGlZ*O!QnI7>bs}6QG)v1dMQj2DVJgLey*j6+O&((*0b,wMELex!$DFHrG6EAjia+%XoE&p,fGReFl6Zi#>xs%s#H;l@@iM%j60<ESj#S01gWv_mQfor+h6/BO2FFt&d!zT#*aJ8g1wLPOV%x)ymi9Luf.7ZcByh._{7*@}TLZ;R=;}J#/")
      local Xd2 = 1
      local function IfU()
        ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
        local YPG = (((string["byte"](zDz, Xd2) - CQR[12](Xd2, 206, 56))) % 256)
        Xd2 = (Xd2 + 1)
        return YPG
      end
      local function kAH()
        ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
        while (Xd2 <= (#zDz)) do
          local YPG = IfU()
          if (YPG == 0) then
            local J08, QwL, oeT, dV8 = IfU(), IfU(), IfU(), IfU()
            ihD[((#ihD) + 1)] = {0, (J08 + (QwL * 256)), (oeT + (dV8 * 256))}
          else
            local oeT = (IfU() + (IfU() * 256))
            local dV8 = {1}
            for OIK = 1, oeT do
              local J08, QwL = IfU(), IfU()
              local Qcn, SL5 = IfU(), IfU()
              local In5, uIh = IfU(), IfU()
              local W1R, coM = IfU(), IfU()
              local rx3, ut0 = IfU(), IfU()
              dV8[(OIK + 1)] = {(J08 + (QwL * 256)), (((Qcn + (SL5 * 256))) + (((In5 + (uIh * 256))) * 65536)), (W1R + (coM * 256)), (rx3 + (ut0 * 256))}
            end
            ihD[((#ihD) + 1)] = dV8
          end
        end
      end
      local eeM = pcall(kAH)
      if (not eeM) then
        ihD = {}
      end
    end
    setmetatable(ihD, {["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end})
    local function uYj(Rho, Crw, Yiu)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      local awd = buffer["create"]((#Rho))
      for bTj = 1, (#Rho) do
        local hcr = (bTj - 1)
        local DZj = string["byte"](Rho, bTj)
        local OkL
        if (Crw == 1) then
          OkL = HyZ(((((((math["floor"](((DZj) / 2)) + (((((DZj) * 128)) % 256)))) - ((((XAM0[((hcr % l8m0) + 1)] + (((((hcr * 59845) + 805773) + CQR[11](Yiu))) % 256)))) % 256))) % 256)), HyZ(yxx0[((hcr % pEX0) + 1)], (((((hcr * 252421) + 173475) + CQR[10](Yiu))) % 256)))
        elseif (Crw == 2) then
          OkL = HyZ(((((((math["floor"](((DZj) / 4)) + (((((DZj) * 64)) % 256)))) - ((((XAM1[((hcr % l8m1) + 1)] + (((((hcr * 52835) + 162443) + CQR[11](Yiu))) % 256)))) % 256))) % 256)), HyZ(yxx1[((hcr % pEX1) + 1)], (((((hcr * 335421) + 495839) + CQR[10](Yiu))) % 256)))
        elseif (Crw == 3) then
          OkL = HyZ(((((((math["floor"](((DZj) / 64)) + (((((DZj) * 4)) % 256)))) - ((((XAM2[((hcr % l8m2) + 1)] + (((((hcr * 437308) + 877204) + CQR[11](Yiu))) % 256)))) % 256))) % 256)), HyZ(yxx2[((hcr % pEX2) + 1)], (((((hcr * 61199) + 541060) + CQR[10](Yiu))) % 256)))
        end
        buffer["writeu8"](awd, hcr, OkL)
      end
      return buffer["readstring"](awd, 0, (#Rho))
    end
    local G1P
    G1P = function(l76, K7M)
  local VAA = ihD[l76]
  if (not VAA) then
    return nil
  end
  if (VAA[1] == 0) then
    return CuO[VAA[2]][VAA[3]]
  end
  local i4h = WVL(K7M, l76)
  local KsP = {}
  for byh = 2, (#VAA) do
    local mRe = VAA[byh]
    if (mRe[1] == K7M) then
      for SBO = 0, (mRe[3] - 1) do
        local YmE = ((mRe[2] + SBO) + 1)
        KsP[((#KsP) + 1)] = uYj(ThK[YmE], ((((mRe[4] + SBO)) % 3) + 1), i4h)
      end
    end
  end
  return table["concat"](KsP)
end
    local AgW = {}
    AgW[1] = HyZ(208, HyZ(208, 190))
    local kHD = HyZ(141, HyZ(141, 17965))
    AgW[2] = HyZ(140, HyZ(101, 243))
    AgW[3] = HyZ(183, HyZ(183, HyZ(138, 95)))
    AgW[4] = HyZ(187, HyZ(187, 185))
    AgW[5] = HyZ(81, 152)
    local B7o = HyZ(129, HyZ(129, 2992))
    AgW[6] = HyZ(163, HyZ(192, 66))
    local rDc = HyZ(238, HyZ(153, 56630))
    AgW[7] = HyZ(211, HyZ(211, 231))
    local vFF = HyZ(25, HyZ(25, 6164))
    AgW[8] = HyZ(240, HyZ(240, HyZ(128, 86)))
    local Cla = HyZ(20, HyZ(20, HyZ(108, 42153)))
    AgW[9] = HyZ(163, HyZ(105, 19))
    AgW[10] = HyZ(116, HyZ(116, HyZ(55, 22)))
    local xvO = HyZ(164, HyZ(164, HyZ(231, 1916)))
    AgW[11] = HyZ(186, HyZ(186, HyZ(109, 224)))
    AgW[12] = HyZ(214, HyZ(214, 106))
    AgW[13] = HyZ(234, 79)
    local yl0 = HyZ(91, 36073)
    local K5b = (#AgW)
    setmetatable(AgW, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local iNg = {}
    iNg[1] = HyZ(212, 230)
    iNg[2] = HyZ(182, 185)
    iNg[3] = HyZ(53, HyZ(53, 251))
    iNg[4] = HyZ(180, HyZ(44, 200))
    iNg[5] = HyZ(161, HyZ(69, 131))
    iNg[6] = HyZ(70, HyZ(70, 172))
    local FPP = HyZ(142, HyZ(169, 3339))
    local Kkh = (#iNg)
    setmetatable(iNg, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local fFd = nil
    local ovt = {}
    local o9O = 11177647
    local RYk = oRb(("jIF)qJ)qc&sr@EmLQQ#7}(D+E2EPNKr%l@Cwk|g.V5QNvRnPYkk4&82mWo2}H#.a$t4X}i3S$iK0k7JQ89qF:J002E3vy7YvX6HO22$rV9+QrS$8wA%1EgrrA.z0J$kJYV23d(cTEPr.BQ/#$PIeX;Hqn*|YUU6CsUIGeSgYkMdWee)aU)2lQfc<m){cc)/EyNpL58>(CxxiO2EBjTr%)PFvX+,+8|,bgyMGh<4LA!23NWBx.}f:ga5$32nM&JpD801a0jpn//X.vvfyNbIGiMY=j+Oam7c}i7Pt5Gx39ZE*?5uT>ChzpV)g_FxO)Zr:ook0t_pB51Z{_vsQpCptMmFQ9</W70JDr6!XGRxbD({mH!w4%>a):@ot.#ukQC&qD4KuT{dI)!2Q9bkAm=W3Q%PPSj3RP5B}d)%Wt.tlMHVP_}BPGOn5_K(9Z:xE9KS8q:zDZ5k!3%jEaH=ms)K@Uh!t,TbpHxen9+<9SRF9(g|H0Bezu,/I+{:;.ia4Z6f+%G}kiwx8;fQUQiYr0ekLDL;!OQLy<1JBK/6SF)}8<kC)#3doneU#jAsCNrnY/gTP%E97o?;6?Ql_ofK/7+;Jep<j7XNF*4op{VGk1;HJVk,=rHX(FLPRx+:cdgL;Gn+flp#=6Q:M92nhLJjNj_TOfeQhFL?uwuzXbE|5cwnP?uVBRm(2EMp/D9i8xf!VM7@dlJcI3M3An!R55UK*/$3;_S%IjKtMnSXP{e>&OI#!nyL/ff&@Wlssw!W@G({Ru;&aQD$zD.pHu+dSsj:lH;u439$/iF|A{Iw_}{zJi8P%/g}B6Y$JQ8WB<B)udc>TSc:>io}=W>TkJk_f*CB)+RN)q.q+.G*zCDtG,wl&V$zho=Pw0<SdIgAEO0;J.Xh:}58EZa!UPQk:_kgwyU3BT/qr:28Bkpo)K=s}dj$w*d#5BgBXwHw(KhSaZ(:YcCe7js1/Dv;_v/%(V3G)%@@5bap%:_D}NZVnQl<4f2/JD|C:28OlYkH2H9.8v5JuVMA+AOy)nRGSEH&.GuxFZ:tt%U2}FFkD:B8tS00dx;MD5*T2t$@x$|}.rheX7DT6SxW;UMgR++Ex9{}a%9|GX%jqu9qf9_tRHjlW/nxaiV9/plOd}uopq(T#7RP7b_luZaK_u8A9D<FY7QwA8yfl<ej_eC0AIb,?$6iuw#..Lk7iY7PvpVW_}0)L$_+veKcos&!Ei}fCy+#=/{fpfW5.P:(+U4N(/YlF/9CsOdcUE&N@3ZhiIxeDs*(!Dbr_mXPK|rnv&Zyl<_MY32BA<?,?c/|wyDL|.ji|PVx,c6BJpA0Cz91}Hk_X@A_<n{XExpE+addqex}oz%@bo?17.>gjugT28BUNe/YtqyJtb*bVP%G7m3h>%@*3u?lnsxcGb%Y>*U$c_#Myg1s;TSeLCT5&$&r;73JXrx_syuSijJ*ohw!TkJuPSC_vrZ7WTj6EKABBt}QfjG%+Yubh.:yQ;dI9mefNe0NN{P|Y$ekutHP>J.{}cYXd16OAkIc1P1wY6JD:c!;Q3pqz(5KG+5Ne>J%8}<g1TIFFx6LA_}(52&r,aRD0RwJh;dHS_zackQa>84H9>Sk0&nTd}/z|%IC5CX8?0XVdA6+/{;ohvsCpLMaY7XLizM/COPxxHwy}|lJxkV7Im$N<vYUaSm08r93EmDA&?qQqNh}WTQCr3f_EW?JTl?/jJId{?_.Hn4EdoU3MKI3nV?VARoM@KFsnTtYSGM7tkaBNuPXaPmg&7?3J>Z?{e#,94;EJ#*40M_gN|bu1=_vMy.B_WD0tlE7.+C?vg?07O&$(pOQbxByh2R%#ZxFVVSsLG4zE03NWW02.Rg/*Y#{zDOLEYo@!TO8t}7_bwvtEX!RO7Rt(gg#8.9_RiB8Rdt9YClWVfoQ!wxDk|PvLvCLGf!WUmIbNh|c{QFnPqYihpnBQlbM,HkH#oBRBTOpdq:ZvkSx3NiFK(pdYUW9>euW;tYnJ)XJK_Yf)pRSRuVRoj>6=,(gL$eKpW+ANh5h#;OXdd*<cL*K4;y,v{Qrpt#x!XCocm{u/LI8+C9|pGX5QC}d;?fTO(y+@&cT0KQepoh:DKd,z.47RLHx.k9iQRzY|1hu(7;x?R9RY@2G,#u+}mmM*iQS(is$?y3*>+LPZSBlO!D%Wly{T$o&2ef$t;2}&l_yy5>@ytwdBDI?lCfka:6Q;$Cs+xI#p+HNFLZ=#g$i|dv%a*95YU8PgD=8iUl4qZ><:}Dvj7Vq=1,$n<EyICMOQ7ViYDNF4En+%OyhdrpuX@codb|o{8jr@6vDwdj{P*j<If3SQzPbL_3?FB@!TkQ|coaEnOJ?sifp(E?Bzpzp&Fc3}2c%s,TfDRZw8P)_H7|S6o*B%7yV9&D$ix}dWNjK,MA=.#=.in+f/P9HB.1_y86L2Pr?2<Kl.!Dh?F5yL{.MC56c*w5&uT<CHxw{/t/DSu1OaJ@DUmTx?oQqEx/a4adS8(Sjb5#PlnTte_cuxBBY;2}oco*@2c>A<9mR&mFwV0E!5F?B*91Iogt8sCq1!7p>3>wv!b(%({9<WWX6T%*i.A(2Qs@t@dFj;hQ;nRyHE;7{G<v7vrF}HqnC+O)4d01eN7xhQX0Fk8(Zb&{2K<p>7_UPcJQXzgEf?O$2esHb>.r@GDe_;dcSCKy1,XY)$@y!z;,/enn1N5/V8J)*=Ni_vu{vs|A?W3Fljwt.${bN6GG=2vHpop#|,kb3pW2)u*h_zZW11q&||?4?JXvY9#G_Zs!IWwL*{&xX#a!>DITX)@{Xk?6E:KN<t?:c65&!#u#7;L>.;eW.Sw=S?(VG#6AT.T5q,ILE<wXZQa1;=y)XM5v$I:;7KUQZEy!BA8B<kknA*@8J2lfqZq0@4taS@vM;TEO?8$vnIgIRUe>M?jPS(1XG0&0EN3fSp)H$AUoes!sbD?F{z3(I<D_S|cV%)e7oJ}WPE%UUbXxXzyOoHnt8<Ug$(J|F)l6e;!_aWz5{,iuQ#KK1m2+x$uR9xnw0iIvXW:)uB||zcA4V_?(eJ;1#yD#50q/7<+k{M,%vwu*FJ:/$K_RFV,YU&TafZLXl7!5PMdnn>4m?W*>zC?j;go;#_h.(q|IuGbum>TDi|RXf!q;oNj=3Q3b(oF3*C=VX6N#V=%jx/gw2O,z4Boxa{D,X=6g|(muund.HSXF&8)nJ9W>XPx@KdvpEWLEf)M#6WDr_,P|PT)>!>CWzm+bEffo1hM2XQ.9r@5=kD*JrPCIWM$.|nhlF67h;fFDO/r+}+IEoOxdFQa;JU|{KHeSU5uex5LXK;?,%CR{SmT,sWoaNQmTh4/cNZgTz<.G7/2b#.rC|%#9Pj<hV+j@<cKaq/0qWPK_?f*FkGd=QAiS6HC>A_cOB6$1Dh8nxWQluaEz?uV0hTum6x}IKjCbbaDpX_}__ZU5FaK)@ed04&7eVW9SO!g|=:LE8teANE=#J7=7OG=|JJ)={MXw*WH%NJGaO5e@3z<);1OTf7&ljB?}7rl8$In#ktLI$M=uS?1*c?213sAWKV81jbTJ$pBK1DV/Pam|F#%sOup|xx0)>P1xfzF>L/+RlP{N8xBbeWcaM>a/O*hX:Ls6|Hfpud/;.{tHr0Yu(DADb<t&#j8{w1Mh%1;ME81yEDTkRvEGWRjf9::N5K}7NH7SuB7,7u)>e.F|kxJ=.2x71G:3)Lv_3;gDWYjuxw?a2c5VY0CAJzk5ul/Y08NfK9_>mYo.;#Oxku6kQY1kS:iK8{yg}w{v?Inrbi{%/4=acuOZABUflfwxY}k4CiqY5;e;}H)mh/=c|hDFl:b6IgiZq62y9AeV?TA0;E,f#Zk#${B1<&x.,yKOKjhF6O){C@%d$AjFa*doti:bSSg!#ygq&xZ4aH31<B&1;m&zAvS+n;DpU(&54vSptmx32udw:jb.,6+KGi#*vdBMymQh4PT3rtb{3K@{lJ(fUJ#(xAg5,k2&Y_Y6.!eNu/Y93;/>0m*go4**RyrJgp9v;z&a=kxG)+/9Ej1Y2_bA:pDSCf>LG!(gsf$Inc%mx%0$7m&FepKKLS/;x7)8|1!w1%>NV=JF_>Zh+vDOI;B$UY6r>IWUpp_IFQKg%71|?uJrmsxm3a@4*o" .. ("8U2!|Nfe!=Gd(R?k/olEfkMJAEepE_LGXZKkk(8ChPTO3H<sy)dKDOf+LpRw8/nE52#hKf.GJ|bcP)e3P9&6loYgl/dYeAy:#w4H5u625q>&SrZ!iw1)g9It5M?.zPYPU}xdF}R7EX{R2eD;VwA$>U1V71RnObLC@)J2G,b%qBqryX/X%*BW:=91vlspN{K?wqkefzE2GkDCHBVog=D;hEZ>)|_GY>yhUT:=5Mzip1D$gn3XUSU7#&,ZO<j|sR)?Fb(6a,qMkNFPwMoaD94JsXemU+=iAJt3l;S5m9ROGM7tg<=TM$PJAfX1>J*1lo)l;am{.kfZtB?99feEWTR2M.s>3YkR?<<@M<#fZ)pg1J4.(A#bkEs/=H*MFTwCBB4AK?SemVq6DK28q>4LV9ak0fBMXt&RxgeR$jJ)JK>ZhpXMB0a*T.;tBlj%>b>,N)M}q!g#w;tNhsd9H}<0$j(uA(|>btX7?wm5Zm6KbD6Pna(6<rfUMx6+l,Ws!}0H5}*eN8@.0GE%}%X5c9yHNu9vgm{IHhYUB8;1Slc0/A2Rx9ar&|.8=S%C&rx<IWVZW=olb*c|/yv2_KC100kH.9pIV.igG!Y9)3iNA&lh2/frR>Bt+o*)I1jmKo=d#tKgR;ZlV9YWo?rSF,Nm71&jCn4gTaMA{K)G.EXZL$a$<iX2*d!%n!Czk1SAg,&JOyjKt#5E@Lsiow2}eJQ=&zgQcH!X*qNo?#H:>*{+eQkb<TU6:%5LB5MhX.Z3xn+Z/Rt3Ag$m0B+0QdW+(qowr,rQ}?!ODkch;1$9}!}dTQlq%DO1o%ugLxrXJ51gt0eD?7HX=Eq<(L*72eWdcW6(Jmnzn78Z,uRGFENur/I96{t#m{x8p,I4F>XDDG2JRtMl)38hA4)HP2an4BjaSQ;ZdzYrCT{U/XFwHnEZe(MV+Kq@Y60K;{$&q4{>%gOT#XX+,V&.k6}</j7rGPFAYEdP{v4gSuWV8e5jkHWI0zeRh{=b<3g@&WpzIyNFWU$>>|H1$+yXf/SoxD7UiVYo;/=vb.!3oPLXO=j?U0<nV;<JDJ3WR|sMb8m2i,:Pf;Ik:04b<$S+D,dMBs;N(&_R.glJ#,;)tB_?XJtD7@)!b/E?9>_5P6wt_IkYAmLD(:T5{2oE?3#)(SD&3JH9b,XS8V<)m}vD>O47nudJ!g<6RA{mRyzOaMwymoI:b(<VkH{0J;3s0j+Ta<y;tr&bX7/_}ioQC4.L=|BoTCtfkt:*.S|}rM:,=4=:&>/TI$o2R%VlOV?!PS}3wi)W_SbE2D9B?ykhMU83vW_x(<9p2)%!;&AqA5QzWcCNYZ6!}*}_Je:1(HYx5MObCVvy(Gv>!uqg+_&n$bux}?zaDb|*5,}$/6t1_5rp:,s*Xv;*4neRnWEU_*eo3}j5vY{.#3MT(wuf>|0CQq/e+.VPY!ht8pPOj%!VnO7BLVY/LjtgO3tu<Xv%#,Ia8BO_?RWOw&dZh5X}ZR|Qtrfc{!D*XN84lA6CiGCNcmF#RrnJl8/3Gfb}dT{J{KvqEHl|b_km<r(m4{FKCzbo&?Ah=sT!_Na5)ArwLbSrpemI!Lys8vpbL%!GKBbU=A!tBmnwPGY=XqMrV=Z/>*SQd>82u_D9MQc*prOn@_J1oH9C$HMVch?66:bUu!b+vRVpGQ+@lyJLk>7l;/>6w:LTl#i9hivK#|3H,,z9$OyX>|FU$@7K,M)#nuU;9p4MI5>sf6@5;%nl*ZEE2<TJ}i**r;A+H_3z{jike?f{&)Tc08ZUCIOdeTw7G+UlJ+N7f;}Nouv5psVI(&n6SS}3b1kKAEpdW,B6=@hUNV.&!Iv569GL;i6%GzxB>hEX6OwTN1iY)Tx4yyQe,uk(;s7o_#NS3A@uL>hPhUE%BTyz7Ej&PP.wc#L<aG@Ypl!=7qEUM2?e,y2)oo4TA)wjKEtlJcFrl,k(y:{8465vO3{K*AvGOn!P,V%3TCVK$GK%0<IY3Iu=Kh*ziPi?P5J|VQxf/8A4a/X+d5,bnN#LlEU?OtD?*_FQ/GdUmUCSxuU{B,KMc&?:F&D%}((*)$h6Q3/v#>Vp>/S:yyxywX/>9&2v4P>p1W>e0gflT2i}.=aW)YHUbXN@!O>w>mN2T*R|OzJ+nF?=h8w=&!d7>kLZ(SL*D5<=QV,m|g&y.Z.L@&Q8iQC*r)6AR_n7nCW)&ZIQE1skUQUXAET5kv(M,?Ei.*U6YlGiCkLBgco&jGK=*R=_.IfQR|tF3F0C(LMu+JHVPPH0bj6.OF{i:?R(&dLrOJS(hXB}+6<9dy0KuyxCn21<MvTXs(UHkd4%4@DY90=Tk9FKkmN!Y48eNz88jH=x6AE,&#Ft|H>/v9rSaM6V>4c:RxXA>JySo=o8N7YUfU>NyLPSR<MzQp}?y$.nM(|E83473vU+b!A.D7uqo@kLqx5O1Fs/O;cRhXj#A{3+it3=2.KK6Ja5NEj|24bt?1wraX(exvR>PI:+VJ582z:o20XQzR2P3HxEffA+Yi(Sxmcsknmrv!:5uBv7<t22GT8RcJP}@N!5k)S4M()m/U?#;gp%<S:J)=wR*2TURMf.pg!2QmX9XFSSd{u/6kdvn:05@p#%h@nmFbx,B:+HI;ibLeFcU{Hu7qsxF$o.{CNoOd>?F2+k*S0)q<BiUfrHB5(q$4NL#nP|4gD)v9F0vo,d1HcK;VgW4Wt)zZ/I/d,kJ7u(JujP{S}zb6j$MS37EOpN?%aJGP;P#a<R3nFLdL1MacHgz1&UoLKJAM}s!Q6GlF9;P0+.fp;;Mzy8NPhDrcOx(#1VZy|rd%0s>Z?.Jy!=y>AF3_Wb,eK9>4<1*PYfT|>XfqmU!p%)}E+enPzT_Tj=LI*$*&ewm;GbftA:EYHIxBHI_y$AUpk/O=;}bAq(VqyQ+,qCk<Wbw.Aoh!vQ9(eCu0{;62bMh.%O;HE$SKD0!.jN0K#bDp|)Yh%U95QhFO%2P)G,Lc,aIE@@X>G*$>cGhu0DM,XacWK1<XvqcqjVrpS(S)fx>f.#<L)mT&+fnK)Lw5{De41k2$Vt}x96>#j#IzLSiX#<Sih?9b&aG@,D?xKExNp$t)X}327,NQ}_4iTYQFr=mSINwKvGTC:Kj):VbGtf&;k61.gb6}YE7jGaTPO}g1N}dS470fJA!dU2?|?/Nm1vR6c)s+$aae0??Iu:1zbTdCYRPmfC}esRM04ELj&LwU,bLS2fD)T+QT.fgo/JkdQ/gYys;=nS<<(2@c?yk@py3w1iQ<%HIo54LY*R;dm#H(Sk%CxWa*6pqe7MhMzj)NhXCzFnqksc=,=|UILo!OFKikN!q;DNy=h{ubtKfz(|*d=:rz_)uj,_gjV2P;>ZueC=T)KWdAeWRvpGzO3/yba.,S=rj!B)!G+BdbfZ>A4b2{URTri|QZ9<$?.MG)QTwh7}!RV6n(RC_%hPI4y_N!vkoou3=xA)jbApm=3U{$qVf;@C<:!P)Fy;%ksdOAvTLTvYJQ651!%dAV<z>++&Q{CCX;jpo*wl@n4E|bqUA.mP)Az2sj)sofXY)?OU>I@;dJ}>jNXG,@2bS>42YPqjWWBREVd<<&hNgBQt*}>C<NFYR&/U:S8VdAi=*Ilh(ynoO8Uk4|&r<IqTX;Wv|l8Y2C*_cQtlxb=Vm_dHN6G>i;IV8.!lFcFygDW$kMvx/5>=tiV<KFKVTTOOuYSBY=:{zRhuZ46vh#R{LhD@r$7l/0x&p?Nb=R_XVT7NICNo_>/l6rOpR<y<K}nBmc+MUK_3mvWKw<blsPX1kc;XhD).NF$,/OEA2z:;&G!Ft/CR>uynPO&+K9AZoMizXvm7gP/TtT9IIlKuN}xgSXMEukPwl4<|uUdOXRe<|OtEF+L3xgbaywM&WGM#$%)7IO.YOfJLVrTf8%0e#yzhc<5a}F@Q!i{Mu{(itj4.T|muR9nh;r9h5tI>e!Tp$&/drEy7wMqM)kXE4;TK=3DdQhfsc2wRmsXJfYI3u(FQ*q>h51>g%9q5(yEQ1EFBtO<rdh)q5(JvRmEFNGj(Y+YKrrz9{2T8h6=!E:(L#PR1t/?i=e7g5,iq|e#We&|Vr}0ft.y5iX?p{S$JFU.IIykNeb_$/4N=},)7|G>wQ/@q&.cmt*1c" .. "1m/%x0jQ95N}/T5?0Ya:B%x_u{x19+WPNyB$0/CV+(vsZ9oR5A?,<b8a)p1sb5?xfDkyT@Q5nCT,QLgY@jl26zPb2Ji,VP/n=gxQblsQwU#dp;KWsY>+$t2&RYOA<mBJ72O;8c5>4ksGW7)rJ0nNF&Kro!BK6?)oD2UL12_%)@;w#.9)%zIR%TmG>kUfP:t)%Nn1#AOU;qat@|Pm2rc(ufW6uZYVfOlS2}6GQOrdE{LzgerRq3tI<c(3.>FTy?0%#sN=/L%XR%K>ZAv{<:/+eY}x+)v.yozOH*2NMGGvrY7Z34S*xpeJLbHP#Y=|u5I8KVQRK3ELX;>RX_0L|(:>/cq:F}X3_$RXx9CrKVjPu+OVW<Jy:H@ChlG5ft+mVl2(.gV2cID*{JRwC5?U(vG&QlSnJ/iZ@FH<3+zayYH5_#noI>Sb<cZSets+0<6ZIZ<8h&m=kuPLP5KXiBz&noh3e#qCJXc)nGo+L6g$+7M|Ee9@chFKTBVshdrgh,s7X7?)#HkvqM7#ay{Cb!KHg=%,<_oj<2sNz%VRwwb_B>%r3UOkQqbb4CumpJcB(wx@_)+Ci&c_grLb_9ZB;?8%jT{0|){_OI,Q49Gw6y5Pm.sHNH}Hol3R9upACB6l%i@JEhzN#NJ$+4K@V@oLLv@0F#VG}(knEK#(Rb|#GAL@l/+5/Bt}lLKE=2X4?8K7LevBn7B.},7u#>W4ds@e8<iE7FGpmL@A+1oG&UgmUh.<9l+i3JsDRPpew$Eflt_D%:Enr0%/&H+mwx&B")))
    ovt[1] = {["SlM"] = HyZ(200, HyZ(200, HyZ(172, 10338937))), ["SOo"] = true, ["Ioy"] = HyZ(7, HyZ(7, HyZ(88, 5847546))), ["RIG"] = HyZ(104, 11851097), ["gVJ"] = HyZ(50, 8829019), ["rml"] = {}, ["yL9"] = true, ["IPB"] = HyZ(189, HyZ(189, 7358715)), ["bRj"] = (function()
  local LXh = {}
  LXh[1] = HyZ(37, HyZ(37, HyZ(65, 3759224)))
  LXh[2] = HyZ(66, HyZ(66, 2288653))
  LXh[3] = HyZ(24, HyZ(24, 777646))
  LXh[4] = HyZ(120, HyZ(195, 16084419))
  LXh[5] = HyZ(100, HyZ(237, 14573463))
  LXh[6] = HyZ(228, HyZ(221, 12166875))
  LXh[7] = HyZ(252, HyZ(252, 10655896))
  LXh[8] = HyZ(224, HyZ(224, 9185353))
  LXh[9] = HyZ(36, 7674311)
  return LXh
end)()}
    ovt[2] = {["wXU"] = {}, ["Ioy"] = HyZ(87, HyZ(97, 5847451)), ["eaA"] = HyZ(236, HyZ(236, 26684)), ["bRj"] = (function()
  local w8z = {}
  return w8z
end)(), ["SlM"] = HyZ(126, HyZ(126, 10339928)), ["IPB"] = HyZ(228, HyZ(228, HyZ(97, 7358640))), ["RIG"] = HyZ(111, HyZ(57, 11850111)), ["eAq"] = HyZ(62, HyZ(62, HyZ(222, 28))), ["gVJ"] = HyZ(148, 8829180)}
    ovt[3] = {["Vk0"] = {32, 117, 115}, ["SlM"] = HyZ(79, HyZ(79, 10340023)), ["Zm9"] = {61, 163}, ["ut3"] = HyZ(15, HyZ(15, HyZ(215, 31026))), ["RIG"] = HyZ(230, HyZ(230, 11850140)), ["zsE"] = HyZ(24, HyZ(24, 94)), ["HiW"] = false, ["bRj"] = (function()
  local duu = {}
  return duu
end)(), ["Ioy"] = HyZ(82, HyZ(75, 5847529)), ["IPB"] = HyZ(121, HyZ(161, 7358711)), ["gVJ"] = HyZ(86, 8828989), ["gQc"] = {220, 40, 145}}
    ovt[4] = {["iit"] = true, ["IPB"] = HyZ(205, HyZ(205, HyZ(50, 7358633))), ["SlM"] = HyZ(210, HyZ(95, 10339885)), ["Ns8"] = {92, 157}, ["bRj"] = (function()
  local aE8 = {}
  return aE8
end)(), ["gVJ"] = HyZ(13, HyZ(13, 8829034)), ["R1L"] = {}, ["RIG"] = HyZ(188, HyZ(59, 11849873)), ["Ioy"] = HyZ(132, HyZ(132, 5847457))}
    ovt[5] = {["IPB"] = HyZ(142, HyZ(208, 7358639)), ["nkB"] = HyZ(173, HyZ(173, 20283)), ["mx1"] = false, ["gVJ"] = HyZ(197, HyZ(197, HyZ(12, 8829025))), ["SlM"] = HyZ(125, HyZ(230, 10339881)), ["Ioy"] = HyZ(104, HyZ(194, 5847390)), ["bRj"] = (function()
  local R1l = {}
  R1l[1] = HyZ(72, HyZ(43, 3759198))
  return R1l
end)(), ["RIG"] = HyZ(86, 11849971), ["Wyf"] = false}
    ovt[6] = {["Rb6"] = {188, 32, 38}, ["gVJ"] = HyZ(44, 8828992), ["ntr"] = HyZ(126, HyZ(126, 31762)), ["d9I"] = {53, 242}, ["IPB"] = HyZ(250, HyZ(250, HyZ(213, 7358490))), ["Ioy"] = HyZ(40, HyZ(40, 5847303)), ["SlM"] = HyZ(57, HyZ(57, 10338854)), ["bRj"] = (function()
  local k0h = {}
  return k0h
end)(), ["SPp"] = {72}, ["RIG"] = HyZ(190, HyZ(11, 11850647)), ["N0B"] = HyZ(55, 47073)}
    ovt[7] = {["bRj"] = (function()
  local nug = {}
  nug[1] = HyZ(245, HyZ(245, HyZ(177, 3759234)))
  return nug
end)(), ["SlM"] = HyZ(198, HyZ(198, HyZ(186, 10339848))), ["gVJ"] = HyZ(6, HyZ(27, 8829042)), ["RIG"] = HyZ(197, HyZ(197, 11853775)), ["IPB"] = HyZ(75, HyZ(75, HyZ(176, 7358613))), ["Ioy"] = HyZ(190, 5847485), ["QwN"] = {11}, ["oq4"] = {131, 137}, ["dcA"] = true}
    ovt[8] = {["AGe"] = true, ["gVJ"] = HyZ(243, HyZ(243, 8829038)), ["Ioy"] = HyZ(210, HyZ(15, 5847435)), ["AzT"] = HyZ(80, HyZ(80, 58991)), ["GgC"] = HyZ(219, 250), ["mDL"] = {131}, ["bRj"] = (function()
  local rrM = {}
  rrM[1] = HyZ(45, HyZ(45, 3759154))
  rrM[2] = HyZ(191, HyZ(191, HyZ(12, 2288648)))
  rrM[3] = HyZ(138, HyZ(126, 777557))
  rrM[4] = HyZ(196, HyZ(76, 16084473))
  rrM[5] = HyZ(48, HyZ(48, 14573332))
  return rrM
end)(), ["SlM"] = HyZ(110, 10339744), ["IPB"] = HyZ(34, HyZ(34, 7358467)), ["RIG"] = HyZ(123, HyZ(123, 11853388)), ["udu"] = true}
    ovt[9] = {["OMd"] = HyZ(129, HyZ(129, HyZ(109, 250))), ["Ioy"] = HyZ(104, HyZ(104, HyZ(217, 5847360))), ["zZ9"] = HyZ(2, 35729), ["LLY"] = HyZ(241, HyZ(241, 15455)), ["hbJ"] = HyZ(106, HyZ(106, 54457)), ["UGD"] = HyZ(196, HyZ(196, HyZ(53, 11375))), ["bRj"] = (function()
  local ALE = {}
  return ALE
end)(), ["IPB"] = HyZ(129, HyZ(71, 7358623)), ["yt6"] = HyZ(180, HyZ(180, HyZ(95, 7))), ["gVJ"] = HyZ(174, HyZ(174, 8829025)), ["RIG"] = HyZ(254, HyZ(238, 11852705)), ["SlM"] = HyZ(149, HyZ(149, 10340076))}
    ovt[10] = {["GzN"] = true, ["RIG"] = HyZ(22, HyZ(22, 11852688)), ["SlM"] = HyZ(20, 10340090), ["bRj"] = (function()
  local Tzu = {}
  return Tzu
end)(), ["gVJ"] = HyZ(31, 8829055), ["IPB"] = HyZ(4, HyZ(4, HyZ(243, 7358532))), ["Ioy"] = HyZ(47, 5847299), ["ZxN"] = true}
    ovt[11] = {["peR"] = HyZ(211, 2), ["RIG"] = HyZ(24, HyZ(24, HyZ(248, 11852557))), ["SlM"] = HyZ(152, HyZ(152, 10339966)), ["bRj"] = (function()
  local AyW = {}
  return AyW
end)(), ["IPB"] = HyZ(102, HyZ(102, HyZ(137, 7358468))), ["Ioy"] = HyZ(135, 5847544), ["oML"] = HyZ(34, 2091), ["gVJ"] = HyZ(59, HyZ(59, HyZ(235, 8829064)))}
    ovt[12] = {["IPB"] = HyZ(245, HyZ(75, 7358549)), ["SlM"] = HyZ(181, HyZ(127, 10339876)), ["RIG"] = HyZ(87, HyZ(87, HyZ(14, 11852360))), ["bRj"] = (function()
  local RLv = {}
  return RLv
end)(), ["gVJ"] = HyZ(114, HyZ(29, 8828941)), ["Rep"] = HyZ(44, HyZ(182, 43078)), ["Ioy"] = HyZ(117, 5847311), ["Dxf"] = {}}
    ovt[13] = {["tuF"] = {}, ["Ioy"] = HyZ(116, HyZ(116, 5847437)), ["bRj"] = (function()
  local HTH = {}
  return HTH
end)(), ["IPB"] = HyZ(122, HyZ(252, 7358535)), ["UFS"] = {114, 210}, ["SlM"] = HyZ(186, HyZ(186, HyZ(145, 10339906))), ["gVJ"] = HyZ(249, 8829084), ["RIG"] = HyZ(177, HyZ(177, 11852459)), ["zZq"] = false, ["KH9"] = HyZ(89, 62847), ["ITF"] = HyZ(69, 44205), ["Y8p"] = HyZ(227, HyZ(227, 21395))}
    ovt[14] = {["Afi"] = false, ["BXB"] = {191, 218, 154}, ["Ioy"] = HyZ(34, HyZ(169, 5847387)), ["IPB"] = HyZ(77, HyZ(77, HyZ(148, 7358603))), ["RWw"] = HyZ(59, HyZ(250, 47621)), ["KGs"] = true, ["bRj"] = (function()
  local XWq = {}
  XWq[1] = HyZ(163, HyZ(68, 3759315))
  return XWq
end)(), ["RIG"] = HyZ(24, 11852433), ["gVJ"] = HyZ(108, HyZ(179, 8829115)), ["SlM"] = HyZ(144, HyZ(10, 10339880))}
    ovt[15] = {["RIG"] = HyZ(213, HyZ(213, HyZ(245, 11847155))), ["IPB"] = HyZ(21, HyZ(233, 7358601)), ["bRj"] = (function()
  local wkx = {}
  return wkx
end)(), ["SlM"] = HyZ(199, HyZ(199, 10339136)), ["Ioy"] = HyZ(47, HyZ(186, 5847542)), ["gVJ"] = HyZ(183, HyZ(28, 8829132)), ["EQO"] = HyZ(156, HyZ(156, HyZ(206, 49722))), ["HUH"] = HyZ(135, 81), ["yEw"] = HyZ(175, 166)}
    ovt[16] = {["SlM"] = HyZ(244, HyZ(244, HyZ(16, 10340000))), ["Ioy"] = HyZ(50, HyZ(50, 5847508)), ["gVJ"] = HyZ(189, HyZ(189, 8829030)), ["Hr7"] = HyZ(171, HyZ(171, 12485)), ["GZy"] = HyZ(28, HyZ(28, HyZ(58, 14097))), ["IPB"] = HyZ(141, HyZ(141, 7358689)), ["RIG"] = HyZ(70, HyZ(90, 11845865)), ["bRj"] = (function()
  local M7J = {}
  M7J[1] = HyZ(204, HyZ(204, HyZ(163, 3759241)))
  return M7J
end)()}
    ovt[17] = {["lNN"] = false, ["IPB"] = HyZ(62, HyZ(62, HyZ(214, 7358697))), ["Ioy"] = HyZ(60, HyZ(60, HyZ(124, 5847396))), ["Wn7"] = {79, 111, 243}, ["B3D"] = true, ["gVJ"] = HyZ(178, HyZ(178, HyZ(134, 8829183))), ["SlM"] = HyZ(237, HyZ(12, 10339547)), ["bRj"] = (function()
  local zv3 = {}
  return zv3
end)(), ["RIG"] = HyZ(22, HyZ(22, 11846512))}
    ovt[18] = {["gVJ"] = HyZ(207, HyZ(207, 8829048)), ["SlM"] = HyZ(146, HyZ(146, HyZ(6, 10340022))), ["Pw1"] = HyZ(164, HyZ(164, HyZ(16, 54467))), ["IPB"] = HyZ(55, HyZ(55, 7358485)), ["vat"] = false, ["Ioy"] = HyZ(24, HyZ(24, 5847395)), ["RIG"] = HyZ(126, HyZ(126, 11848713)), ["LK6"] = {72}, ["bRj"] = (function()
  local byw = {}
  byw[1] = HyZ(20, HyZ(20, 3759144))
  return byw
end)(), ["HBj"] = {98, 212}, ["vpS"] = {95}, ["ya2"] = HyZ(3, 164)}
    ovt[19] = {["IPB"] = HyZ(205, HyZ(193, 7358591)), ["z3A"] = true, ["Ioy"] = HyZ(153, HyZ(153, 5847478)), ["bRj"] = (function()
  local nmB = {}
  return nmB
end)(), ["Ony"] = true, ["svO"] = HyZ(12, HyZ(12, 234)), ["gVJ"] = HyZ(11, 8829040), ["SlM"] = HyZ(136, HyZ(136, 10339893)), ["RIG"] = HyZ(25, HyZ(25, 11848836))}
    ovt[20] = {["leM"] = HyZ(55, HyZ(55, HyZ(223, 232))), ["SlM"] = HyZ(117, HyZ(117, 10340023)), ["k56"] = HyZ(61, HyZ(61, HyZ(68, 227))), ["TrJ"] = HyZ(149, HyZ(149, 79)), ["IPB"] = HyZ(134, HyZ(52, 7358715)), ["bRj"] = (function()
  local WTZ = {}
  return WTZ
end)(), ["gVJ"] = HyZ(2, HyZ(2, HyZ(255, 8829061))), ["Ioy"] = HyZ(224, HyZ(252, 5847525)), ["RIG"] = HyZ(107, HyZ(126, 11849609))}
    setmetatable(ovt, {["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end})
    local rxn = "9\000\000dC\000Xf`w\001\n\000<\150\000&\133A\000\000\000/\000+\142x\146:}\000IqF\000O\000T,l\000\000~\024\132.\000\148W\000hnR\131\000\000)Y\027|\128\000\000\000\000$\000\000j0{\000G\153\023;\000\000'\000\136\000]\000\000\000\000\020\000\019\000i\028b\000\127H\000Q2y\000\000\000%\022\000=E\000\000o\006\0006\000\154S\140\017c-\149\t\000z\000#\000@\1527\000\000\000\021\000\000\000\011\003\000\018\000\000\145\151\147ps\rV\026\000\014\007P\000K\000\000\138\030m\130*\141\144\008u\000\000^\000\000?[t\000\002\000\000Be!\004\000\000 \1345\139\000\000\000\000\\\"\000Z\000U>\000\005\0001(\135\000\000\000\000LM\000\000_D\012k\000\000\129\000\025\000\031aN\0298\000\000\000\000\000\0003g\0004\000v\000\016\000\015\143\000r\000\000\000J\137"
    return {CQR, CuO, ihD, G1P, ovt, AgW, K5b, iNg, Kkh, RYk, o9O, rxn, nil, 179, 6995, 7174, 6951, 1, 16, 16, 239974, 592444, 358801, 926828, 3, 0, 2, 20}
  end
  local function cpR(CQR, CuO, ihD, G1P, ovt, AgW, K5b, iNg, Kkh, RYk, o9O, rxn, fFd, sfx, yKf, zsj, XHO, FpK, u0o, csW, OiI, ife, EQf, bXL, sMM, OmI, LgT, Tqx)
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    local zLz = function(s, alpha, _RdpSBO, _odrlBLH)
  local _ZWGLl = {}
  local _lftrkMLXO = 0
  for _, cp in utf8["codes"](alpha) do
    _lftrkMLXO = (_lftrkMLXO + 1)
    _ZWGLl[cp] = (_lftrkMLXO - 1)
  end
  local _ofmhjyM = {}
  local _izYSv = 0
  for _, cp in utf8["codes"](s) do
    _izYSv = (_izYSv + 1)
    _ofmhjyM[_izYSv] = cp
  end
  local _wveCXR = buffer["create"](_izYSv)
  local _gFEGGdm = 0
  local _rYugkt = 1
  while (_rYugkt <= _izYSv) do
    local _NvWlCjAv = ((_izYSv - _rYugkt) + 1)
    if (_NvWlCjAv > 5) then
      _NvWlCjAv = 5
    end
    if (_NvWlCjAv < 2) then
      break
    end
    local _MGQUbBE = 0
    for _IoWPUqtA = 0, (_NvWlCjAv - 1) do
      _MGQUbBE = ((_MGQUbBE * 85) + _ZWGLl[_ofmhjyM[(_rYugkt + _IoWPUqtA)]])
    end
    for _IoWPUqtA = _NvWlCjAv, 4 do
      _MGQUbBE = ((_MGQUbBE * 85) + 84)
    end
    local _QgrZic = (_NvWlCjAv - 1)
    if (_QgrZic >= 1) then
      _gFEGGdm = (_gFEGGdm + 1)
      local _SFsBkoFC = (math["floor"]((_MGQUbBE / (bit32["bxor"](16837315, 60099)))) % 256)
      buffer["writeu8"](_wveCXR, (_gFEGGdm - 1), bit32["bxor"](_SFsBkoFC, (((_RdpSBO + (((_gFEGGdm - 1)) * _odrlBLH))) % 256)))
    end
    if (_QgrZic >= 2) then
      _gFEGGdm = (_gFEGGdm + 1)
      local _SFsBkoFC = (math["floor"]((_MGQUbBE / 65536)) % 256)
      buffer["writeu8"](_wveCXR, (_gFEGGdm - 1), bit32["bxor"](_SFsBkoFC, (((_RdpSBO + (((_gFEGGdm - 1)) * _odrlBLH))) % 256)))
    end
    if (_QgrZic >= 3) then
      _gFEGGdm = (_gFEGGdm + 1)
      local _SFsBkoFC = (math["floor"]((_MGQUbBE / 256)) % 256)
      buffer["writeu8"](_wveCXR, (_gFEGGdm - 1), bit32["bxor"](_SFsBkoFC, (((_RdpSBO + (((_gFEGGdm - 1)) * _odrlBLH))) % 256)))
    end
    if (_QgrZic >= 4) then
      _gFEGGdm = (_gFEGGdm + 1)
      local _SFsBkoFC = (_MGQUbBE % 256)
      buffer["writeu8"](_wveCXR, (_gFEGGdm - 1), bit32["bxor"](_SFsBkoFC, (((_RdpSBO + (((_gFEGGdm - 1)) * _odrlBLH))) % 256)))
    end
    _rYugkt = (_rYugkt + 5)
  end
  return buffer["readstring"](_wveCXR, 0, _gFEGGdm)
end
    local AQ1 = function(_mhIebRtZ, _JybBOcW)
  local _oTDAYdctB = {["_mhIebRtZ"] = _mhIebRtZ, ["_JybBOcW"] = _JybBOcW, ["_VwPws"] = 0, ["_tIbzC"] = 0, ["_kSsqs"] = 4294967295}
  return _oTDAYdctB
end
    local nj1 = function(_AgaMjS)
  local _SFsBkoFC
  if (_AgaMjS["_VwPws"] < _AgaMjS["_JybBOcW"]) then
    _SFsBkoFC = buffer["readu8"](_AgaMjS["_mhIebRtZ"], _AgaMjS["_VwPws"])
  else
    _SFsBkoFC = 0
  end
  _AgaMjS["_VwPws"] = (_AgaMjS["_VwPws"] + 1)
  return _SFsBkoFC
end
    local DRZ = function(_AgaMjS)
  if (_AgaMjS["_kSsqs"] < (bit32["bxor"](16842510, 65294))) then
    _AgaMjS["_kSsqs"] = bit32["lshift"](_AgaMjS["_kSsqs"], 8)
    _AgaMjS["_tIbzC"] = bit32["bor"](bit32["lshift"](_AgaMjS["_tIbzC"], 8), nj1(_AgaMjS))
  end
end
    local d5W = function(_AgaMjS, probs, _lftrkMLXO)
  local _VwPws = probs[_lftrkMLXO]
  local _ySoOtQC = (bit32["rshift"](_AgaMjS["_kSsqs"], 11) * _VwPws)
  local _PrwZiDwc
  if (_AgaMjS["_tIbzC"] < _ySoOtQC) then
    _AgaMjS["_kSsqs"] = _ySoOtQC
    probs[_lftrkMLXO] = (_VwPws + bit32["rshift"]((2048 - _VwPws), 5))
    _PrwZiDwc = 0
  else
    _AgaMjS["_kSsqs"] = (_AgaMjS["_kSsqs"] - _ySoOtQC)
    _AgaMjS["_tIbzC"] = (_AgaMjS["_tIbzC"] - _ySoOtQC)
    probs[_lftrkMLXO] = (_VwPws - bit32["rshift"](_VwPws, 5))
    _PrwZiDwc = 1
  end
  DRZ(_AgaMjS)
  return _PrwZiDwc
end
    local Rua = function(_AgaMjS, nbits)
  local _OkMMHspu = 0
  for _ = 1, nbits do
    _AgaMjS["_kSsqs"] = bit32["rshift"](_AgaMjS["_kSsqs"], 1)
    local _iEQQpyK
    if (_AgaMjS["_tIbzC"] >= _AgaMjS["_kSsqs"]) then
      _AgaMjS["_tIbzC"] = (_AgaMjS["_tIbzC"] - _AgaMjS["_kSsqs"])
      _iEQQpyK = 1
    else
      _iEQQpyK = 0
    end
    _OkMMHspu = ((_OkMMHspu * 2) + _iEQQpyK)
    DRZ(_AgaMjS)
  end
  return _OkMMHspu
end
    local CWu = function(_AgaMjS, probs, _SahiK, nbits)
  local _xdDygK = 1
  for _ = 1, nbits do
    _xdDygK = ((_xdDygK * 2) + d5W(_AgaMjS, probs, (_SahiK + _xdDygK)))
  end
  return (_xdDygK - bit32["lshift"](1, nbits))
end
    local MFh = function(_AgaMjS, probs, _SahiK, nbits)
  local _xdDygK = 1
  local _OkMMHspu = 0
  for _lftrkMLXO = 0, (nbits - 1) do
    local _SFsBkoFC = d5W(_AgaMjS, probs, (_SahiK + _xdDygK))
    _xdDygK = ((_xdDygK * 2) + _SFsBkoFC)
    _OkMMHspu = (_OkMMHspu + bit32["lshift"](_SFsBkoFC, _lftrkMLXO))
  end
  return _OkMMHspu
end
    local yDN = function(_DNTmlvm, _GDtQozHgN, _BvcdNZU, _WdyZjV, _qHoOYSjQj)
  local Q1k = (bit32["bxor"](11194, 12218))
  local hmH = (bit32["bxor"](35135, 35391))
  local _xGgXD = buffer["fromstring"](_DNTmlvm)
  local _sHXdrAM = (#_DNTmlvm)
  local _AgaMjS = AQ1(_xGgXD, _sHXdrAM)
  nj1(_AgaMjS)
  for _ = 1, 4 do
    _AgaMjS["_tIbzC"] = bit32["bor"](bit32["lshift"](_AgaMjS["_tIbzC"], 8), nj1(_AgaMjS))
  end
  local _gSpAwp = bit32["lshift"](1, _qHoOYSjQj)
  local _fcZHbL = (_gSpAwp - 1)
  local _wJfhT = (bit32["lshift"](1, _WdyZjV) - 1)
  local _YqZQPE, _SzuRNKcS = {}, {}
  for s = 0, 11 do
    _YqZQPE[s] = {}
    _SzuRNKcS[s] = {}
    for _VwPws = 0, (_gSpAwp - 1) do
      _YqZQPE[s][_VwPws] = Q1k
      _SzuRNKcS[s][_VwPws] = Q1k
    end
  end
  local _YZsnILMm, _dwbNe, _hQcvDzqJ, _qmVDdgSs = {}, {}, {}, {}
  for s = 0, 11 do
    _YZsnILMm[s] = Q1k
    _dwbNe[s] = Q1k
    _hQcvDzqJ[s] = Q1k
    _qmVDdgSs[s] = Q1k
  end
  local _BSECNfZ = {}
  for _lftrkMLXO = 0, 3 do
    _BSECNfZ[_lftrkMLXO] = {}
    for _IoWPUqtA = 0, 64 do
      _BSECNfZ[_lftrkMLXO][_IoWPUqtA] = Q1k
    end
  end
  local _xisUcQJX = {}
  for _lftrkMLXO = 0, 114 do
    _xisUcQJX[_lftrkMLXO] = Q1k
  end
  local _UCOUrG = {}
  for _lftrkMLXO = 0, 16 do
    _UCOUrG[_lftrkMLXO] = Q1k
  end
  local function newLenDec()
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    local _MfGQB = {["choice"] = {Q1k, Q1k}, ["low"] = {}, ["mid"] = {}, ["high"] = {}}
    for _VwPws = 0, (_gSpAwp - 1) do
      _MfGQB["low"][_VwPws] = {}
      _MfGQB["mid"][_VwPws] = {}
      for _lftrkMLXO = 0, 8 do
        _MfGQB["low"][_VwPws][_lftrkMLXO] = Q1k
        _MfGQB["mid"][_VwPws][_lftrkMLXO] = Q1k
      end
    end
    for _lftrkMLXO = 0, 256 do
      _MfGQB["high"][_lftrkMLXO] = Q1k
    end
    return _MfGQB
  end
  local function decodeLen(_MfGQB, _GPlgFDKi)
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    if (d5W(_AgaMjS, _MfGQB["choice"], 1) == 0) then
      return CWu(_AgaMjS, _MfGQB["low"][_GPlgFDKi], 0, 3)
    end
    if (d5W(_AgaMjS, _MfGQB["choice"], 2) == 0) then
      return (8 + CWu(_AgaMjS, _MfGQB["mid"][_GPlgFDKi], 0, 3))
    end
    return (16 + CWu(_AgaMjS, _MfGQB["high"], 0, 8))
  end
  local _HttXGdT = newLenDec()
  local _feZOBhyr = newLenDec()
  local _obBYQsT = {}
  local _opWqw = bit32["lshift"](hmH, (_BvcdNZU + _WdyZjV))
  for _lftrkMLXO = 0, _opWqw do
    _obBYQsT[_lftrkMLXO] = Q1k
  end
  local _MaKXvlCY = 0
  local _ufEal, _PVTMXRxX, _PQIDIuYW, _rZGIaVf = 0, 0, 0, 0
  local _wveCXR = buffer["create"]((((_GDtQozHgN > 0) and _GDtQozHgN) or 1))
  local _BWnpIoRoo = 0
  while (_BWnpIoRoo < _GDtQozHgN) do
    local _GPlgFDKi = (_BWnpIoRoo % _gSpAwp)
    if (d5W(_AgaMjS, _YqZQPE[_MaKXvlCY], _GPlgFDKi) == 0) then
      local _MPMaATPp = 0
      if (_BWnpIoRoo > 0) then
        _MPMaATPp = buffer["readu8"](_wveCXR, (_BWnpIoRoo - 1))
      end
      local _lvtuUJ = (bit32["lshift"](bit32["band"](_BWnpIoRoo, _wJfhT), _BvcdNZU) + bit32["rshift"](_MPMaATPp, (8 - _BvcdNZU)))
      local _SahiK = (_lvtuUJ * hmH)
      local _xdDygK = 1
      if (_MaKXvlCY < 7) then
        while (_xdDygK < 256) do
          _xdDygK = ((_xdDygK * 2) + d5W(_AgaMjS, _obBYQsT, (_SahiK + _xdDygK)))
        end
      else
        local _hgQhs = buffer["readu8"](_wveCXR, ((_BWnpIoRoo - _ufEal) - 1))
        while (_xdDygK < 256) do
          _hgQhs = bit32["band"]((_hgQhs * 2), 511)
          local _FNzQNsfn = bit32["band"](bit32["rshift"](_hgQhs, 8), 1)
          local _SFsBkoFC = d5W(_AgaMjS, _obBYQsT, ((_SahiK + bit32["lshift"]((1 + _FNzQNsfn), 8)) + _xdDygK))
          _xdDygK = ((_xdDygK * 2) + _SFsBkoFC)
          if (_FNzQNsfn ~= _SFsBkoFC) then
            while (_xdDygK < 256) do
              _xdDygK = ((_xdDygK * 2) + d5W(_AgaMjS, _obBYQsT, (_SahiK + _xdDygK)))
            end
            break
          end
        end
      end
      buffer["writeu8"](_wveCXR, _BWnpIoRoo, (_xdDygK % 256))
      _BWnpIoRoo = (_BWnpIoRoo + 1)
      if (_MaKXvlCY < 4) then
        _MaKXvlCY = 0
      elseif (_MaKXvlCY < 10) then
        _MaKXvlCY = (_MaKXvlCY - 3)
      else
        _MaKXvlCY = (_MaKXvlCY - 6)
      end
    else
      local _EBCyNAoq
      if (d5W(_AgaMjS, _YZsnILMm, _MaKXvlCY) == 1) then
        if (d5W(_AgaMjS, _dwbNe, _MaKXvlCY) == 0) then
          if (d5W(_AgaMjS, _SzuRNKcS[_MaKXvlCY], _GPlgFDKi) == 0) then
            _MaKXvlCY = ((((_MaKXvlCY < 7)) and 9) or 11)
            buffer["writeu8"](_wveCXR, _BWnpIoRoo, buffer["readu8"](_wveCXR, ((_BWnpIoRoo - _ufEal) - 1)))
            _BWnpIoRoo = (_BWnpIoRoo + 1)
            _EBCyNAoq = (-1)
          end
        else
          local _BXbBgvsn
          if (d5W(_AgaMjS, _hQcvDzqJ, _MaKXvlCY) == 0) then
            _BXbBgvsn = _PVTMXRxX
          else
            if (d5W(_AgaMjS, _qmVDdgSs, _MaKXvlCY) == 0) then
              _BXbBgvsn = _PQIDIuYW
            else
              _BXbBgvsn = _rZGIaVf
              _rZGIaVf = _PQIDIuYW
            end
            _PQIDIuYW = _PVTMXRxX
          end
          _PVTMXRxX = _ufEal
          _ufEal = _BXbBgvsn
        end
        if (_EBCyNAoq ~= (-1)) then
          _EBCyNAoq = (decodeLen(_feZOBhyr, _GPlgFDKi) + 2)
          _MaKXvlCY = ((((_MaKXvlCY < 7)) and 8) or 11)
        end
      else
        _rZGIaVf, _PQIDIuYW, _PVTMXRxX = _PQIDIuYW, _PVTMXRxX, _ufEal
        _EBCyNAoq = (decodeLen(_HttXGdT, _GPlgFDKi) + 2)
        _MaKXvlCY = ((((_MaKXvlCY < 7)) and 7) or 10)
        local _hVojoLSCk = (_EBCyNAoq - 2)
        if (_hVojoLSCk > 3) then
          _hVojoLSCk = 3
        end
        local _HZalkej = CWu(_AgaMjS, _BSECNfZ[_hVojoLSCk], 0, 6)
        if (_HZalkej < 4) then
          _ufEal = _HZalkej
        else
          local _qIIkprmT = (bit32["rshift"](_HZalkej, 1) - 1)
          _ufEal = bit32["lshift"](bit32["bor"](2, bit32["band"](_HZalkej, 1)), _qIIkprmT)
          if (_HZalkej < 14) then
            _ufEal = (_ufEal + MFh(_AgaMjS, _xisUcQJX, (_ufEal - _HZalkej), _qIIkprmT))
          else
            _ufEal = (_ufEal + bit32["lshift"](Rua(_AgaMjS, (_qIIkprmT - 4)), 4))
            _ufEal = (_ufEal + MFh(_AgaMjS, _UCOUrG, 0, 4))
          end
        end
      end
      if (_EBCyNAoq ~= (-1)) then
        for _ = 1, _EBCyNAoq do
          if (_BWnpIoRoo >= _GDtQozHgN) then
            break
          end
          buffer["writeu8"](_wveCXR, _BWnpIoRoo, buffer["readu8"](_wveCXR, ((_BWnpIoRoo - _ufEal) - 1)))
          _BWnpIoRoo = (_BWnpIoRoo + 1)
        end
      end
    end
  end
  return _wveCXR
end
    local ilW = function(_lRSuJr, _QYPnCx, maskKey, maskStep, _GDtQozHgN, _BvcdNZU, _WdyZjV, _qHoOYSjQj)
  return yDN(zLz(_lRSuJr, _QYPnCx, maskKey, maskStep), _GDtQozHgN, _BvcdNZU, _WdyZjV, _qHoOYSjQj)
end
    local ihk_unp
    local ihk_done
    local function ihk_rb(i)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      return (((string["byte"](RYk, (i + 1)) - CQR[3](i))) % 256)
    end
    local function ihk_pm(pos)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      return (((((pos * 131) + (o9O * 17)) + 73)) % 256)
    end
    local function ihk_dec()
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      if ihk_done then
        return ihk_unp
      end
      ihk_done = true
      local ihk_buf = buffer["create"](yKf)
      local ihk_dl = (sfx - 3)
      local ihk_m = 7
      for ihk_i = 0, (ihk_dl - 1) do
        ihk_m = ((((((ihk_m * 131) + string["byte"](RYk, (ihk_i + 1))) + (ihk_i * 7)) + (CQR[3](ihk_i) * 31))) % 1000003)
      end
      local ihk_t = ((string["byte"](RYk, (ihk_dl + 1)) + (string["byte"](RYk, (ihk_dl + 2)) * 256)) + (string["byte"](RYk, (ihk_dl + 3)) * 65536))
      if (ihk_t ~= ihk_m) then
        return nil
      end
      local ihk_n = (ihk_rb(12) + (ihk_rb(13) * 256))
      if ((ihk_n < 1) or ((25 + (ihk_n * 14)) > sfx)) then
        return nil
      end
      local ihk_hp = (14 + (ihk_n * 14))
      if ((ihk_hp + 8) ~= ihk_dl) then
        return nil
      end
      local ihk_h = 0
      for ihk_i = 1, ihk_n do
        local ihk_e = (14 + (((ihk_i - 1)) * 14))
        local ihk_f = {}
        local ihk_o = ihk_e
        for ihk_k = 1, 4 do
          local ihk_id = ihk_rb(((8 + ihk_k) - 1))
          local ihk_w = ((((ihk_id == 1)) and 2) or 4)
          local ihk_v = (ihk_rb(ihk_o) + (ihk_rb((ihk_o + 1)) * 256))
          if (ihk_w == 4) then
            ihk_v = ((ihk_v + (ihk_rb((ihk_o + 2)) * 65536)) + (ihk_rb((ihk_o + 3)) * 16777216))
          end
          ihk_f[ihk_id] = ihk_v
          ihk_o = (ihk_o + ihk_w)
        end
        local ihk_st = (ihk_f[0] - 1)
        local ihk_ln = ihk_f[1]
        local ihk_of = ihk_f[2]
        local ihk_wt = ihk_f[3]
        if (((((ihk_st < 0) or (ihk_ln < 1)) or (ihk_of < sfx)) or ((ihk_of + ihk_ln) > zsj)) or ((ihk_st + ihk_ln) > yKf)) then
          return nil
        end
        local ihk_d = 7
        for ihk_j = 0, (ihk_ln - 1) do
          local ihk_x = (ihk_st + ihk_j)
          local ihk_v = (((string["byte"](RYk, ((ihk_of + ihk_j) + 1)) - CQR[4](ihk_i, ihk_h, ihk_x, ihk_ln))) % 256)
          ihk_v = (((((math["floor"]((ihk_v / u0o)) + ((((ihk_v * csW)) % 256)))) - CQR[8](ihk_x, iNg, Kkh, EQf, bXL))) % 256)
          ihk_v = HyZ(ihk_v, CQR[7](ihk_x, AgW, K5b, OiI, ife))
          ihk_v = HyZ(ihk_v, CQR[13](ihk_x, FpK))
          buffer["writeu8"](ihk_buf, ihk_x, ihk_v)
          ihk_d = (((((ihk_d * 131) + ihk_v) + CQR[5](ihk_j))) % 1000003)
        end
        if ((ihk_wt ~= 0) and (ihk_d ~= ihk_wt)) then
          return nil
        end
        ihk_h = ihk_d
      end
      local ihk_raw = yDN(buffer["tostring"](ihk_buf), XHO, sMM, OmI, LgT)
      if (not ihk_raw) then
        return nil
      end
      local ihk_mb = buffer["create"](XHO)
      for ihk_i = 0, (XHO - 1) do
        buffer["writeu8"](ihk_mb, ihk_i, (((buffer["readu8"](ihk_raw, ihk_i) + ihk_pm(ihk_i))) % 256))
      end
      ihk_raw = nil
      ihk_unp = ihk_mb
      return ihk_unp
    end
    local function zYo(proto)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      local ihk_u = ihk_dec()
      if (not ihk_u) then
        return nil
      end
      local ihk_off = CQR[1](proto["RIG"], 1)
      local ihk_bl = CQR[1](proto["SlM"], 2)
      if (((ihk_off < 0) or (ihk_bl < 8)) or ((ihk_off + ihk_bl) > XHO)) then
        return nil
      end
      local ihk_pb = buffer["create"](ihk_bl)
      for ihk_i = 0, (ihk_bl - 1) do
        buffer["writeu8"](ihk_pb, ihk_i, (((buffer["readu8"](ihk_u, (ihk_off + ihk_i)) - ihk_pm((ihk_off + ihk_i)))) % 256))
      end
      return ihk_pb
    end
    for l76 = 1, Tqx do
      local gTY = ovt[l76]
      if (type(gTY) ~= "table") then
        do
          return function()

end
        end
      end
      if (type(gTY["bRj"]) ~= "table") then
        do
          return function()

end
        end
      end
      local gTY_off = CQR[1](gTY["RIG"], 1)
      local gTY_bl = CQR[1](gTY["SlM"], 2)
      if (((type(gTY_off) ~= "number") or (gTY_off < 0)) or (gTY_bl < 8)) then
        do
          return function()

end
        end
      end
      if ((gTY_off + gTY_bl) > XHO) then
        do
          return function()

end
        end
      end
    end
    for l76 = 1, Tqx do
      setmetatable(ovt[l76], {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    end
    local ZJ1 = {}
    local Fyx = {}
    for l76 = 0, 255 do
      Fyx[(l76 + 1)] = l76
    end
    for l76 = 255, 1, (-1) do
      local WL7 = CQR[15](l76)
      Fyx[(l76 + 1)], Fyx[(WL7 + 1)] = Fyx[(WL7 + 1)], Fyx[(l76 + 1)]
    end
    for l76 = 0, 255 do
      ZJ1[(l76 + 1)] = string["byte"](rxn, (Fyx[(l76 + 1)] + 1))
    end
    local KV3
    KV3 = function(Sdv, bA9, ...)
  local LGT = {...}
  local khU = select("#", ...)
  local H1P = zYo(Sdv)
  if (not H1P) then
    return 
  end
  local lq0 = (buffer["readu8"](H1P, 0) + (buffer["readu8"](H1P, 1) * 256))
  local mIb = buffer["readu8"](H1P, 2)
  local AQg = (buffer["readu8"](H1P, 4) + (buffer["readu8"](H1P, 5) * 256))
  local LQ8 = (buffer["readu8"](H1P, 6) + (buffer["readu8"](H1P, 7) * 256))
  local dCV = {}
  local gpK = buffer["readu8"](H1P, 3)
  for l76 = 1, lq0 do
    dCV[((gpK + l76) - 1)] = LGT[l76]
  end
  local G6y = Sdv["bRj"]
  local V3r = 1
  local k2s = (gpK + lq0)
  local Rcg
  local m2H = CQR[1](Sdv["gVJ"], 3)
  local IPB = CQR[1](Sdv["IPB"], 4)
  local Ioy = CQR[1](Sdv["Ioy"], 5)
  local Ko3 = function(lgl)
  local _h = (((((((IPB * ((lgl + 1))) + (Ioy * 7919)) + (m2H * 2654435)) + (lgl * 40503)) + 17)) % 16777216)
  _h = ((((_h * 2654435) + 97)) % 16777216)
  _h = (((_h + math["floor"]((_h / 8192)))) % 16777216)
  return (_h % 65536)
end
  local ucl, tfb = CQR[2](m2H)
  local XL3 = 1
  for aQy = 1, 8 do
    XL3 = (((XL3 * ((2 - (ucl * XL3))))) % 256)
  end
  local TFv = CQR[1](Sdv["SlM"], 2)
  local Yhn = function(nIc)
  if (nIc <= 62) then
    if (nIc <= 20) then
      if (nIc <= 7) then
        if (nIc <= 3) then
          if (nIc <= 1) then
            if (nIc == 1) then
              dCV[49] = (dCV[24] or 0)
            else
              return 
            end
          else
            if (nIc <= 2) then
              if (nIc == 2) then
                local x2u = 47014
                local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                V3r = (V3r + 2)
                local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                V3r = (V3r + 2)
                local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                V3r = (V3r + 2)
                if (((dCV[ZjG] <= dCV[jTo])) ~= ((gkq ~= 0))) then
                  V3r = ((V3r + 1) + 2)
                end
              else
                return 
              end
            else
              if (nIc == 3) then
                local Vul = 43194
                local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                V3r = (V3r + 2)
                local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                V3r = (V3r + 2)
                local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                V3r = (V3r + 2)
                local _r9g = dCV[ZjG]
                for _Z6B = (ZjG + 1), jTo do
                  _r9g = (_r9g .. dCV[_Z6B])
                end
                dCV[gkq] = _r9g
              else
                return 
              end
            end
          end
        else
          if (nIc <= 4) then
            if (nIc == 4) then
              local _junk = (((V3r % 7)) + 3)
            else
              return 
            end
          else
            if (nIc <= 5) then
              if (nIc == 5) then
                local kmK = 24722
                local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                V3r = (V3r + 2)
                local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                V3r = (V3r + 2)
                local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                V3r = (V3r + 2)
                local TTu = ihD[(jTo + 1)]
                local Mm1
                if (TTu and (TTu[1] == 0)) then
                  Mm1 = CuO[TTu[2]][TTu[3]]
                else
                  Mm1 = G1P((jTo + 1), m2H)
                end
                dCV[gkq] = dCV[ZjG][Mm1]
              else
                return 
              end
            else
              if (nIc <= 6) then
                if (nIc == 6) then
                  local TrX = 21349
                  local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  dCV[gkq][dCV[ZjG]] = dCV[jTo]
                else
                  return 
                end
              else
                if (nIc == 7) then
                  dCV[36] = nil
                else
                  return 
                end
              end
            end
          end
        end
      else
        if (nIc <= 13) then
          if (nIc <= 10) then
            if (nIc <= 9) then
              if (nIc <= 8) then
                if (nIc == 8) then
                  local NTk = 58645
                  local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  dCV[gkq] = (dCV[ZjG] + dCV[jTo])
                else
                  return 
                end
              else
                if (nIc == 9) then
                  dCV[(k2s + 1)] = dCV[k2s]
                else
                  return 
                end
              end
            else
              if (nIc == 10) then
                dCV[18] = nil
              else
                return 
              end
            end
          else
            if (nIc <= 11) then
              if (nIc == 11) then
                dCV[25] = (dCV[40] or 0)
              else
                return 
              end
            else
              if (nIc <= 12) then
                if (nIc == 12) then
                  dCV[38] = nil
                else
                  return 
                end
              else
                if (nIc == 13) then
                  local eFV = 42995
                  local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local mgw = ihD[(ZjG + 1)]
                  local O0m
                  if (mgw and (mgw[1] == 0)) then
                    O0m = CuO[mgw[2]][mgw[3]]
                  else
                    O0m = G1P((ZjG + 1), m2H)
                  end
                  Qtq[O0m] = dCV[gkq]
                else
                  return 
                end
              end
            end
          end
        else
          if (nIc <= 15) then
            if (nIc <= 14) then
              if (nIc == 14) then
                dCV[19] = (((dCV[7] or 0)) + 6)
              else
                return 
              end
            else
              if (nIc == 15) then
                local _junk = dCV[11]
                dCV[7] = _junk
              else
                return 
              end
            end
          else
            if (nIc <= 17) then
              if (nIc <= 16) then
                if (nIc == 16) then
                  local W6x = 26968
                  local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local P2G = ihD[(ZjG + 1)]
                  local aXx
                  if (P2G and (P2G[1] == 0)) then
                    aXx = CuO[P2G[2]][P2G[3]]
                  else
                    aXx = G1P((ZjG + 1), m2H)
                  end
                  dCV[gkq] = aXx
                else
                  return 
                end
              else
                if (nIc == 17) then
                  local PHw = 59971
                  local gkq = ((((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536)) - 32768)
                  V3r = (V3r + 2)
                  V3r = (V3r + gkq)
                else
                  return 
                end
              end
            else
              if (nIc <= 19) then
                if (nIc <= 18) then
                  if (nIc == 18) then
                    dCV[(k2s + 1)] = dCV[k2s]
                  else
                    return 
                  end
                else
                  if (nIc == 19) then
                    local Zfx = 37611
                  else
                    return 
                  end
                end
              else
                if (nIc == 20) then
                  local V3E = 10115
                  local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  bA9[(ZjG + 1)][1] = dCV[gkq]
                else
                  return 
                end
              end
            end
          end
        end
      end
    else
      if (nIc <= 47) then
        if (nIc <= 36) then
          if (nIc <= 29) then
            if (nIc <= 25) then
              if (nIc <= 23) then
                if (nIc <= 22) then
                  if (nIc <= 21) then
                    if (nIc == 21) then
                      local Djt = 546
                      local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      dCV[gkq] = Pcq((dCV[ZjG] % 4294967296), (dCV[jTo] % 4294967296))
                    else
                      return 
                    end
                  else
                    if (nIc == 22) then
                      local Nkt = 6615
                      local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      dCV[gkq] = ((-dCV[ZjG]) + dCV[jTo])
                    else
                      return 
                    end
                  end
                else
                  if (nIc == 23) then
                    local nXB = 21676
                    local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    dCV[gkq] = rhL((dCV[ZjG] % 4294967296), (dCV[jTo] % 4294967296))
                  else
                    return 
                  end
                end
              else
                if (nIc <= 24) then
                  if (nIc == 24) then
                    dCV[33] = (((dCV[19] or 0)) + 3)
                  else
                    return 
                  end
                else
                  if (nIc == 25) then
                    dCV[14] = (((dCV[59] or 0)) + 3)
                  else
                    return 
                  end
                end
              end
            else
              if (nIc <= 27) then
                if (nIc <= 26) then
                  if (nIc == 26) then
                    local mZo = 1395
                    local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local Lgo = ihD[(ZjG + 1)]
                    local Mpy
                    if (Lgo and (Lgo[1] == 0)) then
                      Mpy = CuO[Lgo[2]][Lgo[3]]
                    else
                      Mpy = G1P((ZjG + 1), m2H)
                    end
                    local _bmB = Qtq[Mpy]
                    local _ABl = table["pack"](_bmB())
                    dCV[gkq] = _ABl[1]
                  else
                    return 
                  end
                else
                  if (nIc == 27) then
                    local frW = 5711
                    local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    dCV[gkq] = N1K(dCV[ZjG], dCV[jTo])
                  else
                    return 
                  end
                end
              else
                if (nIc <= 28) then
                  if (nIc == 28) then
                    dCV[30] = nil
                  else
                    return 
                  end
                else
                  if (nIc == 29) then
                    local RCf = 23336
                    local gkq = ((((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536)) - 32768)
                    V3r = (V3r + 2)
                    V3r = (V3r + gkq)
                  else
                    return 
                  end
                end
              end
            end
          else
            if (nIc <= 32) then
              if (nIc <= 31) then
                if (nIc <= 30) then
                  if (nIc == 30) then
                    dCV[(k2s + 1)] = dCV[k2s]
                  else
                    return 
                  end
                else
                  if (nIc == 31) then
                    local hbe = 46918
                    local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    dCV[gkq] = gFV(dCV[ZjG], dCV[jTo])
                  else
                    return 
                  end
                end
              else
                if (nIc == 32) then
                  local QQ3 = 43417
                  local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local Imt = ihD[(ZjG + 1)]
                  local MjB
                  if (Imt and (Imt[1] == 0)) then
                    MjB = CuO[Imt[2]][Imt[3]]
                  else
                    MjB = G1P((ZjG + 1), m2H)
                  end
                  dCV[gkq] = MjB
                else
                  return 
                end
              end
            else
              if (nIc <= 34) then
                if (nIc <= 33) then
                  if (nIc == 33) then
                    local _junk = (((V3r % 7)) + 5)
                  else
                    return 
                  end
                else
                  if (nIc == 34) then
                    local LYp = 4581
                    local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    dCV[gkq] = ((ZjG ~= 0))
                    if (jTo ~= 0) then
                      V3r = ((V3r + 1) + 6)
                    end
                  else
                    return 
                  end
                end
              else
                if (nIc <= 35) then
                  if (nIc == 35) then
                    local Dc8 = 64156
                    local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local _oIa = dCV[gkq]
                    local _nWa = (((jTo - 1)) * 50)
                    local _xT2 = ((((ZjG == 0)) and (((k2s - gkq) - 1))) or ZjG)
                    for _Z6B = 1, _xT2 do
                      _oIa[(_nWa + _Z6B)] = dCV[(gkq + _Z6B)]
                    end
                  else
                    return 
                  end
                else
                  if (nIc == 36) then
                    local cF4 = 9462
                    local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local DGd = ihD[(jTo + 1)]
                    local mL4
                    if (DGd and (DGd[1] == 0)) then
                      mL4 = CuO[DGd[2]][DGd[3]]
                    else
                      mL4 = G1P((jTo + 1), m2H)
                    end
                    dCV[(gkq + 1)] = dCV[ZjG]
                    dCV[gkq] = dCV[ZjG][mL4]
                  else
                    return 
                  end
                end
              end
            end
          end
        else
          if (nIc <= 41) then
            if (nIc <= 38) then
              if (nIc <= 37) then
                if (nIc == 37) then
                  local qMV = 23771
                  local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  if (((dCV[ZjG] < dCV[jTo])) ~= ((gkq ~= 0))) then
                    V3r = ((V3r + 1) + 2)
                  end
                else
                  return 
                end
              else
                if (nIc == 38) then
                  local xjw = 37650
                  local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local oxk = ihD[(ZjG + 1)]
                  local eDJ
                  if (oxk and (oxk[1] == 0)) then
                    eDJ = CuO[oxk[2]][oxk[3]]
                  else
                    eDJ = G1P((ZjG + 1), m2H)
                  end
                  Qtq[eDJ] = dCV[gkq]
                else
                  return 
                end
              end
            else
              if (nIc <= 40) then
                if (nIc == 40) then
                  local QnB = 38896
                  local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  for _Z6B = gkq, (gkq + ZjG) do
                    dCV[_Z6B] = nil
                  end
                else
                  return 
                end
              else
                if (nIc == 41) then
                  local Z8q = 24838
                  local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  dCV[gkq] = bOi(dCV[ZjG])
                else
                  return 
                end
              end
            end
          else
            if (nIc <= 44) then
              if (nIc <= 42) then
                if (nIc == 42) then
                  dCV[24] = (((dCV[45] or 0)) + 6)
                else
                  return 
                end
              else
                if (nIc <= 43) then
                  if (nIc == 43) then
                    local Fn5 = 7273
                    local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local Ai3 = dCV[ZjG]
                    dCV[gkq] = Ai3
                  else
                    return 
                  end
                else
                  if (nIc == 44) then
                    local saD = 42972
                    local gkq = ((((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536)) - 32768)
                    V3r = (V3r + 2)
                    V3r = (V3r + gkq)
                  else
                    return 
                  end
                end
              end
            else
              if (nIc <= 46) then
                if (nIc <= 45) then
                  if (nIc == 45) then
                    local iGN = 63942
                    local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    dCV[gkq] = ((dCV[ZjG] ~= 0))
                  else
                    return 
                  end
                else
                  if (nIc == 46) then
                    local yZz = 17951
                    local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    dCV[gkq] = rhL((dCV[ZjG] % 4294967296), (dCV[jTo] % 4294967296))
                  else
                    return 
                  end
                end
              else
                if (nIc == 47) then
                  local JpK = 18798
                  local ZjG = ((((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536)) - 32768)
                  V3r = (V3r + 2)
                  local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  dCV[gkq] = (dCV[gkq] + dCV[(gkq + 2)])
                  local _Fbx = dCV[(gkq + 2)]
                  local _Z6B = dCV[gkq]
                  local _u94 = dCV[(gkq + 1)]
                  if ((((_Fbx >= 0) and (_Z6B <= _u94))) or (((_Fbx < 0) and (_Z6B >= _u94)))) then
                    dCV[(gkq + 3)] = _Z6B
                    V3r = (V3r + ZjG)
                  end
                else
                  return 
                end
              end
            end
          end
        end
      else
        if (nIc <= 57) then
          if (nIc <= 50) then
            if (nIc <= 49) then
              if (nIc <= 48) then
                if (nIc == 48) then
                  local EbM = 15947
                  local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  dCV[gkq][1] = dCV[ZjG]
                else
                  return 
                end
              else
                if (nIc == 49) then
                  dCV[48] = nil
                else
                  return 
                end
              end
            else
              if (nIc == 50) then
                local Lxk = 265
                local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                V3r = (V3r + 2)
                local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                V3r = (V3r + 2)
                local _Ujj = CQR[1](G6y[(ZjG + 1)], ((16 + ZjG) + 1))
                local _BhE = ovt[_Ujj]
                local _nb = zYo(_BhE)
                local _OMM = 0
                if _nb then
                  _OMM = (buffer["readu8"](_nb, 4) + (buffer["readu8"](_nb, 5) * 256))
                end
                local _nt6 = {}
                for _Z6B = 1, _OMM do
                  local _IXK = (((XL3 * ((((buffer["readu8"](H1P, (V3r + 7)) - tfb)) % 256)))) % 256)
                  V3r = (V3r + 1)
                  if (((_IXK == HyZ(159, HyZ(159, HyZ(139, 254)))) or (_IXK == HyZ(40, HyZ(72, 139))))) then
                    local _zKz = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local _OYX = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    _nt6[_Z6B] = dCV[_OYX]
                  else
                    local _OYX = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local _zKz = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    _nt6[_Z6B] = bA9[(_OYX + 1)]
                  end
                end
                local _IfH = _BhE
                dCV[gkq] = function(...)
  return KV3(_IfH, _nt6, ...)
end
              else
                return 
              end
            end
          else
            if (nIc <= 54) then
              if (nIc <= 51) then
                if (nIc == 51) then
                  local rvz = 3069
                  local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  dCV[gkq] = (not dCV[ZjG])
                else
                  return 
                end
              else
                if (nIc <= 53) then
                  if (nIc <= 52) then
                    if (nIc == 52) then
                      dCV[(k2s + 1)] = dCV[k2s]
                    else
                      return 
                    end
                  else
                    if (nIc == 53) then
                      local QZY = 61429
                      local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      dCV[gkq] = ((dCV[gkq] * dCV[ZjG]) - dCV[jTo])
                    else
                      return 
                    end
                  end
                else
                  if (nIc == 54) then
                    dCV[28] = (dCV[27] or 0)
                  else
                    return 
                  end
                end
              end
            else
              if (nIc <= 56) then
                if (nIc <= 55) then
                  if (nIc == 55) then
                    local fCt = 29354
                    local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local qDm = ihD[(jTo + 1)]
                    local CCP
                    if (qDm and (qDm[1] == 0)) then
                      CCP = CuO[qDm[2]][qDm[3]]
                    else
                      CCP = G1P((jTo + 1), m2H)
                    end
                    local _o = dCV[ZjG]
                    dCV[(gkq + 1)] = _o
                    local _bmB = _o[CCP]
                    local _ABl = table["pack"](_bmB(_o))
                    dCV[gkq] = _ABl[1]
                  else
                    return 
                  end
                else
                  if (nIc == 56) then
                    dCV[(k2s + 1)] = dCV[k2s]
                  else
                    return 
                  end
                end
              else
                if (nIc == 57) then
                  local Kpk = 50921
                  local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  dCV[gkq] = {dCV[ZjG]}
                else
                  return 
                end
              end
            end
          end
        else
          if (nIc <= 59) then
            if (nIc <= 58) then
              if (nIc == 58) then
                local b4E = 27893
                local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                V3r = (V3r + 2)
                local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                V3r = (V3r + 2)
                dCV[gkq] = bA9[(ZjG + 1)][1]
              else
                return 
              end
            else
              if (nIc == 59) then
                dCV[7] = (((dCV[47] or 0)) + 7)
              else
                return 
              end
            end
          else
            if (nIc <= 60) then
              if (nIc == 60) then
                local u07 = 1514
                local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                V3r = (V3r + 2)
                local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                V3r = (V3r + 2)
                local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                V3r = (V3r + 2)
                dCV[gkq] = Iv2((dCV[ZjG] % 4294967296), (dCV[jTo] % 4294967296))
              else
                return 
              end
            else
              if (nIc <= 61) then
                if (nIc == 61) then
                  local gMD = 3513
                  local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  dCV[gkq] = (dCV[ZjG] - dCV[jTo])
                else
                  return 
                end
              else
                if (nIc == 62) then
                  local uSc = 16761
                  local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  dCV[gkq] = dCV[ZjG][1]
                else
                  return 
                end
              end
            end
          end
        end
      end
    end
  else
    if (nIc <= 112) then
      if (nIc <= 90) then
        if (nIc <= 76) then
          if (nIc <= 66) then
            if (nIc <= 64) then
              if (nIc <= 63) then
                if (nIc == 63) then
                  dCV[2] = nil
                else
                  return 
                end
              else
                if (nIc == 64) then
                  dCV[58] = nil
                else
                  return 
                end
              end
            else
              if (nIc <= 65) then
                if (nIc == 65) then
                  local _junk = dCV[12]
                  dCV[59] = _junk
                else
                  return 
                end
              else
                if (nIc == 66) then
                  local _junk = (((V3r % 7)) + 1)
                else
                  return 
                end
              end
            end
          else
            if (nIc <= 70) then
              if (nIc <= 67) then
                if (nIc == 67) then
                  dCV[(k2s + 1)] = dCV[k2s]
                else
                  return 
                end
              else
                if (nIc <= 69) then
                  if (nIc <= 68) then
                    if (nIc == 68) then
                      local RkF = 62387
                      local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      local cWa = ihD[(ZjG + 1)]
                      local IhD
                      if (cWa and (cWa[1] == 0)) then
                        IhD = CuO[cWa[2]][cWa[3]]
                      else
                        IhD = G1P((ZjG + 1), m2H)
                      end
                      dCV[gkq] = Qtq[IhD]
                    else
                      return 
                    end
                  else
                    if (nIc == 69) then
                      local xar = 41513
                      local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      local _olI = dCV[ZjG]
                      local _oIa = (((_olI ~= nil) and (_olI ~= false)))
                      if (_oIa == ((jTo ~= 0))) then
                        dCV[gkq] = _olI
                      else
                        V3r = ((V3r + 1) + 2)
                      end
                    else
                      return 
                    end
                  end
                else
                  if (nIc == 70) then
                    local BI3 = 39509
                    local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local KqB = ihD[(ZjG + 1)]
                    local N9E
                    if (KqB and (KqB[1] == 0)) then
                      N9E = CuO[KqB[2]][KqB[3]]
                    else
                      N9E = G1P((ZjG + 1), m2H)
                    end
                    dCV[gkq][N9E] = dCV[jTo]
                  else
                    return 
                  end
                end
              end
            else
              if (nIc <= 72) then
                if (nIc <= 71) then
                  if (nIc == 71) then
                    dCV[(k2s + 1)] = dCV[k2s]
                  else
                    return 
                  end
                else
                  if (nIc == 72) then
                    dCV[32] = nil
                  else
                    return 
                  end
                end
              else
                if (nIc <= 74) then
                  if (nIc <= 73) then
                    if (nIc == 73) then
                      dCV[26] = (((dCV[45] or 0)) + 4)
                    else
                      return 
                    end
                  else
                    if (nIc == 74) then
                      local _junk = dCV[0]
                      dCV[13] = _junk
                    else
                      return 
                    end
                  end
                else
                  if (nIc <= 75) then
                    if (nIc == 75) then
                      local Xhq = 46410
                      local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      bA9[(ZjG + 1)][1] = dCV[gkq]
                    else
                      return 
                    end
                  else
                    if (nIc == 76) then
                      local _junk = dCV[17]
                      dCV[24] = _junk
                    else
                      return 
                    end
                  end
                end
              end
            end
          end
        else
          if (nIc <= 80) then
            if (nIc <= 78) then
              if (nIc <= 77) then
                if (nIc == 77) then
                  dCV[18] = nil
                else
                  return 
                end
              else
                if (nIc == 78) then
                  local ZOA = 8429
                  local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local _Ujj = CQR[1](G6y[(ZjG + 1)], ((16 + ZjG) + 1))
                  local _BhE = ovt[_Ujj]
                  local _nb = zYo(_BhE)
                  local _OMM = 0
                  if _nb then
                    _OMM = (buffer["readu8"](_nb, 4) + (buffer["readu8"](_nb, 5) * 256))
                  end
                  local _nt6 = {}
                  for _Z6B = 1, _OMM do
                    local _IXK = (((XL3 * ((((buffer["readu8"](H1P, (V3r + 7)) - tfb)) % 256)))) % 256)
                    V3r = (V3r + 1)
                    if (((_IXK == HyZ(23, HyZ(23, HyZ(12, 121)))) or (_IXK == HyZ(108, HyZ(186, 61))))) then
                      local _zKz = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      local _OYX = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      _nt6[_Z6B] = dCV[_OYX]
                    else
                      local _OYX = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      local _zKz = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      _nt6[_Z6B] = bA9[(_OYX + 1)]
                    end
                  end
                  local _IfH = _BhE
                  dCV[gkq] = function(...)
  return KV3(_IfH, _nt6, ...)
end
                else
                  return 
                end
              end
            else
              if (nIc <= 79) then
                if (nIc == 79) then
                  local gl6 = 55378
                  local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  dCV[gkq][1] = dCV[ZjG]
                else
                  return 
                end
              else
                if (nIc == 80) then
                  local E9A = 39685
                  local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local _bmB = dCV[gkq]
                  local _sea
                  if (ZjG == 0) then
                    _sea = ((k2s - gkq) - 1)
                  else
                    _sea = (ZjG - 1)
                  end
                  local _ABl = table["pack"](_bmB(e2l(dCV, (gkq + 1), (gkq + _sea))))
                  local _iCg = _ABl["n"]
                  if (jTo == 0) then
                    for _Z6B = 1, _iCg do
                      dCV[((gkq + _Z6B) - 1)] = _ABl[_Z6B]
                    end
                    k2s = (gkq + _iCg)
                  else
                    local _A0l = (jTo - 1)
                    for _Z6B = 1, _A0l do
                      dCV[((gkq + _Z6B) - 1)] = _ABl[_Z6B]
                    end
                  end
                else
                  return 
                end
              end
            end
          else
            if (nIc <= 84) then
              if (nIc <= 81) then
                if (nIc == 81) then
                  local lF1 = 28415
                  local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  if (((dCV[ZjG] < dCV[jTo])) ~= ((gkq ~= 0))) then
                    V3r = ((V3r + 1) + 2)
                  end
                else
                  return 
                end
              else
                if (nIc <= 83) then
                  if (nIc <= 82) then
                    if (nIc == 82) then
                      local VsC = 64624
                      local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      if (ZjG == 0) then
                        local _PiU = (khU - lq0)
                        if (_PiU < 0) then
                          _PiU = 0
                        end
                        for _Z6B = 1, _PiU do
                          dCV[((gkq + _Z6B) - 1)] = LGT[(lq0 + _Z6B)]
                        end
                        k2s = (gkq + _PiU)
                      else
                        local _A0l = (ZjG - 1)
                        for _Z6B = 1, _A0l do
                          dCV[((gkq + _Z6B) - 1)] = LGT[(lq0 + _Z6B)]
                        end
                      end
                    else
                      return 
                    end
                  else
                    if (nIc == 83) then
                      local baC = 30276
                      local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      local BwQ = dCV[ZjG]
                      dCV[gkq] = (BwQ - dCV[jTo])
                    else
                      return 
                    end
                  end
                else
                  if (nIc == 84) then
                    local _junk = dCV[33]
                    dCV[23] = _junk
                  else
                    return 
                  end
                end
              end
            else
              if (nIc <= 86) then
                if (nIc <= 85) then
                  if (nIc == 85) then
                    local tm6 = 36297
                    local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local Apr = ihD[(ZjG + 1)]
                    local JuP
                    if (Apr and (Apr[1] == 0)) then
                      JuP = CuO[Apr[2]][Apr[3]]
                    else
                      JuP = G1P((ZjG + 1), m2H)
                    end
                    dCV[gkq] = JuP
                  else
                    return 
                  end
                else
                  if (nIc == 86) then
                    local _junk = dCV[38]
                    dCV[18] = _junk
                  else
                    return 
                  end
                end
              else
                if (nIc <= 88) then
                  if (nIc <= 87) then
                    if (nIc == 87) then
                      local Lst = 402
                      local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      dCV[gkq] = ((dCV[gkq] / dCV[ZjG]) + dCV[jTo])
                    else
                      return 
                    end
                  else
                    if (nIc == 88) then
                      local UTf = 32060
                      local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      dCV[gkq] = dCV[ZjG]
                    else
                      return 
                    end
                  end
                else
                  if (nIc <= 89) then
                    if (nIc == 89) then
                      local _junk = dCV[29]
                      dCV[54] = _junk
                    else
                      return 
                    end
                  else
                    if (nIc == 90) then
                      dCV[(k2s + 1)] = dCV[k2s]
                    else
                      return 
                    end
                  end
                end
              end
            end
          end
        end
      else
        if (nIc <= 101) then
          if (nIc <= 95) then
            if (nIc <= 91) then
              if (nIc == 91) then
                dCV[45] = nil
              else
                return 
              end
            else
              if (nIc <= 93) then
                if (nIc <= 92) then
                  if (nIc == 92) then
                    local c0V = 6987
                    local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local v8m = ihD[(jTo + 1)]
                    local Ez6
                    if (v8m and (v8m[1] == 0)) then
                      Ez6 = CuO[v8m[2]][v8m[3]]
                    else
                      Ez6 = G1P((jTo + 1), m2H)
                    end
                    dCV[gkq] = dCV[ZjG][Ez6]
                  else
                    return 
                  end
                else
                  if (nIc == 93) then
                    dCV[53] = nil
                  else
                    return 
                  end
                end
              else
                if (nIc <= 94) then
                  if (nIc == 94) then
                    dCV[3] = nil
                  else
                    return 
                  end
                else
                  if (nIc == 95) then
                    local Tcc = 27740
                    local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    if (((dCV[ZjG] == dCV[jTo])) ~= ((gkq ~= 0))) then
                      V3r = ((V3r + 1) + 2)
                    end
                  else
                    return 
                  end
                end
              end
            end
          else
            if (nIc <= 99) then
              if (nIc <= 96) then
                if (nIc == 96) then
                  dCV[(k2s + 1)] = dCV[k2s]
                else
                  return 
                end
              else
                if (nIc <= 98) then
                  if (nIc <= 97) then
                    if (nIc == 97) then
                      local elH = 59028
                      local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      dCV[gkq] = bA9[(ZjG + 1)][1]
                    else
                      return 
                    end
                  else
                    if (nIc == 98) then
                      dCV[42] = (((dCV[50] or 0)) + 8)
                    else
                      return 
                    end
                  end
                else
                  if (nIc == 99) then
                    local Dzo = 52354
                    local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local xkj = dCV[ZjG]
                    dCV[gkq] = (xkj / dCV[jTo])
                  else
                    return 
                  end
                end
              end
            else
              if (nIc <= 100) then
                if (nIc == 100) then
                  local xlV = 7002
                  local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  dCV[gkq] = (#(dCV[ZjG]))
                else
                  return 
                end
              else
                if (nIc == 101) then
                  local WbQ = 32617
                  local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  dCV[gkq] = dCV[ZjG][1]
                else
                  return 
                end
              end
            end
          end
        else
          if (nIc <= 107) then
            if (nIc <= 103) then
              if (nIc <= 102) then
                if (nIc == 102) then
                  dCV[40] = (dCV[12] or 0)
                else
                  return 
                end
              else
                if (nIc == 103) then
                  dCV[42] = (((dCV[31] or 0)) + 1)
                else
                  return 
                end
              end
            else
              if (nIc <= 105) then
                if (nIc <= 104) then
                  if (nIc == 104) then
                    local JKJ = 51405
                    local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    dCV[gkq] = (dCV[ZjG] % dCV[jTo])
                  else
                    return 
                  end
                else
                  if (nIc == 105) then
                    local uOF = 23315
                    local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    dCV[gkq] = (((dCV[gkq] - dCV[ZjG])) * dCV[jTo])
                  else
                    return 
                  end
                end
              else
                if (nIc == 107) then
                  dCV[43] = nil
                else
                  return 
                end
              end
            end
          else
            if (nIc <= 109) then
              if (nIc <= 108) then
                if (nIc == 108) then
                  local _junk = (((V3r % 7)) + 5)
                else
                  return 
                end
              else
                if (nIc == 109) then
                  local UaF = 26162
                  local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local _bmB = dCV[gkq]
                  local _sea
                  if (ZjG == 0) then
                    _sea = ((k2s - gkq) - 1)
                  else
                    _sea = (ZjG - 1)
                  end
                  local _ABl = table["pack"](_bmB(e2l(dCV, (gkq + 1), (gkq + _sea))))
                  local _iCg = _ABl["n"]
                  if (jTo == 0) then
                    for _Z6B = 1, _iCg do
                      dCV[((gkq + _Z6B) - 1)] = _ABl[_Z6B]
                    end
                    k2s = (gkq + _iCg)
                  else
                    local _A0l = (jTo - 1)
                    for _Z6B = 1, _A0l do
                      dCV[((gkq + _Z6B) - 1)] = _ABl[_Z6B]
                    end
                  end
                else
                  return 
                end
              end
            else
              if (nIc <= 110) then
                if (nIc == 110) then
                  local Fku = 44848
                  local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local _olI = dCV[gkq]
                  local _oIa = (((_olI ~= nil) and (_olI ~= false)))
                  if (_oIa ~= ((ZjG ~= 0))) then
                    V3r = ((V3r + 1) + 2)
                  end
                else
                  return 
                end
              else
                if (nIc <= 111) then
                  if (nIc == 111) then
                    dCV[28] = (dCV[54] or 0)
                  else
                    return 
                  end
                else
                  if (nIc == 112) then
                    local aXQ = 59425
                    local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    dCV[gkq][dCV[ZjG]] = dCV[jTo]
                  else
                    return 
                  end
                end
              end
            end
          end
        end
      end
    else
      if (nIc <= 127) then
        if (nIc <= 117) then
          if (nIc <= 115) then
            if (nIc <= 113) then
              if (nIc == 113) then
                local Hcb = 21030
                local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                V3r = (V3r + 2)
                local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                V3r = (V3r + 2)
                local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                V3r = (V3r + 2)
                dCV[gkq] = Pcq((dCV[ZjG] % 4294967296), (dCV[jTo] % 4294967296))
              else
                return 
              end
            else
              if (nIc <= 114) then
                if (nIc == 114) then
                  dCV[27] = (dCV[59] or 0)
                else
                  return 
                end
              else
                if (nIc == 115) then
                  dCV[2] = (((dCV[26] or 0)) + 2)
                else
                  return 
                end
              end
            end
          else
            if (nIc <= 116) then
              if (nIc == 116) then
                local p4Q = 40052
                local ZjG = ((((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536)) - 32768)
                V3r = (V3r + 2)
                local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                V3r = (V3r + 2)
                dCV[gkq] = (dCV[gkq] - dCV[(gkq + 2)])
                V3r = (V3r + ZjG)
              else
                return 
              end
            else
              if (nIc == 117) then
                local uhl = 29657
                local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                V3r = (V3r + 2)
                local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                V3r = (V3r + 2)
                local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                V3r = (V3r + 2)
                dCV[gkq] = (dCV[ZjG] * dCV[jTo])
              else
                return 
              end
            end
          end
        else
          if (nIc <= 122) then
            if (nIc <= 119) then
              if (nIc <= 118) then
                if (nIc == 118) then
                  local Fs7 = 35763
                  local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local PAi = dCV[jTo]
                  dCV[gkq] = (PAi * dCV[ZjG])
                else
                  return 
                end
              else
                if (nIc == 119) then
                  dCV[31] = nil
                else
                  return 
                end
              end
            else
              if (nIc <= 121) then
                if (nIc <= 120) then
                  if (nIc == 120) then
                    local UOj = 13301
                    local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    dCV[gkq] = ((dCV[gkq] * dCV[ZjG]) + dCV[jTo])
                  else
                    return 
                  end
                else
                  if (nIc == 121) then
                    local _junk = (((V3r % 7)) + 4)
                  else
                    return 
                  end
                end
              else
                if (nIc == 122) then
                  dCV[46] = (dCV[37] or 0)
                else
                  return 
                end
              end
            end
          else
            if (nIc <= 123) then
              if (nIc == 123) then
                local R18 = 41783
              else
                return 
              end
            else
              if (nIc <= 124) then
                if (nIc == 124) then
                  local CZg = 13515
                  local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  dCV[gkq] = (dCV[ZjG] - dCV[jTo])
                else
                  return 
                end
              else
                if (nIc <= 125) then
                  if (nIc == 125) then
                    dCV[7] = nil
                  else
                    return 
                  end
                else
                  if (nIc <= 126) then
                    if (nIc == 126) then
                      dCV[58] = nil
                    else
                      return 
                    end
                  else
                    if (nIc == 127) then
                      local Wlz = 56770
                      local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      dCV[gkq] = {}
                    else
                      return 
                    end
                  end
                end
              end
            end
          end
        end
      else
        if (nIc <= 146) then
          if (nIc <= 134) then
            if (nIc <= 129) then
              if (nIc <= 128) then
                if (nIc == 128) then
                  local LoO = 63152
                  local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  dCV[gkq] = (-dCV[ZjG])
                else
                  return 
                end
              else
                if (nIc == 129) then
                  local qq5 = 33855
                  local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local yqF = dCV[ZjG]
                  dCV[gkq] = math["floor"]((yqF / dCV[jTo]))
                else
                  return 
                end
              end
            else
              if (nIc <= 130) then
                if (nIc == 130) then
                  local bRX = 25104
                  local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  dCV[gkq] = dCV[ZjG][dCV[jTo]]
                else
                  return 
                end
              else
                if (nIc <= 132) then
                  if (nIc == 132) then
                    dCV[(k2s + 1)] = dCV[k2s]
                  else
                    return 
                  end
                else
                  if (nIc <= 133) then
                    if (nIc == 133) then
                      local GM4 = 16563
                      local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      local hMV = dCV[jTo]
                      dCV[gkq] = (hMV + dCV[ZjG])
                    else
                      return 
                    end
                  else
                    if (nIc == 134) then
                      local _junk = (((V3r % 7)) + 7)
                    else
                      return 
                    end
                  end
                end
              end
            end
          else
            if (nIc <= 138) then
              if (nIc <= 136) then
                if (nIc <= 135) then
                  if (nIc == 135) then
                    dCV[14] = nil
                  else
                    return 
                  end
                else
                  if (nIc == 136) then
                    local EVh = 784
                    local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    dCV[gkq] = math["floor"]((dCV[ZjG] / dCV[jTo]))
                  else
                    return 
                  end
                end
              else
                if (nIc <= 137) then
                  if (nIc == 137) then
                    local _junk = dCV[60]
                    dCV[54] = _junk
                  else
                    return 
                  end
                else
                  if (nIc == 138) then
                    local vNB = 7766
                    local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local ZjG = ((((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536)) - 32768)
                    V3r = (V3r + 2)
                    local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local _bmB = dCV[gkq]
                    local _r9g = dCV[(gkq + 1)]
                    local _olI = dCV[(gkq + 2)]
                    local _ABl = {_bmB(_r9g, _olI)}
                    if (_ABl[1] ~= nil) then
                      dCV[(gkq + 2)] = _ABl[1]
                      for _Z6B = 1, jTo do
                        dCV[((gkq + 2) + _Z6B)] = _ABl[_Z6B]
                      end
                      V3r = (V3r + ZjG)
                    end
                  else
                    return 
                  end
                end
              end
            else
              if (nIc <= 142) then
                if (nIc <= 139) then
                  if (nIc == 139) then
                    local NPF = 20037
                    local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local UxX = dCV[ZjG]
                    dCV[gkq] = (UxX + dCV[jTo])
                  else
                    return 
                  end
                else
                  if (nIc <= 140) then
                    if (nIc == 140) then
                      local uiU = 18110
                      local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      dCV[gkq] = Iv2((dCV[ZjG] % 4294967296), (dCV[jTo] % 4294967296))
                    else
                      return 
                    end
                  else
                    if (nIc <= 141) then
                      if (nIc == 141) then
                        local Wwl = 42645
                        local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                        V3r = (V3r + 2)
                        local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                        V3r = (V3r + 2)
                        local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                        V3r = (V3r + 2)
                        local RHs = ihD[(ZjG + 1)]
                        local z2S
                        if (RHs and (RHs[1] == 0)) then
                          z2S = CuO[RHs[2]][RHs[3]]
                        else
                          z2S = G1P((ZjG + 1), m2H)
                        end
                        dCV[gkq][z2S] = dCV[jTo]
                      else
                        return 
                      end
                    else
                      if (nIc == 142) then
                        local hWD = 10673
                        local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                        V3r = (V3r + 2)
                        local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                        V3r = (V3r + 2)
                        local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                        V3r = (V3r + 2)
                        local _bmB = dCV[gkq]
                        local _sea
                        if (ZjG == 0) then
                          _sea = ((k2s - gkq) - 1)
                        else
                          _sea = (ZjG - 1)
                        end
                        local _ABl = table["pack"](_bmB(e2l(dCV, (gkq + 1), (gkq + _sea))))
                        local _iCg = _ABl["n"]
                        if (jTo == 0) then
                          for _Z6B = 1, _iCg do
                            dCV[((gkq + _Z6B) - 1)] = _ABl[_Z6B]
                          end
                          k2s = (gkq + _iCg)
                        else
                          local _A0l = (jTo - 1)
                          for _Z6B = 1, _A0l do
                            dCV[((gkq + _Z6B) - 1)] = _ABl[_Z6B]
                          end
                        end
                      else
                        return 
                      end
                    end
                  end
                end
              else
                if (nIc <= 143) then
                  if (nIc == 143) then
                    dCV[13] = (dCV[39] or 0)
                  else
                    return 
                  end
                else
                  if (nIc <= 145) then
                    if (nIc <= 144) then
                      if (nIc == 144) then
                        local _junk = dCV[56]
                        dCV[61] = _junk
                      else
                        return 
                      end
                    else
                      if (nIc == 145) then
                        local TAp = 58950
                        local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                        V3r = (V3r + 2)
                        local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                        V3r = (V3r + 2)
                        local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                        V3r = (V3r + 2)
                        local aqf = dCV[ZjG]
                        dCV[gkq] = (aqf ^ dCV[jTo])
                      else
                        return 
                      end
                    end
                  else
                    if (nIc == 146) then
                      local Ubp = 39663
                      local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                      V3r = (V3r + 2)
                      dCV[gkq] = dCV[ZjG][dCV[jTo]]
                    else
                      return 
                    end
                  end
                end
              end
            end
          end
        else
          if (nIc <= 152) then
            if (nIc <= 148) then
              if (nIc <= 147) then
                if (nIc == 147) then
                  local MoA = 57580
                  local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local nze = ihD[(ZjG + 1)]
                  local Tod
                  if (nze and (nze[1] == 0)) then
                    Tod = CuO[nze[2]][nze[3]]
                  else
                    Tod = G1P((ZjG + 1), m2H)
                  end
                  dCV[gkq] = Qtq[Tod]
                else
                  return 
                end
              else
                if (nIc == 148) then
                  local _junk = (((V3r % 7)) + 6)
                else
                  return 
                end
              end
            else
              if (nIc <= 149) then
                if (nIc == 149) then
                  local SL2 = 53672
                  local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  if (((dCV[ZjG] == dCV[jTo])) ~= ((gkq ~= 0))) then
                    V3r = ((V3r + 1) + 2)
                  end
                else
                  return 
                end
              else
                if (nIc <= 150) then
                  if (nIc == 150) then
                    local Dxi = 46503
                    local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                    V3r = (V3r + 2)
                    local _olI = dCV[gkq]
                    local _oIa = (((_olI ~= nil) and (_olI ~= false)))
                    if (_oIa ~= ((ZjG ~= 0))) then
                      V3r = ((V3r + 1) + 2)
                    end
                  else
                    return 
                  end
                else
                  if (nIc <= 151) then
                    if (nIc == 151) then
                      dCV[29] = nil
                    else
                      return 
                    end
                  else
                    if (nIc == 152) then
                      dCV[(k2s + 1)] = dCV[k2s]
                    else
                      return 
                    end
                  end
                end
              end
            end
          else
            if (nIc <= 154) then
              if (nIc <= 153) then
                if (nIc == 153) then
                  local _junk = dCV[39]
                  dCV[24] = _junk
                else
                  return 
                end
              else
                if (nIc == 154) then
                  local iGa = 20691
                  local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
                  V3r = (V3r + 2)
                  dCV[gkq] = (dCV[ZjG] / dCV[jTo])
                else
                  return 
                end
              end
            else
              if (nIc <= 155) then
                if (nIc == 155) then
                  local fnt = 13229
                  local _ = 0
                else
                  return 
                end
              else
                if (nIc == 158) then
                  local fMz = 29827
                  local _ = (1 + 1)
                else
                  return 
                end
              end
            end
          end
        end
      end
    end
  end
end
  while true do
    if (V3r > (TFv - 8)) then
      return 
    end
    local Vck = buffer["readu8"](H1P, (V3r + 7))
    V3r = (V3r + 1)
    local JHV = (((XL3 * ((((Vck - tfb)) % 256)))) % 256)
    if (ZJ1[(JHV + 1)] == 39) then
      local BI9 = 27529
      local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
      V3r = (V3r + 2)
      local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
      V3r = (V3r + 2)
      if (ZjG == 0) then
        return e2l(dCV, gkq, (k2s - 1))
      elseif (ZjG == 1) then
        return 
      else
        return e2l(dCV, gkq, ((gkq + ZjG) - 2))
      end
    else
      if (ZJ1[(JHV + 1)] == 106) then
        local Ejd = 61618
        local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
        V3r = (V3r + 2)
        local jTo = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
        V3r = (V3r + 2)
        local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
        V3r = (V3r + 2)
        local _bmB = dCV[gkq]
        local _sea
        if (ZjG == 0) then
          _sea = ((k2s - gkq) - 1)
        else
          _sea = (ZjG - 1)
        end
        return _bmB(e2l(dCV, (gkq + 1), (gkq + _sea)))
      else
        if (ZJ1[(JHV + 1)] == 131) then
          local G10 = 36012
          local ZjG = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
          V3r = (V3r + 2)
          local gkq = (((((buffer["readu8"](H1P, (V3r + 7)) + (buffer["readu8"](H1P, (V3r + 8)) * 256)) - Ko3((V3r - 1)))) % 65536))
          V3r = (V3r + 2)
          if (ZjG == 0) then
            return e2l(dCV, gkq, (k2s - 1))
          elseif (ZjG == 1) then
            return 
          else
            return e2l(dCV, gkq, ((gkq + ZjG) - 2))
          end
        else
          local nIc = (ZJ1[(JHV + 1)] or 0)
          if (nIc ~= 0) then
            Yhn(nIc)
          else
            return 
          end
        end
      end
    end
  end
end
    return KV3
  end
  local TBV_d = TBV()
  local KV3 = cpR(TBV_d[1], TBV_d[2], TBV_d[3], TBV_d[4], TBV_d[5], TBV_d[6], TBV_d[7], TBV_d[8], TBV_d[9], TBV_d[10], TBV_d[11], TBV_d[12], TBV_d[13], TBV_d[14], TBV_d[15], TBV_d[16], TBV_d[17], TBV_d[18], TBV_d[19], TBV_d[20], TBV_d[21], TBV_d[22], TBV_d[23], TBV_d[24], TBV_d[25], TBV_d[26], TBV_d[27], TBV_d[28])
  local Wq9, fbo = pcall(KV3, TBV_d[5][1], {})
  if Wq9 then
    return fbo
  else
    error(fbo, 0)
  end
end
  local function qqM(lJO, jbh)
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    local Pne = {}
    local oIv = {0, 0, 0, 0, 0, 0, 0, 0}
    local WpC = 0
    local hA6 = 1
    local KUi, men, qSB, YvY, Y4m, BvY, Mxp, kf6
    while true do
      KUi = jbh[hA6]
      hA6 = (hA6 + 1)
      if (KUi == 17) then
        men = (jbh[hA6] + (jbh[(hA6 + 1)] * 256))
        hA6 = (hA6 + 2)
        WpC = (WpC + 1)
        Pne[WpC] = men
      elseif (KUi == 18) then
        Pne[WpC] = nil
        WpC = (WpC - 1)
      elseif (KUi == 19) then
        qSB = Pne[WpC]
        WpC = (WpC + 1)
        Pne[WpC] = qSB
      elseif (KUi == 20) then
        qSB = Pne[WpC]
        Pne[WpC] = Pne[(WpC - 1)]
        Pne[(WpC - 1)] = qSB
      elseif (KUi == 21) then
        WpC = (WpC - 1)
        Pne[WpC] = (Pne[WpC] + Pne[(WpC + 1)])
      elseif (KUi == 22) then
        WpC = (WpC - 1)
        Pne[WpC] = (Pne[WpC] - Pne[(WpC + 1)])
      elseif (KUi == 23) then
        WpC = (WpC - 1)
        Pne[WpC] = (Pne[WpC] * Pne[(WpC + 1)])
      elseif (KUi == 24) then
        WpC = (WpC - 1)
        Pne[WpC] = (Pne[WpC] % Pne[(WpC + 1)])
      elseif (KUi == 25) then
        WpC = (WpC - 1)
        qSB = Pne[WpC]
        Y4m = Pne[(WpC + 1)]
        Pne[WpC] = ((bit32 and bit32["bxor"](qSB, Y4m)) or (((qSB + Y4m)) % 2))
      elseif (KUi == 26) then
        WpC = (WpC - 1)
        qSB = Pne[WpC]
        Y4m = Pne[(WpC + 1)]
        Pne[WpC] = ((bit32 and bit32["band"](qSB, Y4m)) or 0)
      elseif (KUi == 27) then
        WpC = (WpC - 1)
        qSB = Pne[WpC]
        Y4m = Pne[(WpC + 1)]
        Pne[WpC] = ((bit32 and bit32["bor"](qSB, Y4m)) or 0)
      elseif (KUi == 28) then
        WpC = (WpC - 1)
        qSB = Pne[WpC]
        Y4m = Pne[(WpC + 1)]
        Pne[WpC] = (math["floor"]((qSB * ((2 ^ Y4m)))) % 4294967296)
      elseif (KUi == 29) then
        WpC = (WpC - 1)
        qSB = Pne[WpC]
        Y4m = Pne[(WpC + 1)]
        Pne[WpC] = math["floor"]((qSB / ((2 ^ Y4m))))
      elseif (KUi == 30) then
        WpC = (WpC + 1)
        Pne[WpC] = oIv[(jbh[hA6] + 1)]
        hA6 = (hA6 + 1)
      elseif (KUi == 31) then
        oIv[(jbh[hA6] + 1)] = Pne[WpC]
        Pne[WpC] = nil
        WpC = (WpC - 1)
        hA6 = (hA6 + 1)
      elseif (KUi == 32) then
        BvY = jbh[hA6]
        Mxp = jbh[(hA6 + 1)]
        hA6 = (hA6 + 2)
        if (Mxp == 0) then
          WpC = (WpC + 1)
          Pne[WpC] = lJO[(BvY + 1)]()
        elseif (Mxp == 1) then
          Pne[WpC] = lJO[(BvY + 1)](Pne[WpC])
        else
          Pne[(WpC - 1)] = lJO[(BvY + 1)](Pne[(WpC - 1)], Pne[WpC])
          Pne[WpC] = nil
          WpC = (WpC - 1)
        end
      elseif (KUi == 33) then
        kf6 = ((jbh[hA6] + (jbh[(hA6 + 1)] * 256)) - 32768)
        hA6 = ((hA6 + 2) + kf6)
      elseif (KUi == 34) then
        kf6 = ((jbh[hA6] + (jbh[(hA6 + 1)] * 256)) - 32768)
        hA6 = (hA6 + 2)
        if (Pne[WpC] == 0) then
          hA6 = (hA6 + kf6)
        end
        Pne[WpC] = nil
        WpC = (WpC - 1)
      elseif (KUi == 35) then
        kf6 = ((jbh[hA6] + (jbh[(hA6 + 1)] * 256)) - 32768)
        hA6 = (hA6 + 2)
        if (Pne[WpC] ~= 0) then
          hA6 = (hA6 + kf6)
        end
        Pne[WpC] = nil
        WpC = (WpC - 1)
      elseif (KUi == 37) then
        return Pne[WpC]
      else
        WpC = 0
      end
    end
  end
  coroutine["wrap"](function()
  local function PSH()
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    return 
  end
  local xNp = "^\238\170\149N6;:>o\155\252\014w\219=\190r"
  local jbh = {}
  for YvY = 1, (#xNp) do
    local Y4m = string["byte"](xNp, YvY)
    jbh[YvY] = (((Y4m - ((((((((YvY - 1)) * 168) + 56126) + ((((YvY - 1)) * ((YvY - 1))) * 7))) % 256)))) % 256)
  end
  local lJO = {function(qSB)
  if (qSB == nil) then
    PSH()
    return 
  end
  local HSb = qSB(UfGmvE)
  if (HSb == nil) then
    PSH()
    return 
  end
  VMT[1] = HSb
  v5V = true
end}
  lJO[2] = rW5
  qqM(lJO, jbh)
  lJO = nil
  jbh = nil
  xNp = nil
end)()
  rW5 = nil
  local function TiG()
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    local K7Z = (VMT and VMT[1])
    if VMT then
      VMT[1] = nil
    end
    if (type(K7Z) ~= "table") then
      K7Z = {function()
  return 0
end, function()
  return 0
end, function()
  return 0
end, function()
  return 0
end, function()
  return 0
end, function()
  return 0
end, function()
  return 0
end, function()
  return 0
end, function()
  return 0
end, function()
  return 0
end, function()
  return 0
end, function()
  return 0
end, function()
  return 0
end, function()
  return 0
end, function()
  return 0
end}
    end
    local hvl = "m7rK4|@?+D)Pb8t&3u/FdsR!aqX%*ocy{x(el,CTv=p0gY$L:hkBQUVi;IWHEznjfw<A165O2M_J.Z#SG>}9N"
    local Z6j = {}
    for oMa = 1, (#hvl) do
      Z6j[string["byte"](hvl, oMa)] = (oMa - 1)
    end
    local Q2K = function(Bjj)
  local lA9 = (#Bjj)
  local ARG = buffer["create"]((math["floor"](((lA9 * 4) / 5)) + 8))
  local ct2 = 0
  local oMa = 1
  while (oMa <= lA9) do
    local xNx = ((lA9 - oMa) + 1)
    if (xNx > 5) then
      xNx = 5
    end
    if (xNx < 2) then
      break
    end
    local TZs = 0
    for AIo = 0, (xNx - 1) do
      TZs = ((TZs * 85) + Z6j[string["byte"](Bjj, (oMa + AIo))])
    end
    for AIo = xNx, 4 do
      TZs = ((TZs * 85) + 84)
    end
    local rq1 = (xNx - 1)
    if (rq1 >= 1) then
      buffer["writeu8"](ARG, ct2, (math["floor"]((TZs / 16777216)) % 256))
      ct2 = (ct2 + 1)
    end
    if (rq1 >= 2) then
      buffer["writeu8"](ARG, ct2, (math["floor"]((TZs / 65536)) % 256))
      ct2 = (ct2 + 1)
    end
    if (rq1 >= 3) then
      buffer["writeu8"](ARG, ct2, (math["floor"]((TZs / 256)) % 256))
      ct2 = (ct2 + 1)
    end
    if (rq1 >= 4) then
      buffer["writeu8"](ARG, ct2, (TZs % 256))
      ct2 = (ct2 + 1)
    end
    oMa = (oMa + 5)
  end
  return buffer["readstring"](ARG, 0, ct2)
end
    local pIv0 = {}
    pIv0[1] = xhu(130, 45)
    local wZZ = xhu(108, xhu(108, 57862))
    pIv0[2] = xhu(59, xhu(59, xhu(158, 51)))
    pIv0[3] = xhu(74, xhu(74, xhu(8, 117)))
    local vrQ = xhu(211, xhu(211, 40770))
    pIv0[4] = xhu(125, xhu(125, 221))
    pIv0[5] = xhu(18, xhu(225, 10))
    local T91 = xhu(8, xhu(8, 49021))
    pIv0[6] = xhu(187, xhu(253, 96))
    pIv0[7] = xhu(254, 34)
    pIv0[8] = xhu(113, xhu(113, xhu(90, 210)))
    local z35 = xhu(147, xhu(147, 54031))
    pIv0[9] = xhu(44, xhu(18, 155))
    local nTX = xhu(102, xhu(240, 19325))
    pIv0[10] = xhu(145, xhu(145, xhu(145, 66)))
    local CMT0 = (#pIv0)
    setmetatable(pIv0, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local Hl50 = {}
    Hl50[1] = xhu(144, xhu(144, xhu(146, 163)))
    Hl50[2] = xhu(196, xhu(196, 110))
    Hl50[3] = xhu(132, xhu(132, 190))
    Hl50[4] = xhu(10, xhu(10, 140))
    Hl50[5] = xhu(247, 164)
    Hl50[6] = xhu(56, xhu(56, xhu(224, 0)))
    local JgK = xhu(82, xhu(82, xhu(111, 56464)))
    Hl50[7] = xhu(214, xhu(6, 135))
    Hl50[8] = xhu(132, xhu(132, 47))
    Hl50[9] = xhu(47, 94)
    local OuD = xhu(152, xhu(231, 33186))
    Hl50[10] = xhu(116, 132)
    local WD8 = xhu(82, 53282)
    Hl50[11] = xhu(163, xhu(163, xhu(70, 212)))
    local aHJ = xhu(230, xhu(230, xhu(232, 31460)))
    Hl50[12] = xhu(127, 132)
    local Dgj = xhu(231, xhu(231, xhu(151, 12762)))
    Hl50[13] = xhu(216, xhu(216, xhu(70, 7)))
    Hl50[14] = xhu(26, 240)
    Hl50[15] = xhu(193, 80)
    local vDU = xhu(106, 62531)
    Hl50[16] = xhu(77, xhu(77, xhu(132, 7)))
    local plE0 = (#Hl50)
    setmetatable(Hl50, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local pIv1 = {}
    pIv1[1] = xhu(233, xhu(233, 35))
    pIv1[2] = xhu(100, xhu(239, 97))
    local Lcx = xhu(114, xhu(197, 52099))
    pIv1[3] = xhu(30, 228)
    pIv1[4] = xhu(48, 92)
    pIv1[5] = xhu(109, xhu(109, 237))
    pIv1[6] = xhu(140, 27)
    local AnL = xhu(2, xhu(2, 8982))
    pIv1[7] = xhu(182, xhu(156, 70))
    pIv1[8] = xhu(45, 126)
    pIv1[9] = xhu(198, xhu(198, 186))
    local hKE = xhu(28, 56050)
    pIv1[10] = xhu(139, 122)
    local s4M = xhu(137, xhu(33, 48))
    pIv1[11] = xhu(85, 182)
    local CMT1 = (#pIv1)
    setmetatable(pIv1, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local Hl51 = {}
    Hl51[1] = xhu(162, xhu(162, 122))
    Hl51[2] = xhu(131, xhu(131, 218))
    Hl51[3] = xhu(36, xhu(36, xhu(60, 183)))
    Hl51[4] = xhu(117, xhu(86, 127))
    Hl51[5] = xhu(236, 124)
    Hl51[6] = xhu(194, xhu(194, xhu(217, 244)))
    local s7N = xhu(217, xhu(60, 56091))
    local plE1 = (#Hl51)
    setmetatable(Hl51, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local pIv2 = {}
    pIv2[1] = xhu(37, xhu(37, 30))
    pIv2[2] = xhu(71, 28)
    pIv2[3] = xhu(155, xhu(33, 86))
    local wDg = xhu(194, 22841)
    pIv2[4] = xhu(102, xhu(215, 126))
    local FKC = xhu(237, 50406)
    local CMT2 = (#pIv2)
    setmetatable(pIv2, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local Hl52 = {}
    Hl52[1] = xhu(51, xhu(51, xhu(219, 105)))
    Hl52[2] = xhu(40, xhu(59, 121))
    local c5l = xhu(135, xhu(135, xhu(92, 7623)))
    Hl52[3] = xhu(103, xhu(103, xhu(59, 68)))
    local WNf = xhu(174, xhu(174, xhu(5, 36527)))
    Hl52[4] = xhu(95, xhu(60, 243))
    Hl52[5] = xhu(193, xhu(191, 233))
    Hl52[6] = xhu(184, xhu(184, 84))
    local plE2 = (#Hl52)
    setmetatable(Hl52, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local RFw = {}
    RFw[1] = {}
    RFw[1][3] = "\206\233\214\146\203C\007\245\160\254\028\130lb\144i\178:\232[A\240'\228"
    RFw[2] = {}
    RFw[2][2] = 0
    RFw[2][3] = "kn'0\224qe\015u\231L\176\204\166\170\188"
    RFw[2][4] = "c\246'\239\224\145e?m\175DB\204\222\170\180:x"
    RFw[2][7] = ((-(((xhu(13277838, K7Z[9](1, 21)) + ((((inf > 0) and 0) or 0)))))))
    RFw[3] = {}
    RFw[3][3] = "*\161\212\134\233\001qF\233\133I\151\1445IMpH\245\236p\221"
    RFw[3][10] = 1
    RFw[3][12] = "\026`\212\134\249b\129u\2337I\183\144\164"
    local YFw = {}
    YFw[1] = Q2K("cei8;LL%+")
    YFw[2] = Q2K("@iJIRyjJ(")
    YFw[3] = "i"
    YFw[4] = Q2K("fHAt5")
    YFw[5] = Q2K("?fBZYg|fZ")
    YFw[6] = Q2K("I5Qz&{Pb@")
    YFw[7] = Q2K("BxWpMq:}Y")
    YFw[8] = Q2K("Ft0VV8iIy")
    YFw[9] = Q2K("ud!0kby??")
    YFw[10] = Q2K("|IGUsm;ZN")
    YFw[11] = "1]"
    YFw[12] = Q2K("ukrOU#zU")
    YFw[13] = "\150\187"
    YFw[14] = Q2K("$Tjs!l!q")
    YFw[15] = "\137e\200"
    YFw[16] = "d\177"
    YFw[17] = "S\156"
    YFw[18] = "{\128"
    YFw[19] = "Y\167"
    YFw[20] = Q2K("#Q!fB:u")
    YFw[21] = Q2K("Zi2E|Ld")
    YFw[22] = Q2K("6q*4g$B")
    YFw[23] = Q2K("WV2,a,!")
    YFw[24] = "u\131i"
    YFw[25] = Q2K("nuZUUzfC>")
    YFw[26] = Q2K("AFT?C")
    YFw[27] = "\2396\244"
    YFw[28] = Q2K("/d.mUyFq0")
    YFw[29] = "B\134"
    YFw[30] = Q2K("X/;V6|<")
    YFw[31] = Q2K("Un:lk")
    YFw[32] = Q2K("C0:_yxl")
    local Lmo = function(Bvr, IsZ)
  local RMU = ((((((Bvr * 2654435) + (IsZ * 40503)) + (3988760 * 7919)) + 17)) % 16777216)
  RMU = ((((RMU * 2654435) + 97)) % 16777216)
  RMU = (((RMU + math["floor"]((RMU / 8192)))) % 16777216)
  return RMU
end
    for Nax = 1, 3 do
      setmetatable(RFw[Nax], {["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end})
    end
    setmetatable(RFw, {["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end})
    local aHH = {}
    do
      local TSl = Q2K("(XGl,61Z#I!;Ng#H=xd38;I_,hv}$EKo4?mT8,zF_}n%,*5ZNEfiU_9/0auuV%<Gg+&$*Ig%y&NGbq&sxNU%C66C!5!;JC#H=p!R8c%ygh=@0EK7nKGpygj%_}Oc$*5H2Wfiuk>/gC9XV%I_C+&i,Wg%8$?GP$z&(V8pp66P|_!;JC#H=aPu8y|MBh=@0WKr8F8T8*i&_}na=*2U)_fiukS/0aoFV}DQ;+&$yIgVvs}4aa;x(XOx,O+u?}!;J=#H1BCsde{|Ih1ahHKo8DST&A!,_}OxT*51>WfiD{u/0&t&V%Tn,+&fvHgVva9|JJ3C(XOlC5Po+j!H;q/H=xu&8oTO,hv9xNK7nmSTviAu_}naf*5H2IfiX;>/5pCsj}rZw+pM,IgVh/GGt2_YxNU%,6j")
      local Vzz = 1
      local function Wm5()
        ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
        local MbC = (((string["byte"](TSl, Vzz) - K7Z[12](Vzz, 92, 51))) % 256)
        Vzz = (Vzz + 1)
        return MbC
      end
      local function jkv()
        ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
        while (Vzz <= (#TSl)) do
          local MbC = Wm5()
          if (MbC == 0) then
            local tbm, HTW, EB1, R4Y = Wm5(), Wm5(), Wm5(), Wm5()
            aHH[((#aHH) + 1)] = {0, (tbm + (HTW * 256)), (EB1 + (R4Y * 256))}
          else
            local EB1 = (Wm5() + (Wm5() * 256))
            local R4Y = {1}
            for pyj = 1, EB1 do
              local tbm, HTW = Wm5(), Wm5()
              local B0U, b9R = Wm5(), Wm5()
              local EDf, hzb = Wm5(), Wm5()
              local LoR, n1E = Wm5(), Wm5()
              local EHC, QV4 = Wm5(), Wm5()
              R4Y[(pyj + 1)] = {(tbm + (HTW * 256)), (((B0U + (b9R * 256))) + (((EDf + (hzb * 256))) * 65536)), (LoR + (n1E * 256)), (EHC + (QV4 * 256))}
            end
            aHH[((#aHH) + 1)] = R4Y
          end
        end
      end
      local hje = pcall(jkv)
      if (not hje) then
        aHH = {}
      end
    end
    setmetatable(aHH, {["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end})
    local function NLz(GJE, IYw, fim)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      local Goo = buffer["create"]((#GJE))
      for Nax = 1, (#GJE) do
        local Lei = (Nax - 1)
        local aqr = string["byte"](GJE, Nax)
        local BCi
        if (IYw == 1) then
          BCi = xhu(((((((math["floor"](((aqr) / 64)) + (((((aqr) * 4)) % 256)))) - ((((Hl50[((Lei % plE0) + 1)] + (((((Lei * 239714) + 446850) + K7Z[11](fim))) % 256)))) % 256))) % 256)), xhu(pIv0[((Lei % CMT0) + 1)], (((((Lei * 308096) + 68374) + K7Z[10](fim))) % 256)))
        elseif (IYw == 2) then
          BCi = xhu(((((((math["floor"](((aqr) / 8)) + (((((aqr) * 32)) % 256)))) - ((((Hl51[((Lei % plE1) + 1)] + (((((Lei * 100501) + 895368) + K7Z[11](fim))) % 256)))) % 256))) % 256)), xhu(pIv1[((Lei % CMT1) + 1)], (((((Lei * 444162) + 403112) + K7Z[10](fim))) % 256)))
        elseif (IYw == 3) then
          BCi = xhu(((((((math["floor"](((aqr) / 16)) + (((((aqr) * 16)) % 256)))) - ((((Hl52[((Lei % plE2) + 1)] + (((((Lei * 440503) + 30939) + K7Z[11](fim))) % 256)))) % 256))) % 256)), xhu(pIv2[((Lei % CMT2) + 1)], (((((Lei * 449521) + 851707) + K7Z[10](fim))) % 256)))
        end
        buffer["writeu8"](Goo, Lei, BCi)
      end
      return buffer["readstring"](Goo, 0, (#GJE))
    end
    local qWs
    qWs = function(IsZ, Bvr)
  local pPR = aHH[IsZ]
  if (not pPR) then
    return nil
  end
  if (pPR[1] == 0) then
    return RFw[pPR[2]][pPR[3]]
  end
  local RMU = Lmo(Bvr, IsZ)
  local Ojb = {}
  for VoI = 2, (#pPR) do
    local IXk = pPR[VoI]
    if (IXk[1] == Bvr) then
      for sdy = 0, (IXk[3] - 1) do
        local rXz = ((IXk[2] + sdy) + 1)
        Ojb[((#Ojb) + 1)] = NLz(YFw[rXz], ((((IXk[4] + sdy)) % 3) + 1), RMU)
      end
    end
  end
  return table["concat"](Ojb)
end
    local aYu = {}
    aYu[1] = xhu(90, xhu(156, 63))
    local i0L = xhu(223, xhu(223, xhu(100, 13671)))
    aYu[2] = xhu(156, xhu(89, 86))
    aYu[3] = xhu(158, xhu(158, xhu(93, 220)))
    aYu[4] = xhu(86, xhu(206, 120))
    local Dew = xhu(32, xhu(32, 2872))
    aYu[5] = xhu(59, xhu(24, 21))
    aYu[6] = xhu(37, xhu(79, 5))
    aYu[7] = xhu(234, xhu(234, xhu(48, 79)))
    aYu[8] = xhu(99, 134)
    local iCe = xhu(239, 62389)
    aYu[9] = xhu(72, xhu(72, 222))
    aYu[10] = xhu(201, 153)
    local Blp = xhu(197, xhu(197, xhu(6, 52137)))
    aYu[11] = xhu(133, xhu(133, 86))
    aYu[12] = xhu(138, xhu(138, 1))
    aYu[13] = xhu(203, xhu(189, 210))
    aYu[14] = xhu(155, xhu(20, 93))
    local CRG = xhu(101, xhu(101, 29042))
    aYu[15] = xhu(49, xhu(49, 171))
    local hY7 = xhu(54, 59230)
    local arn = (#aYu)
    setmetatable(aYu, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local HlN = {}
    HlN[1] = xhu(190, 135)
    HlN[2] = xhu(98, xhu(98, 103))
    HlN[3] = xhu(209, xhu(209, xhu(91, 182)))
    local sRL = xhu(233, xhu(233, xhu(146, 22619)))
    HlN[4] = xhu(86, xhu(249, 14))
    HlN[5] = xhu(38, xhu(38, 131))
    local FVC = xhu(28, 5807)
    HlN[6] = xhu(211, xhu(211, xhu(3, 78)))
    HlN[7] = xhu(199, xhu(199, 113))
    HlN[8] = xhu(8, xhu(91, 130))
    HlN[9] = xhu(209, xhu(40, 208))
    HlN[10] = xhu(148, xhu(148, xhu(15, 194)))
    HlN[11] = xhu(174, xhu(174, 30))
    local ivn = xhu(64, 12078)
    HlN[12] = xhu(178, 9)
    local bOu = xhu(21, xhu(21, 29837))
    HlN[13] = xhu(180, xhu(180, xhu(248, 25)))
    local Y7o = xhu(240, xhu(41, 59697))
    HlN[14] = xhu(255, xhu(255, xhu(6, 214)))
    local hDB = xhu(79, xhu(79, 52390))
    local Sp8 = (#HlN)
    setmetatable(HlN, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local bU2 = {}
    bU2[1] = 0
    bU2[2] = 128
    bU2[3] = 1
    bU2[4] = 129
    bU2[5] = 2
    bU2[6] = 130
    bU2[7] = 3
    bU2[8] = 131
    bU2[9] = 4
    bU2[10] = 132
    bU2[11] = 5
    bU2[12] = 133
    bU2[13] = 6
    bU2[14] = 134
    bU2[15] = 7
    bU2[16] = 135
    bU2[17] = 8
    bU2[18] = 136
    bU2[19] = 9
    bU2[20] = 137
    bU2[21] = 10
    bU2[22] = 138
    bU2[23] = 11
    bU2[24] = 139
    bU2[25] = 12
    bU2[26] = 140
    bU2[27] = 13
    bU2[28] = 141
    bU2[29] = 14
    bU2[30] = 142
    bU2[31] = 15
    bU2[32] = 143
    bU2[33] = 16
    bU2[34] = 144
    bU2[35] = 17
    bU2[36] = 145
    bU2[37] = 18
    bU2[38] = 146
    bU2[39] = 19
    bU2[40] = 147
    bU2[41] = 20
    bU2[42] = 148
    bU2[43] = 21
    bU2[44] = 149
    bU2[45] = 22
    bU2[46] = 150
    bU2[47] = 23
    bU2[48] = 151
    bU2[49] = 24
    bU2[50] = 152
    bU2[51] = 25
    bU2[52] = 153
    bU2[53] = 26
    bU2[54] = 154
    bU2[55] = 27
    bU2[56] = 155
    bU2[57] = 28
    bU2[58] = 156
    bU2[59] = 29
    bU2[60] = 157
    bU2[61] = 30
    bU2[62] = 158
    bU2[63] = 31
    bU2[64] = 159
    bU2[65] = 32
    bU2[66] = 160
    bU2[67] = 33
    bU2[68] = 161
    bU2[69] = 34
    bU2[70] = 162
    bU2[71] = 35
    bU2[72] = 163
    bU2[73] = 36
    bU2[74] = 164
    bU2[75] = 37
    bU2[76] = 165
    bU2[77] = 38
    bU2[78] = 166
    bU2[79] = 39
    bU2[80] = 167
    bU2[81] = 40
    bU2[82] = 168
    bU2[83] = 41
    bU2[84] = 169
    bU2[85] = 42
    bU2[86] = 170
    bU2[87] = 43
    bU2[88] = 171
    bU2[89] = 44
    bU2[90] = 172
    bU2[91] = 45
    bU2[92] = 173
    bU2[93] = 46
    bU2[94] = 174
    bU2[95] = 47
    bU2[96] = 175
    bU2[97] = 48
    bU2[98] = 176
    bU2[99] = 49
    bU2[100] = 177
    bU2[101] = 50
    bU2[102] = 178
    bU2[103] = 51
    bU2[104] = 179
    bU2[105] = 52
    bU2[106] = 180
    bU2[107] = 53
    bU2[108] = 181
    bU2[109] = 54
    bU2[110] = 182
    bU2[111] = 55
    bU2[112] = 183
    bU2[113] = 56
    bU2[114] = 184
    bU2[115] = 57
    bU2[116] = 185
    bU2[117] = 58
    bU2[118] = 186
    bU2[119] = 59
    bU2[120] = 187
    bU2[121] = 60
    bU2[122] = 188
    bU2[123] = 61
    bU2[124] = 189
    bU2[125] = 62
    bU2[126] = 190
    bU2[127] = 63
    bU2[128] = 191
    bU2[129] = 64
    bU2[130] = 192
    bU2[131] = 65
    bU2[132] = 193
    bU2[133] = 66
    bU2[134] = 194
    bU2[135] = 67
    bU2[136] = 195
    bU2[137] = 68
    bU2[138] = 196
    bU2[139] = 69
    bU2[140] = 197
    bU2[141] = 70
    bU2[142] = 198
    bU2[143] = 71
    bU2[144] = 199
    bU2[145] = 72
    bU2[146] = 200
    bU2[147] = 73
    bU2[148] = 201
    bU2[149] = 74
    bU2[150] = 202
    bU2[151] = 75
    bU2[152] = 203
    bU2[153] = 76
    bU2[154] = 204
    bU2[155] = 77
    bU2[156] = 205
    bU2[157] = 78
    bU2[158] = 206
    bU2[159] = 79
    bU2[160] = 207
    bU2[161] = 80
    bU2[162] = 208
    bU2[163] = 81
    bU2[164] = 209
    bU2[165] = 82
    bU2[166] = 210
    bU2[167] = 83
    bU2[168] = 211
    bU2[169] = 84
    bU2[170] = 212
    bU2[171] = 85
    bU2[172] = 213
    bU2[173] = 86
    bU2[174] = 214
    bU2[175] = 87
    bU2[176] = 215
    bU2[177] = 88
    bU2[178] = 216
    bU2[179] = 89
    bU2[180] = 217
    bU2[181] = 90
    bU2[182] = 218
    bU2[183] = 91
    bU2[184] = 219
    bU2[185] = 92
    bU2[186] = 220
    bU2[187] = 93
    bU2[188] = 221
    bU2[189] = 94
    bU2[190] = 222
    bU2[191] = 95
    bU2[192] = 223
    bU2[193] = 96
    bU2[194] = 224
    bU2[195] = 97
    bU2[196] = 225
    bU2[197] = 98
    bU2[198] = 226
    bU2[199] = 99
    bU2[200] = 227
    bU2[201] = 100
    bU2[202] = 228
    bU2[203] = 101
    bU2[204] = 229
    bU2[205] = 102
    bU2[206] = 230
    bU2[207] = 103
    bU2[208] = 231
    bU2[209] = 104
    bU2[210] = 232
    bU2[211] = 105
    bU2[212] = 233
    bU2[213] = 106
    bU2[214] = 234
    bU2[215] = 107
    bU2[216] = 235
    bU2[217] = 108
    bU2[218] = 236
    bU2[219] = 109
    bU2[220] = 237
    bU2[221] = 110
    bU2[222] = 238
    bU2[223] = 111
    bU2[224] = 239
    bU2[225] = 112
    bU2[226] = 240
    bU2[227] = 113
    bU2[228] = 241
    bU2[229] = 114
    bU2[230] = 242
    bU2[231] = 115
    bU2[232] = 243
    bU2[233] = 116
    bU2[234] = 244
    bU2[235] = 117
    bU2[236] = 245
    bU2[237] = 118
    bU2[238] = 246
    bU2[239] = 119
    bU2[240] = 247
    bU2[241] = 120
    bU2[242] = 248
    bU2[243] = 121
    bU2[244] = 249
    bU2[245] = 122
    bU2[246] = 250
    bU2[247] = 123
    bU2[248] = 251
    bU2[249] = 124
    bU2[250] = 252
    bU2[251] = 125
    bU2[252] = 253
    bU2[253] = 126
    bU2[254] = 254
    bU2[255] = 127
    bU2[256] = 255
    local dZT = {}
    local pLn = 16491416
    local i8d = Q2K("dD,Q;SD<MVTGk,?dpEgYX3Fh+t3xlERC*0>?wwXA5xzEehpYM5jpxK/$6=?Z@588f&przcL$UqE&1MnQBN_;x(49XDDw*OPAKa:+y0u,djpEmeBaUUAQRcVMy(Z&ow6UyZt&;)JWBFu_ZDiV?MMewNI}GV>Y._j32N@}Y2}V8pupL341$fpK=<6pt8(Tba$PuSipr4cYpV;k,EcR.vS+/Ce+2+Aa<tSDm0s&;EX%vn;w*h3ob)|VH1wnBbAm,Ukkf%Hu%nKk+?0=P+H1Y_mTCtYAZtvK0waL)Mn0*<oYVt3Ku|YbTSgQ!G8MJ}xPrqcuU)F<}ZGDwn00{ie+.I+dtX_.wgnb.StrEY>4nd$/kPi1y|_li9UAU3%$=uX9oucmq81zt,Yw>)46HYffBAZQGgBA@WITdGe%pe?hPo21O}P}jT,cmW=>c)fDsXwr*E=GTbROCdIUpE>PgJ$vr{wNQokx>%2eg}.J7qwr#@FM6,qCXid0qR9XV%RgMe>ZpRz0.s<+O$@.wE!dZ/2K,>6pLo0hQP;N6R}DZ.poQw3Gi}xSG/7.z8e<(XM<|w6@V!{)Y>dC)ZynD>+tC5KQG9nb(p;lcF:yM6AvOeUt8iTcLEENSdM%+5}uyk5hC4OuJh(mZ<RrHMVT(PCj*Ix__%o2ctbS/8Z0hL_Q|<v;VMf/z53#&_2Tbzf|z$2($_Wq,{s>X>NYh#H;6gp_2QMxVUOZRg@S:xpih!i_7.,U)Kibt88Bom.QB62P26<8qa06R)i*.JWYmRd;Ul;5Xl:}++2M7(&m0Cm}d,m}=QmnIxWE?=r>5eM@OJTl<De/pPB+GKvha)1,l2_5BdgJSg.AGbTpS:BIYH.1BK?a{+k{LPe1ka|o,Wrz{6ZKQvOD*pumx9DdCDGZH?#vU=Gx*b)BQnbk{#/sgA.otd6fcp%rQp}>cecN$ap@zfO)DRATefP2N}as;6)u2xx/06Z)+4AD;4E:Q<ci}O&b7d|k3T1Xhx{r|)h@+)va=mGns+c6&dDWII}5qeO2>g|r?&|(NCe@%!m;<Du9jb/.?SUAYtTG")
    dZT[1] = {["jct"] = xhu(106, xhu(106, xhu(189, 6327107))), ["qFg"] = xhu(136, xhu(136, 10779369)), ["o8V"] = (function()
  local fcH = {}
  fcH[1] = xhu(29, 4238852)
  fcH[2] = xhu(9, xhu(9, xhu(17, 2727845)))
  fcH[3] = xhu(243, xhu(40, 1257301))
  fcH[4] = xhu(131, 16523680)
  fcH[5] = xhu(9, xhu(9, xhu(239, 15052816)))
  fcH[6] = xhu(239, xhu(223, 13542050))
  return fcH
end)(), ["iqg"] = xhu(24, xhu(102, 12290212)), ["U5w"] = xhu(188, xhu(208, 7797658)), ["bFX"] = xhu(171, 4289), ["WOv"] = {140, 75, 144}, ["b7N"] = xhu(23, xhu(23, 10813)), ["on1"] = xhu(39, 9308782), ["UBU"] = xhu(124, xhu(124, xhu(205, 19774))), ["v6o"] = true}
    dZT[2] = {["o8V"] = (function()
  local rd1 = {}
  return rd1
end)(), ["qFg"] = xhu(158, xhu(158, xhu(46, 10779145))), ["gvY"] = xhu(159, xhu(159, xhu(93, 19))), ["BOj"] = xhu(73, xhu(73, xhu(246, 64002))), ["U5w"] = xhu(228, 7797560), ["on1"] = xhu(166, xhu(187, 9308757)), ["Xjw"] = {214}, ["jct"] = xhu(67, xhu(67, 6327105)), ["iqg"] = xhu(52, 12290161), ["zND"] = {174, 137, 121}, ["spk"] = xhu(72, xhu(72, xhu(105, 38468))), ["QZ1"] = xhu(224, xhu(224, xhu(55, 26)))}
    dZT[3] = {["U5w"] = xhu(68, xhu(15, 7797745)), ["pOl"] = xhu(78, 23238), ["o8V"] = (function()
  local t0A = {}
  return t0A
end)(), ["iqg"] = xhu(90, xhu(90, 12290090)), ["pMW"] = xhu(166, xhu(166, xhu(28, 214))), ["jct"] = xhu(162, xhu(12, 6327226)), ["qFg"] = xhu(44, 10779390), ["on1"] = xhu(158, xhu(158, xhu(186, 9308913))), ["PTN"] = xhu(166, xhu(166, xhu(18, 33167)))}
    dZT[4] = {["njo"] = xhu(178, xhu(245, 21558)), ["d25"] = xhu(63, xhu(63, xhu(104, 1174))), ["ici"] = {}, ["qFg"] = xhu(30, xhu(128, 10779293)), ["U5w"] = xhu(234, xhu(27, 7797649)), ["PCJ"] = xhu(51, xhu(64, 30671)), ["o8V"] = (function()
  local KOl = {}
  return KOl
end)(), ["Kz3"] = xhu(172, xhu(217, 58266)), ["dJo"] = {75}, ["iqg"] = xhu(81, xhu(81, 12290382)), ["jct"] = xhu(156, xhu(156, 6327071)), ["on1"] = xhu(62, xhu(62, xhu(131, 9308873)))}
    dZT[5] = {["on1"] = xhu(9, xhu(9, 9308749)), ["zqV"] = false, ["iqg"] = xhu(192, xhu(192, 12290771)), ["jct"] = xhu(29, xhu(29, xhu(187, 6327129))), ["Cwb"] = xhu(72, xhu(72, 102)), ["U5w"] = xhu(183, 7797753), ["o8V"] = (function()
  local zg0 = {}
  return zg0
end)(), ["qFg"] = xhu(104, xhu(104, 10779143))}
    dZT[6] = {["lAy"] = {}, ["on1"] = xhu(5, 9308745), ["o8V"] = (function()
  local EIz = {}
  return EIz
end)(), ["b0B"] = xhu(87, xhu(87, xhu(151, 7794))), ["rUk"] = {161, 117, 252}, ["U5w"] = xhu(1, xhu(90, 7797615)), ["KqG"] = {}, ["jct"] = xhu(241, xhu(234, 6327214)), ["iqg"] = xhu(105, xhu(105, xhu(63, 12290719))), ["NiU"] = xhu(59, xhu(33, 66)), ["qFg"] = xhu(112, xhu(112, 10779219))}
    dZT[7] = {["on1"] = xhu(115, xhu(115, 9308751)), ["U5w"] = xhu(168, xhu(168, xhu(3, 7797521))), ["iqg"] = xhu(115, xhu(115, xhu(210, 12290711))), ["wFS"] = false, ["o8V"] = (function()
  local w5y = {}
  return w5y
end)(), ["IQE"] = xhu(159, xhu(159, xhu(89, 231))), ["jct"] = xhu(138, 6327282), ["lwP"] = true, ["Dan"] = xhu(35, 21977), ["FCT"] = xhu(173, 37522), ["qFg"] = xhu(62, xhu(62, 10779136))}
    setmetatable(dZT, {["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end})
    local Lhl = "\000\000\000|\000\000\144\154HCLf{w\140\000\000\000\000\000%>\000O\142\000\000\139\153\004\145$\137\000Q6\000\134\000\000\\\0285\0001}\016\000\000j\136Z\015!\000\000\000\000\129G\000\000\0007S=r\000\000\000a\131\000<\000k\000\000\000\000:\151z\000\000\000\000\000e\"\027\023\000\000\011m9cRx\031\000\000\000\005\000&\147u\000\000\000K\000\000hI)\000W\000-\000\152\128\000s\127/\000?q;\007\000\020_\000\000\t*\000'\014\000\000\000b^\000\000,\149\024\030\018Yn\000\000V(0\143\0008\000\000\008\029\022\000\025\000\133\000 \135\000\000\000Dt\000\000i\132o\000\019\000gdE.\0013\000v\130\000\000\012\006\026\000A\0004\021F\000N\1412\000X\000\003\000M[y\000\000\000\138U\150`\000J#\000\002\n\000\000\r\146T\000pP\155@]\000\000\017~l+\000\148B"
    return {K7Z, RFw, aHH, qWs, dZT, aYu, arn, HlN, Sp8, i8d, pLn, Lhl, bU2, 39, 809, 848, 789, 51, 2, 128, 75457, 832341, 376016, 787515, 3, 0, 2, 7}
  end
  if v5V then
    local TiG_d = TiG()
    local ivl = g1s(TiG_d[1], TiG_d[2], TiG_d[3], TiG_d[4], TiG_d[5], TiG_d[6], TiG_d[7], TiG_d[8], TiG_d[9], TiG_d[10], TiG_d[11], TiG_d[12], TiG_d[13], TiG_d[14], TiG_d[15], TiG_d[16], TiG_d[17], TiG_d[18], TiG_d[19], TiG_d[20], TiG_d[21], TiG_d[22], TiG_d[23], TiG_d[24], TiG_d[25], TiG_d[26], TiG_d[27], TiG_d[28])
    local WY9 = table["pack"](ivl, TiG_d[5][1], {})
    return WY9[1](WY9[2], WY9[3])
  end
end)()