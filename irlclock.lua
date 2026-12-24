_addon.name = 'irlclock'
_addon.author = 'Ulli'
_addon.version = '1.4'
_addon.commands = { 'irlclock' }

local config = require('config')
local texts = require('texts')

local defaults = {
    mode = '12',       -- '12' or '24'
    seconds = true,    -- true = show seconds, false = HH:MM
    pos = { x = -180, y = 10 },
    text = { size = 11, font = 'Consolas', alpha = 230 },
    bg = { alpha = 120 },
    flags = { right = true, draggable = true },
}

local settings = config.load(defaults)
local clock_box = texts.new('${label}', settings)
local last_label = ''

local function format_time()
    if settings.mode == '24' then
        return os.date(settings.seconds and '%H:%M:%S' or '%H:%M')
    end
    return os.date(settings.seconds and '%I:%M:%S %p' or '%I:%M %p')
end

local function refresh_clock(force)
    local now = format_time()
    if force or now ~= last_label then
        last_label = now
        clock_box.label = now
    end
    clock_box:show()
end

local function set_mode(mode)
    if mode ~= '12' and mode ~= '24' then
        windower.add_to_chat(207, '[irlclock] Use //irlclock 12, //irlclock 24, //irlclock toggle, or //irlclock seconds')
        return
    end
    settings.mode = mode
    config.save(settings)
    refresh_clock(true)
    windower.add_to_chat(207, ('[irlclock] %s-hour mode'):format(mode))
end

local function toggle_seconds()
    settings.seconds = not settings.seconds
    config.save(settings)
    refresh_clock(true)
    windower.add_to_chat(207, ('[irlclock] Seconds %s'):format(settings.seconds and 'ON' or 'OFF'))
end

windower.register_event('load', function()
    refresh_clock(true)
end)

windower.register_event('time change', function()
    refresh_clock(false)
end)

windower.register_event('addon command', function(cmd)
    cmd = (cmd or ''):lower()
    if cmd == '12' or cmd == '24' then
        set_mode(cmd)
    elseif cmd == 'toggle' then
        set_mode(settings.mode == '24' and '12' or '24')
    elseif cmd == 'seconds' or cmd == 'sec' then
        toggle_seconds()
    else
        windower.add_to_chat(207, '[irlclock] //irlclock 12 | //irlclock 24 | //irlclock toggle | //irlclock seconds')
    end
end)

windower.register_event('mouse', function(type, x, y, delta, blocked)
    if blocked or type ~= 1 then return end
    if clock_box:hover(x, y) then
        set_mode(settings.mode == '24' and '12' or '24')
        return true
    end
end)

-- 1s fallback timer in case Vana'diel time change is throttled/paused
local function tick()
    refresh_clock(false)
    coroutine.schedule(tick, 1)
end

coroutine.schedule(tick, 1)
