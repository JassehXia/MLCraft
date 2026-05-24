# Starts the dense layer forward pass

# Initialize an empty output array so we have a place to save our results
data modify storage mlcraft:model network.layer1.output set value [0, 0]

# Initialize node_index in storage
data modify storage mlcraft:macro args set value {node_index: 0}

# Call the recursive node loop WITH the macro arguments
function namespace:nn/forward/dense_node_loop with storage mlcraft:macro args