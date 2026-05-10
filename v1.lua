-- Create: Astral Storage Checker
-- Requirements: ComputerCraft + AE2 (or similar inventory)
local monitorSide = "top" -- Side of computer the monitor is on
local storageSide = "left" -- Side of computer the storage/modem is on

-- Wrap peripherals
local monitor = peripheral.wrap(monitorSide)
local storage = peripheral.wrap(storageSide)

if not monitor then error("Monitor not found on " .. monitorSide) end
if not storage then error("Storage not found on " .. storageSide) end

monitor.setTextScale(1)
monitor.clear()

local function updateDisplay()
    monitor.clear()
    monitor.setCursorPos(1, 1)
    monitor.write("--- Storage Status ---")

    -- Check if it's an AE2 Terminal
    if storage.listItems then
        local items = storage.listItems()
        local totalItems = 0
        for _, item in pairs(items) do
            totalItems = totalItems + item.amount
        end
        
        monitor.setCursorPos(1, 3)
        monitor.write("Total Items: " .. totalItems)
        
    -- Check if it's a basic inventory (e.g., barrel/chest)
    elseif storage.size then
        local used = 0
        local total = storage.size()
        
        for i=1, total do
            if storage.getItemDetail(i) then
                used = used + 1
            end
        end
        
        local percentage = math.floor((used / total) * 100)
        monitor.setCursorPos(1, 3)
        monitor.write("Usage: " .. used .. "/" .. total)
        monitor.setCursorPos(1, 4)
        monitor.write("Percent: " .. percentage .. "%")
    else
        monitor.write("Unknown Storage")
    end
end

-- Main Loop
while true do
    pcall(updateDisplay)
    sleep(5) -- Update every 5 seconds
end
