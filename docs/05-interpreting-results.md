# 💡 Interpreting Linear Programming Results

Running the solver is only 10% of the work. The real value in Economics and Operations Research comes from **interpreting the output**. Solvers give us optimal quantities, slacks, and shadow prices. Let's break down what they actually mean.

---

## 1. Solver Status Codes

Before looking at the numbers, you must check the status. If the solver didn't finish successfully, the numbers are meaningless.

| Status | Meaning | What to do? |
| :--- | :--- | :--- |
| **Optimal** | The solver found the guaranteed best solution. | Proceed with analysis! |
| **Infeasible** | The constraints contradict each other. No solution exists. | Check for impossible requirements (e.g., $x \leq 5$ and $x \geq 10$). |
| **Unbounded** | The objective can grow infinitely. | You forgot to add a constraint (e.g., maximum machine capacity). |

---

## 2. Decision Variables & The Objective Value

The most direct output:
- **Objective Value ($f^*$):** The maximum profit or minimum cost achievable given the current rules.
- **Decision Variables ($x^*$):** The specific action to take. (e.g., "Produce exactly 16 units of Product A").

> [!WARNING]
> **Zero Values in Decision Variables:**
> If $x_2^* = 0$, the algorithm is telling you that producing Product 2 is actively hurting your objective compared to other options. It is not economically viable under the current costs and resource constraints.

---

## 3. Slacks and Surpluses (Resource Utilization)

Slacks tell you about your **operational efficiency**.

<div class="box">

**Example Scenario:**
Constraint: `Packaging_Hours <= 24`

- If **Slack = 0**: The constraint is **Active (Binding)**. You have used all 24 hours. This is your bottleneck.
- If **Slack = 4**: The constraint is **Inactive (Non-binding)**. You only used 20 hours and have 4 hours of idle capacity.

</div>

> [!TIP]
> From a management perspective, investing in a resource that already has a positive slack (idle capacity) is a waste of money. You should only invest in expanding resources where Slack = 0.

---

## 4. Shadow Prices (Dual Variables)

This is the holy grail of economic analysis in LP. The **Shadow Price** ($y_i$) answers the question: 
*"How much would my total profit increase if I had exactly ONE more unit of this resource?"*

Let's look at an output table:

| Resource Constraint | Slack | Shadow Price ($y_i$) | Economic Interpretation |
| :--- | :---: | :---: | :--- |
| `Cutting_Capacity` | 0 | **$25.00** | Bottleneck. Buying 1 more hour of cutting time yields $25 extra profit. |
| `Mixing_Capacity` | 4 | **$0.00** | Idle. We already have 4 extra hours. Buying more mixing time gives $0 profit. |
| `Packaging_Capacity` | 0 | **$15.00** | Bottleneck. Buying 1 more hour of packaging yields $15 extra profit. |

### The "Complementary Slackness" Rule
Notice the pattern above? It's a mathematical law:
1. If a resource has **Slack > 0**, its **Shadow Price = 0**. (Idle resources have zero marginal value).
2. If a resource has a **Shadow Price > 0**, its **Slack = 0**. (Only bottlenecks have marginal value).

---

## 5. Sensitivity Analysis

In the real world, prices change, and machines break. Sensitivity Analysis tells us how robust our solution is.

### Allowable Increase / Decrease
Advanced solvers output the *Allowable Increase/Decrease* for objective coefficients ($\mathbf{c}$) and resources ($\mathbf{b}$).

- **For Objective Coefficients:** How much can the market price of Product A drop before we should stop producing it?
- **For Resources:** How many extra hours of Cutting Capacity can we buy before the bottleneck shifts to the Packaging department (changing the shadow price)?

If your parameters change within these bounds, your current strategic plan remains valid. If they breach these bounds, you must re-run the entire solver.
