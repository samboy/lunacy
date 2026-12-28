#!/usr/bin/env lunacy

-- A "Monty Hall" variant problem minmized to fit in a tweet.
-- In this variant, Monty can reveal a goat behind the door 
-- the player chooses
-- Make tweet with `grep -v '#'`

--# Set the wins if keep/switch
k=0
s=0
--# Shortcut to make tweet smaller
z=math.random
--# 1,000 runs
for a=0,999 do
--# Prize door is one of three doors
p=z(3)
--# As is the door the player chooses
c=z(3)
--# Now, we randomly choose a door which isn’t the prize door
--# 100 runs to ensure we choose a door besides the prize door
for t=0,99 do
r=z(3)
if r~=p then break end
end
--# The “switch” door is the door the player didn’t choose nor
--# the door with the revealed donkey
for t=1,3 do
if t~=r and t~=c then m=t end
end
--# If donkey behind door player chose, move the player’s first choice
if r==c then
--# Randomly pick another door until it’s not the door with the donkey
--# nor the “switch” door (the other possible choice for the player)
for t=0,99 do
c=z(3)
if c~=r and c~=m then break end
end
end
--# Increment win based on stay/switch
if m==p then s=s+1 end
if c==p then k=k+1 end
--# End run. Do another run, up to 1,000 runs
end
--# Show wins if stay followed by wins if switch
print(s,k)

--# Note that in the case where the player chooses the same door that
--# the donkey is behind, “stay” and “switch” means picking one of the
--# two doors the player didn’t initially choose.

--[[ The variables:
k: Number of wins if we keep first choice
s: Number of wins if we switch doors
a: Run # of simulation
p: Door with prize
c: First door choice
r: Door revealed to have donkey
m: Door chosen after switch
t: Another counter
z(3): Randomly choose 1, 2, or 3
]]

