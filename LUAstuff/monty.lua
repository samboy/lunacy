#!/usr/bin/env lunacy

-- Monty Hall problem.  To be explicit:
-- Monty Hall is required to show a donkey after the contestant chooses a
-- door
-- Monty Hall is required to always give the contestant a choice to switch
-- doors

if #arg == 1 then
  math.randomseed(arg[1])
end

winIfKeep = 0
winIfSwitch = 0
for counter=0,9999 do
  -- The door with the prize
  prize = math.random(3)
  -- The door the contestant chooses
  choice = math.random(3)
  -- Choose a door to reveal.  We just randomly choose a door until
  -- we have one which isn’t the prize nor contestant’s choice
  for try=0,999 do
    reveal = math.random(3)
    if reveal ~= prize and reveal ~= choice then break end
  end
  if reveal == prize or reveal == choice then 
    print("Aieeee!")
    break
  end
  -- Let’s see which door is the switch door
  for try=1,3 do
    if try ~= reveal and try ~= choice then
      switch = try
    end
  end
  if switch == prize then winIfSwitch = winIfSwitch + 1 end
  if choice == prize then winIfKeep = winIfKeep + 1 end
end

print("Wins if switch",winIfSwitch,"Wins if keep",winIfKeep)

