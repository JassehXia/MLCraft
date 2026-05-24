# Assumes there are two numbers stored in the scoreboard "mlcraft.math" for players, and multiplies them together, storing the result back in the scoreboard.

# Copy val1 into result
scoreboard players operation #result mlcraft.math = #val1 mlcraft.math

# Multiply the result by val2
scoreboard players operation #result mlcraft.math *= #val2 mlcraft.math

# Divide by the scale factor

# hold the constant scale factor
scoreboard players set #scale mlcraft.math 1000

# Divide the result by the scale factor to get the final output
scoreboard players operation #result mlcraft.math /= #scale mlcraft.math

