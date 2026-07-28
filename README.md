# Mini NPU: 3x3 Systolic Array Neural Processing Unit

A gate-level Neural Processing Unit (NPU) hardware model written in Verilog, inspired by the Google TPU v1 architecture.

## Architecture 

The NPU utilizes a 2D **systolic array** layout. By streaming data through an array of Processing Elements (PEs), the architecture reuses inputs across multiple calculations in parallel, offering significant throughput improvements over sequential CPU matrix multiplication.

* **Reference**: [Systolic Array Architecture Video](https://www.youtube.com/watch?v=2VrnkXd9QR8)

### Cycle Count & Speedup Comparison

| Matrix Size | Sequential Cycles | Systolic Cycles | Speedup |
| ----------: | ----------------: | --------------: | ------: |
|         3×3 |                27 |               7 |    3.9× |
|       16×16 |             4,096 |              46 |     89× |
|       64×64 |           262,144 |             190 |  1,380× |
|     128×128 |         2,097,152 |             382 |  5,490× |

## Design Choices & Architecture Trade-offs

While inspired by the Google TPU v1 paper (which was designed for large-scale datacenter workloads), this implementation incorporates several key hardware architectural choices:

1. **Output-Stationary Dataflow**:
   * **Implementation**: Each Processing Element ([PE.v](file:///home/t3ja5/0_Workspace/mini-npu/rtl/PE.v)) houses a local 20-bit accumulator register ([MAC.v](file:///home/t3ja5/0_Workspace/mini-npu/rtl/MAC.v)). Activations stream horizontally and weights stream vertically across the grid, accumulating products in-place (`c00`–`c22`).
   * **Trade-off**: Eliminates the overhead of routing intermediate partial sums back out to a central Unified Buffer on every cycle, reducing memory bus contention at the cost of local register area in each PE.

2. **20-Bit Accumulator Bit-Precision**:
   * **Inputs**: 8-bit activations $\times$ 8-bit weights produce 16-bit product terms.
   * **Accumulator**: Uses a **20-bit accumulator** (`[19:0] acc`), providing 4 guard bits to prevent arithmetic overflow across multi-cycle dot-product accumulation without requiring expensive floating-point units.

3. **Structural Gate-Level Primitives**:
   * Constructed hierarchically from basic digital logic building blocks:
     * Custom 20-bit Ripple Carry Adders ([ripple_adder.v](file:///home/t3ja5/0_Workspace/mini-npu/rtl/ripple_adder.v)) built from Full Adders ([full_adder.v](file:///home/t3ja5/0_Workspace/mini-npu/rtl/full_adder.v)) and Half Adders ([half_adder.v](file:///home/t3ja5/0_Workspace/mini-npu/rtl/half_adder.v)).
     * D Flip-Flops ([dff.v](file:///home/t3ja5/0_Workspace/mini-npu/rtl/dff.v)) and parameterized Registers ([register.v](file:///home/t3ja5/0_Workspace/mini-npu/rtl/register.v)).

4. **Decoupled Controlpath & Datapath**:
   * **Datapath** ([systolic_array.v](file:///home/t3ja5/0_Workspace/mini-npu/rtl/systolic_array.v)): 3×3 grid of PEs computing in parallel.
   * **Controlpath** ([controller.v](file:///home/t3ja5/0_Workspace/mini-npu/rtl/controller.v)): Finite State Machine managing global accumulator clearing (`clear_acc`), execution enables (`en`), and completion signaling (`done`) across a 7-cycle window.
