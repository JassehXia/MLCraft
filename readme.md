# MLCraft: Machine Learning in Vanilla Minecraft

MLCraft is an ambitious project aiming to build a fully functional Machine Learning library utilizing nothing but Vanilla Minecraft Command Block code (Datapacks). By leveraging modern Minecraft 1.20.2+ features like **Function Macros** and **Command Storage**, MLCraft performs multi-dimensional array math directly within the game.

## Core Architecture
Minecraft does not natively support floating-point arithmetic or arrays in scoreboards. To solve this, MLCraft utilizes:
- **Fixed-Point Arithmetic:** All math is scaled by a factor of `1000` (e.g., `1.0` is represented as `1000`) and computed using standard scoreboard objectives.
- **NBT Command Storage:** The network architectures, weights, biases, and input tensors are saved natively in Minecraft's virtual memory (`storage mlcraft:model`).
- **Function Macros (`$`):** Complex loops (such as iterating over a dense layer's nodes) are achieved using recursive macro functions that dynamically substitute NBT values.

## Current Capabilities (Iteration 1)
Currently, MLCraft has a functional Forward Pass pipeline capable of:
1. Loading an input tensor array from storage.
2. Passing the tensor through a **Dense Layer** (Matrix Multiplication).
3. Applying the **ReLU** Activation Function.
4. Outputting the resulting tensor to the chat.

### How to Run
1. Place the datapack in your world's `datapacks` folder.
2. In-game, type `/reload` to load the datapack and initialize the dummy scoreboards.
3. Type the following command to execute the forward pass pipeline:
   ```mcfunction
   /function namespace:run_pipeline
   ```

## Documentation
Extensive documentation detailing the math logic, fixed-point system, and namespace structures can be found in the `documentation/` folder of this datapack. 
- [Architecture Overview](documentation/architecture.md)
- [Namespaces & Directory Layout](documentation/namespaces.md)
- [Forward Pass Logic](documentation/forward_pass.md)
- [Modern Datapack Guide](documentation/modern_datapacks.md)

## Roadmap (Iteration 2)
- **Loss Functions:** Implement Mean Squared Error (MSE) calculation.
- **Backpropagation:** Store intermediate outputs (`Z` and `A`) to compute local gradients.
- **Optimizers:** Implement Stochastic Gradient Descent (SGD) to automatically update weights via chain-rule derivatives.
- **Dynamic Array Looping:** Convert the hardcoded input tensor loops into fully dynamic recursive macro loops.
