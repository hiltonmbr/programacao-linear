# 🐍 Python Guide: Solving LP with PuLP

In modern data science workflows, Python is the language of choice. For Linear Programming, the **PuLP** library provides a clean, Pythonic API to formulate problems and pass them to heavy-duty C/C++ solvers like GLPK, CBC, or Gurobi.

> [!TIP]
> If you haven't installed PuLP yet, run: `pip install pulp`

---

## 1. The Core Components of PuLP

PuLP's architecture closely mirrors mathematical formulations:
- `LpProblem`: The container holding the objective and constraints.
- `LpVariable`: Decision variables (can be Continuous, Integer, or Binary).
- `lpSum`: Fast vector summation (highly recommended over standard Python `sum()`).
- `LpStatus`: Dictionary to interpret the solver's exit code.

---

## 2. Step-by-Step Implementation

Let's implement a standard **Maximization Problem** (e.g., maximizing factory profit).

### Step A: Initialize the Problem
```python
from pulp import LpProblem, LpMaximize, LpVariable, lpSum, GLPK_CMD, LpStatus

# Create the problem instance
model = LpProblem(name="Factory_Profit_Maximization", sense=LpMaximize)
```

### Step B: Define Decision Variables
Always define your lower bounds (and upper bounds if necessary) to enforce non-negativity.
```python
# x1 and x2 must be >= 0
x1 = LpVariable(name="Product_A", lowBound=0, cat="Continuous")
x2 = LpVariable(name="Product_B", lowBound=0, cat="Continuous")
```

### Step C: Define the Objective Function
We add the objective function to the model using the `+=` operator. You can optionally name it.
```python
# Maximize 40*x1 + 30*x2
model += 40 * x1 + 30 * x2, "Total_Profit"
```

### Step D: Add Constraints
Constraints are added exactly like the objective function, but they must include an equality or inequality operator (`<=`, `>=`, `==`).
```python
# Constraints
model += 1 * x1 + 0 * x2 <= 16, "Cutting_Machine_Hours"
model += 0 * x1 + 1 * x2 <= 8,  "Mixing_Machine_Hours"
model += 1 * x1 + 2 * x2 <= 24, "Packaging_Machine_Hours"
```

### Step E: Solve the Model
You can specify a solver (like GLPK_CMD). If left blank, PuLP uses its default CBC solver.
```python
# Solve using GLPK, hiding verbose solver logs
model.solve(GLPK_CMD(msg=False))

# Check the status
print(f"Solver Status: {LpStatus[model.status]}") # Should print 'Optimal'
```

---

## 3. Extracting and Presenting Results

Once solved, variables and the objective function will hold their optimal values.

```python
import pandas as pd

# Extracting variable results into a structured format
results = []
for var in model.variables():
    results.append({
        "Variable": var.name,
        "Optimal Value": var.varValue,
        "Reduced Cost": var.dj # Available depending on solver
    })

df_results = pd.DataFrame(results)
print(df_results)

# Extracting the optimal objective value
import pulp
print(f"Maximum Expected Profit: ${pulp.value(model.objective)}")
```

> [!WARNING]
> **Solver Availability:**
> To use `GLPK_CMD`, GLPK must be installed on your system. On macOS, this is usually done via `brew install glpk`. If you get a solver error, fall back to the default by simply calling `model.solve()`.
