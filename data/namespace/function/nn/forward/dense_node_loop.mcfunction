# dense_node_loop.mcfunction
# Calculates the output for a single node, then loops.

$execute store result score #current_bias mlcraft.math run data get storage mlcraft:model network.layer1.biases[$(node_index)]


#==========================================================================
# For now we only have 2 nodes in our layer, so we can hardcode the loop # to run twice. In the future, we could make this more dynamic by saving the # layer size in storage and using that to control the loop.
#==========================================================================

# Input 0 * Weight 0
execute store result score #val1 mlcraft.math run data get storage mlcraft:model network.input[0]
$execute store result score #val2 mlcraft.math run data get storage mlcraft:model network.layer1.weights[$(node_index)][0]
function namespace:math/multiply
scoreboard players operation #node_sum mlcraft.math = #result mlcraft.math

# Input 1 * Weight 1
execute store result score #val1 mlcraft.math run data get storage mlcraft:model network.input[1]
$execute store result score #val2 mlcraft.math run data get storage mlcraft:model network.layer1.weights[$(node_index)][1]
function namespace:math/multiply
scoreboard players operation #node_sum mlcraft.math += #result mlcraft.math

# Add the Bias
scoreboard players operation #node_sum mlcraft.math += #current_bias mlcraft.math

# Save the final node output back to storage
$execute store result storage mlcraft:model network.layer1.output[$(node_index)] int 1 run scoreboard players get #node_sum mlcraft.math

# --- Increment the node index using Scoreboards + Storage ---

# Gets the current node_index from storage
execute store result score #node_index mlcraft.math run data get storage mlcraft:macro args.node_index

# Increment the node_index
scoreboard players add #node_index mlcraft.math 1

# Overwrite the JSON value in storage with the updated node_index
execute store result storage mlcraft:macro args.node_index int 1 run scoreboard players get #node_index mlcraft.math

# If we haven't reached node 2 yet, loop again WITH the updated storage
execute if score #node_index mlcraft.math matches ..1 run function namespace:nn/forward/dense_node_loop with storage mlcraft:macro args