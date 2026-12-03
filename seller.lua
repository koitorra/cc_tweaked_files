-- seller.lua: animatronic shop keeper

local poses = require("poses")

-- Settings
local RANGE = 5          -- detection radius, blocks
local CHECK_EVERY = 1    -- seconds between player scans
local GREET_TIME = 3     -- seconds to hold the greet pose
local PREFIX = "Seller"  -- name in chat brackets

-- Peripherals
local anim = peripheral.find("animatronic")
local chat = peripheral.find("chat_box")
local detector = peripheral.find("player_detector")
if not (anim and chat and detector) then
  error("Need animatronic, chat_box and player_detector")
end

-- Apply a pose by name
local function applyPose(name)
  local pose = poses[name]
  if not pose then
    print("Unknown pose: " .. tostring(name))
    return
  end

  anim.setFace(pose.face)
  anim.setHeadRot(table.unpack(pose.head))
  anim.setBodyRot(table.unpack(pose.body))
  anim.setLeftArmRot(table.unpack(pose.leftArm))
  anim.setRightArmRot(table.unpack(pose.rightArm))
  anim.push()
end

-- Send a private chat message to one player
local function say(player, text)
  local ok, err = chat.sendMessageToPlayer(text, player, PREFIX)
  if not ok then
    print("Chat error: " .. tostring(err))
  end
end

-- Turn a list {"a", "b"} into a set {a = true, b = true}
local function toSet(list)
  local set = {}
  for _, name in ipairs(list) do
    set[name] = true
  end
  return set
end

-- State
local nearby = {}                           -- players seen on last scan
local scanTimer = os.startTimer(CHECK_EVERY)
local idleTimer = nil

applyPose("idle")
print("Seller is running. Hold Ctrl+T to stop.")

-- Main loop
while true do
  local event, id = os.pullEvent("timer")

  if id == scanTimer then
    local current = toSet(detector.getPlayersInRange(RANGE))

    -- Who came?
    for name in pairs(current) do
      if not nearby[name] then
        print("Came: " .. name)
        say(name, "Hello, " .. name .. "! Welcome to the armory.")
        applyPose("greet")
        idleTimer = os.startTimer(GREET_TIME)
      end
    end

    -- Who left?
    for name in pairs(nearby) do
      if not current[name] then
        print("Left: " .. name)
        say(name, "Goodbye, " .. name .. "!")
      end
    end

    nearby = current
    scanTimer = os.startTimer(CHECK_EVERY)

  elseif id == idleTimer then
    applyPose("idle")
    idleTimer = nil
  end
end
