# 📊 R Guide: Solving LP with `linprog`

R is a powerhouse for statistical and mathematical computing. The `linprog` package offers a fast and straightforward matrix-based interface to solve Linear Programming problems, acting as a direct translation of the Standard Matrix Form $\mathbf{Ax} \leq \mathbf{b}$.

> [!TIP]
> If you need to install the package, run: `install.packages("linprog")` in your R console.

---

## 1. Structuring the Data

Unlike object-oriented wrappers (like Python's PuLP), `linprog` requires you to explicitly define the vectors and matrices: $\mathbf{c}$, $\mathbf{A}$, and $\mathbf{b}$.

Let's solve the same factory profit maximization problem:
$$ \max 40x_1 + 30x_2 $$
$$ \text{s.t.} \begin{cases} 1x_1 + 0x_2 \leq 16 \\ 0x_1 + 1x_2 \leq 8 \\ 1x_1 + 2x_2 \leq 24 \end{cases} $$

### Step A: Define the Vectors and Matrices

```R
library("linprog")

# 1. Objective function coefficients (vector c)
c_vec <- c(40, 30)

# 2. Constraint matrix (matrix A)
# Use byrow=TRUE to enter data row-by-row mapping to equations
A_mat <- matrix(c(1, 0,
                  0, 1,
                  1, 2), nrow=3, byrow=TRUE)

# 3. Resource limitations (vector b)
b_vec <- c(16, 8, 24)

# 4. Directions of the inequalities
# Can be "<=", ">=", or "=="
directions <- c("<=", "<=", "<=")
```

---

## 2. Solving the Problem

The core function is `solveLP`. By default, it minimizes, so you must explicitly set `maximum = TRUE` for maximization problems.

```R
# Solve the linear program
solution <- solveLP(cvec = c_vec, 
                    bmat = A_mat, 
                    bvec = b_vec, 
                    maximum = TRUE, 
                    const.dir = directions)
```

---

## 3. Extracting and Viewing Results

One of the greatest advantages of `linprog` is its detailed, out-of-the-box print summary.

```R
# Print the full comprehensive summary
print(solution)
```

### Understanding the R Output Object
If you need to extract specific data for pipelines or reporting, the `solution` object is a list containing several useful vectors:

```R
# The optimal value of the objective function
solution$opt

# The optimal values for the decision variables
solution$solution

# The values of the Dual Variables (Shadow Prices)
solution$duals

# The slack/surplus values for each constraint
solution$con$slack
```

> [!NOTE]
> **Why use `linprog`?**
> While R has many modern LP solvers (like `lpSolve` and `ROI`), `linprog` is highly educational. It clearly exposes the matrix structures, duals, and Simplex iterations, making it perfect for grasping the mathematical underpinnings of Economics models.
