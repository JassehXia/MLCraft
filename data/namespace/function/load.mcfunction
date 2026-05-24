#This function will run on world loading or data pack loading

# Welcome Message
tellraw @a ["Welcome to MLCraft! This datapack is used to implement Machine Learning concepts in Minecraft. You can find more information about the datapack and its features on our GitHub repository:"]

# Create the math scoreboard
scoreboard objectives add mlcraft.math dummy "ML Math"

# Initialize the network architecture
# Created a tensor with a 2x2 weight matrix
data modify storage mlcraft:model network set value {input: [1000, 500], layer1: {weights: [[1000, -500], [200, 100]], biases: [50, -10]}}