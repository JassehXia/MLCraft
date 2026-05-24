# run_pipeline.mcfunction
# Runs Iteration 1 Pipeline

# Run the Dense Layer
function namespace:nn/forward/dense

# Apply ReLU Activation
function namespace:nn/activation/relu

# Print the final result to the chat
tellraw @a ["",{"text":"[MLCraft] ","color":"green"},{"text":"Forward Pass Complete! Output Tensor: ","color":"yellow"},{"nbt":"network.layer1.output","storage":"mlcraft:model"}]