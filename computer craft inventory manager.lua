-- Container Fill Bar Display
-- Put this on a ComputerCraft computer

local monitor = peripheral.find("monitor")
local container = peripheral.find("inventory")

if not monitor then
    error("No monitor found")
end

if not container then
    error("No inventory/container found")
end

monitor.setTextScale(1)
monitor.clear()

local function getFillPercent()
    local size = container.size()
    local usedSlots = 0

    for slot = 1, size do
        local item = container.getItemDetail(slot)
        if item then
            usedSlots = usedSlots + 1
        end
    end

    return usedSlots / size
end

local function drawBar(percent)
    monitor.clear()

    local w, h = monitor.getSize()
    local barWidth = w - 4
    local filled = math.floor(barWidth * percent)

    monitor.setCursorPos(2, 2)
    monitor.write("Container Fill")

    monitor.setCursorPos(2, 4)
    monitor.write("[")

    for i = 1, barWidth do
        if i <= filled then
            monitor.write("#")
        else
            monitor.write("-")
        end
    end

    monitor.write("]")

    monitor.setCursorPos(2, 6)
    monitor.write(math.floor(percent * 100) .. "% full")
end

while true do
    local percent = getFillPercent()
    drawBar(percent)
    sleep(2)
end