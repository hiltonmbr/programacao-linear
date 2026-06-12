# 📐 Linear Programming: Theory & Foundations

Welcome to the foundational guide on **Linear Programming (LP)**. This document covers the essential mathematics and geometric intuition behind LP, serving as the bedrock for resource allocation theory in economics and operations research.

> [!NOTE]
> **What is Linear Programming?**
> Linear Programming is a mathematical method used to determine the best possible outcome (such as maximum profit or lowest cost) in a mathematical model whose requirements are represented by linear relationships.

---

## 1. The Mathematical Model

A typical LP problem consists of three main components:
1. **Decision Variables**: The quantities to be determined (e.g., $x_1, x_2$).
2. **Objective Function**: The linear function to be maximized or minimized.
3. **Constraints**: Linear inequalities or equations that restrict the decision variables.

### General Form (Maximization)
$$ \max f(x_1, x_2, \ldots, x_n) = c_1x_1 + c_2x_2 + \dots + c_nx_n $$
$$ \text{s.t.} \quad g_j(x_1, \ldots, x_n) \leq b_j, \quad j = 1, \ldots, m $$
$$ x_1, x_2, \dots, x_n \geq 0 $$

---

## 2. The Standard Matrix Form

To solve LP problems programmatically (using algorithms like Simplex), we standardise the equations into matrix notation.

<div class="two-columns">

**Maximization:**
$$ \max f(\mathbf{x}) = \mathbf{c}^\top \mathbf{x} $$
$$ \text{s.t.} \quad \mathbf{Ax} \leq \mathbf{b}, \quad \mathbf{x} \geq \mathbf{0} $$

**Minimization:**
$$ \min f(\mathbf{x}) = \mathbf{c}^\top \mathbf{x} $$
$$ \text{s.t.} \quad \mathbf{Ax} \geq \mathbf{b}, \quad \mathbf{x} \geq \mathbf{0} $$

</div>

> [!IMPORTANT]
> **Why Standardization Matters:**
> Standardization is crucial. Without it, algorithmic solvers would struggle with varying signs ($\leq, \geq, =$). It guarantees algorithmic efficiency and ensures that **Shadow Prices** maintain a consistent economic interpretation.

---

## 3. Geometric Interpretation

For 2-dimensional problems (only two decision variables), we can solve LP visually.

- **Feasible Region**: The polygon formed by the intersection of all constraints. Because the constraints are linear, this region is always **convex**.
- **Fundamental Theorem of LP**: If an optimal solution exists, it will **always** occur at one of the vertices (extreme points) of the feasible region.

```mermaid
graph TD
    A[Draw Constraints on Graph] --> B[Identify Feasible Region]
    B --> C[Find all Vertices/Corners]
    C --> D[Evaluate Objective Function at each Vertex]
    D --> E[Select Max/Min Value]
```

---

## 4. Slack and Surplus Variables

Algorithms require equalities, not inequalities. We bridge this gap using implicit variables.

| Constraint Type | Variable Added | Meaning | Equation |
| :--- | :--- | :--- | :--- |
| $\leq$ (Maximum limits) | **Slack** ($s_j \geq 0$) | Unused capacity / Idle resource | $\mathbf{Ax} + \mathbf{s} = \mathbf{b}$ |
| $\geq$ (Minimum requirements)| **Surplus** ($t_j \geq 0$) | Excess beyond the minimum requirement | $\mathbf{Ax} - \mathbf{t} = \mathbf{b}$ |

> [!TIP]
> **Economic Insight**
> If a slack variable is $0$ at the optimal solution, the resource is **scarce** (the constraint is active). If it is $>0$, there is **idle capacity** (the constraint is inactive).
