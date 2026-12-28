#!/usr/bin/env lunacy

-- The "Monty Hall" problem minmized to fit in a tweet:

k=0
s=0
z=math.random
for a=0,9999 do
p=z(3)
c=z(3)
for t=0,999 do
r=z(3)
if r~=p and r~=c then break end
end
for t=1,3 do
if t~=r and t~=c then m=t end
end
if m==p then s=s+1 end
if c==p then k=k+1 end
end
print(s,k)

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

