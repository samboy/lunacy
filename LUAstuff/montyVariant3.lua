#!/usr/bin/env lunacy

-- A "Monty Hall" variant problem minmized to fit in a tweet.
-- In this variant, the revealed door is one of the two doors
-- the player didn’t choose.  If the revealed door has the
-- prize behind it, we don’t tally the result.
-- This is sometimes called the “Monty fall” problem.
-- Make tweet with `grep -v '#'`

--# Set the wins if keep/switch
k=0
s=0
--# Shortcut to make tweet smaller
z=math.random
--# 10,000 runs
for a=0,9999 do
--# Prize door is one of three doors
p=z(3)
--# As is the door the player chooses
c=z(3)
--# Now, we randomly choose a door which isn’t the player choice
--# 100 runs to ensure we choose a door besides the player choice
for t=0,99 do
r=z(3)
if r~=c then break end
end
--# We only count runs where the reveal door isn’t the door with
--# the prize
if r~=p then
--# The “switch” door is the door the player didn’t choose nor
--# the door with the revealed donkey
for t=1,3 do
if t~=r and t~=c then m=t end
end
--# Increment win based on stay/switch
if m==p then s=s+1 end
if c==p then k=k+1 end
--# End tally
end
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

