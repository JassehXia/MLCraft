# relu.mcfunction
# Applies the ReLU activation function (max(0, x)) to layer1 output

# --- Node 0 ---
execute store result score #val mlcraft.math run data get storage mlcraft:model network.layer1.output[0]

# If negative, clamp to 0
execute if score #val mlcraft.math matches ..-1 run scoreboard players set #val mlcraft.math 0

# Save back to storage
execute store result storage mlcraft:model network.layer1.output[0] int 1 run scoreboard players get #val mlcraft.math


# --- Node 1 ---
execute store result score #val mlcraft.math run data get storage mlcraft:model network.layer1.output[1]

# If negative, clamp to 0
execute if score #val mlcraft.math matches ..-1 run scoreboard players set #val mlcraft.math 0

# Save back to storage
execute store result storage mlcraft:model network.layer1.output[1] int 1 run scoreboard players get #val mlcraft.math