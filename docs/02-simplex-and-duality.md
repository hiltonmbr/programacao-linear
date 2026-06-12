# ⚙️ Simplex Method & Duality

Once we move beyond two variables, graphical solutions become impossible. This is where algorithmic approaches, primarily the **Simplex Method**, take over.

---

## 1. The Simplex Algorithm

The Simplex Method is an iterative algorithm that navigates the edges of the feasible region polygon (or polyhedron in higher dimensions) from one vertex to an adjacent one, continually improving the objective function until the optimal vertex is reached.

### Basic Feasible Solutions (BFS)
When we add slack variables to $m$ constraints with $n$ decision variables, the system becomes underdetermined. A **Basic Feasible Solution** is found by setting $n$ variables to zero (Non-Basic Variables) and solving the remaining $m \times m$ system (Basic Variables). Each BFS corresponds exactly to a vertex of the feasible region.

### The Algorithm Steps (Tableau)
1. **Initialization:** Set up the initial Tableau matrix with slack variables in the basis.
2. **Optimality Check:** If all objective row coefficients are $\geq 0$ (for maximization), you are at the optimal solution!
3. **Pivot Column:** Choose the most negative coefficient in the objective row (highest marginal gain).
4. **Pivot Row:** Use the Minimum Ratio Test to find the most restrictive constraint.
5. **Update:** Perform Gauss-Jordan row operations to make the pivot element $1$ and clear the rest of the column.
6. **Repeat** until step 2 is satisfied.

> [!CAUTION]
> The Simplex algorithm can fail if the feasible region is **unbounded** (meaning the objective can grow infinitely) or **infeasible** (constraints contradict each other, leaving no valid region).

---

## 2. Duality: The Two Sides of the Coin

Every Linear Programming problem (the **Primal**) has a mathematically equivalent, mirrored problem (the **Dual**). 

| Feature | Primal (Maximization) | Dual (Minimization) |
| :--- | :--- | :--- |
| Objective | Maximize Profit ($\mathbf{c}^\top\mathbf{x}$) | Minimize Resource Valuation ($\mathbf{b}^\top\mathbf{y}$) |
| Variables | $n$ Decision variables ($\mathbf{x}$) | $m$ Shadow Prices ($\mathbf{y}$) |
| Constraints | $m$ Constraints ($\mathbf{A}$) | $n$ Constraints ($\mathbf{A}^\top$) |
| Bounds | $\mathbf{Ax} \leq \mathbf{b}$ | $\mathbf{A}^\top\mathbf{y} \geq \mathbf{c}$ |

### Strong Duality Theorem
If the Primal problem has an optimal solution $\mathbf{x}^*$, the Dual problem also has an optimal solution $\mathbf{y}^*$, and their objective values are perfectly equal:
$$ f(\mathbf{x}^*) = g(\mathbf{y}^*) $$

---

## 3. Shadow Prices and Sensitivity

The dual variables ($\mathbf{y}$) are incredibly important in economics. They are known as **Shadow Prices** (or marginal values).

> [!IMPORTANT]
> **Interpreting Shadow Prices ($y_i$)**
> A shadow price measures how much the objective function would increase if the availability of resource $b_i$ increased by exactly one unit.
> - $y_i > 0$: The resource is fully consumed (bottleneck). You should be willing to pay up to $y_i$ for one more unit.
> - $y_i = 0$: The resource is not fully consumed (idle). Having more of it won't increase your profit. This is known as **Complementary Slackness**.

### Sensitivity Analysis
Sensitivity analysis answers "What if?" questions without recalculating the entire Simplex tableau:
- **Optimality Range**: How much can a profit coefficient $c_j$ change before we must change our production strategy?
- **Feasibility Range**: How much can a resource limit $b_i$ change before the shadow price becomes invalid?
