# Iteration 1: The Forward Pass Foundation

Before tackling the immense complexities of backpropagation and gradient descent, Iteration 1 should focus strictly on building a rock-solid foundation for data representation and the forward pass.

## Goal
Successfully define a small matrix in command storage, read it into scoreboards, perform fixed-point matrix multiplication (Dense Layer), apply ReLU, and output a mathematically correct prediction.

## Checklist for Iteration 1

### 1. Setup Data Representation
- [x] Create a `load.mcfunction` that initializes a dummy scoreboard objective (e.g., `mlcraft.math`) to handle calculations.
- [x] Initialize `storage mlcraft:model` with a simple network structure:
  - 1 Input array (e.g. `[1000, 500]`)
  - 1 Dense layer with a 2x2 weight matrix and 2 biases.

### 2. Math Utility Functions
- [x] Create `math/multiply.mcfunction`.
- [x] Implement the fixed-point logic: Take two variables, multiply them together, and divide by your scale factor (`1000`) so numbers don't explode.

### 3. Implement the Dense Layer (Forward)
- [x] Create `nn/forward/dense.mcfunction`.
- [x] Write the macro loop that reads the input array from storage and computes the dot product for each node: `Output = (Input * Weights) + Biases`.

### 4. Implement the Activation Function
- [x] Create `activation/relu/relu.mcfunction`.
- [x] Loop over the output tensor and ensure any negative value is clamped to `0`.

### 5. The Testing Pipeline
- [x] Create a `test/forward_test.mcfunction`.
- [x] Have it trigger the dense layer, pass the output to ReLU, and finally print the resulting tensor to the chat using `tellraw`.

## Success Criteria
If you can run your test function, push input values through the layer, and the chat outputs the correct mathematical result (accounting for the 1000x scale), you have successfully built the foundation! From there, Iteration 2 will introduce the loss functions and the backward pass.
