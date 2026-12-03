-- seller.lua: animatronic shop keeper

-- 1. Load pose table from poses.lua
local poses = require("poses")

-- 2. Find the animatronic once at start
local anim = peripheral.find("animatronic")
if not anim then
  error("Animatronic not found")
end

-- 3. Apply a pose by name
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

-- 4. Test: show all poses one by one
local order = {"greet", "think", "sad", "idle"}
for _, name in ipairs(order) do
  print("Pose: " .. name)
  applyPose(name)
  sleep(2)
end
