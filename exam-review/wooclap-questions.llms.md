# Wooclap questions from lectures

Questions

> **NOTE:**
>
> These are the Wooclap questions from the lecture slides, in one place, with the polls about you and the course logistics left out. Questions asked in more than one lecture appear only once. Suggested answers can be found [here](../exam-review/wooclap-questions-A.llms.md), but resist the urge to peek before you go through them yourself.

# Lecture 3: Grammar of data visualization

## Question 1

[Link to slides](https://sta199-f26.github.io/slides/03-grammar-of-data-visualization-slides.html#/participate) · [Link to course notes](https://sta199-f26.github.io/slides/03-grammar-of-data-visualization.html#participate)

A plot was created, but R displayed the warning below. What happened to the 94 observations?

``` text
Warning: Removed 94 rows containing non-finite values
outside the scale range (`stat_boxplot()`).
```

# Lecture 4: Grammar of data transformation

## Question 2

[Link to slides](https://sta199-f26.github.io/slides/04-grammar-of-data-transformation-slides.html#/while-you-wait-participate) · [Link to course notes](https://sta199-f26.github.io/slides/04-grammar-of-data-transformation.html#while-you-wait-participate)

Which of the following is **true** about the code below?

``` r
ggplot(mtcars, _[blank]_(x = wt, y = mpg)) +
  geom_point() +
  geom_smooth()
```

1.  `mtcars` is the name of the variable being plotted on the x-axis
2.  The function that goes in the blank is `map()`
3.  The data are being visualized with a scatterplot and a smooth line
4.  Some points on the plot will be colored differently than others

## Question 3

[Link to slides](https://sta199-f26.github.io/slides/04-grammar-of-data-transformation-slides.html#/participate) · [Link to course notes](https://sta199-f26.github.io/slides/04-grammar-of-data-transformation.html#participate)

The `gss` data frame has a variable called `happiness`. Why did the error below occur?

``` downlit
happiness
```

    Error:
    ! object 'happiness' not found

1.  Name of the variable is misspelled
2.  There is no such variable in the `gss` data frame
3.  Must refer to variable in a data frame with `$`: `gss$happiness`
4.  Must refer to variable in a data frame with `|>`: `gss |> happiness`
5.  Must refer to variable in a data frame with `$`: `happiness$gss`

## Question 4

[Link to slides](https://sta199-f26.github.io/slides/04-grammar-of-data-transformation-slides.html#/participate-1) · [Link to course notes](https://sta199-f26.github.io/slides/04-grammar-of-data-transformation.html#participate-1)

In data transformation with the pipe operator `|>`, what does the operator do?

1.  It ends a pipeline and prints the result.
2.  It joins two data frames together.
3.  It passes the output from the previous command into the first argument of the function in the next command.
4.  It is equivalent to the “or” operator.

# Lecture 5: Exploratory data analysis I

## Question 5

[Link to slides](https://sta199-f26.github.io/slides/05-exploratory-data-analysis-I-slides.html#/while-you-wait-participate) · [Link to course notes](https://sta199-f26.github.io/slides/05-exploratory-data-analysis-I.html#while-you-wait-participate)

Suppose you have a dataset `df` with 100 rows and 5 columns: `x1`, `x2`, `x3`, `x4`, and `x5`. `x1` is a categorical variable with levels `a` and `b`. You run the following code:

``` downlit
df |>
  filter(x1 == "a") |>
  select(x1, x2, x5)
```

The resulting data frame will have:

1.  3 columns, 50 rows
2.  3 columns, 100 rows
3.  3 columns, can’t tell how many rows
4.  5 columns, 100 rows
5.  5 columns, can’t tell how many rows

## Question 6

[Link to slides](https://sta199-f26.github.io/slides/05-exploratory-data-analysis-I-slides.html#/participate) · [Link to course notes](https://sta199-f26.github.io/slides/05-exploratory-data-analysis-I.html#participate)

You are given a new dataset to analyze. What are some of the first things you would do to get to know the data?

## Question 7

[Link to slides](https://sta199-f26.github.io/slides/05-exploratory-data-analysis-I-slides.html#/participate-1) · [Link to course notes](https://sta199-f26.github.io/slides/05-exploratory-data-analysis-I.html#participate-1)

Which of the following has the most appropriate binwidth for visualizing the distribution of `trump_24`, the percentage of the vote Trump received in the 2024 presidential election in each congressional district?

[![](wooclap-questions_files/figure-html/binwidths-1.png)](wooclap-questions_files/figure-html/binwidths-1.png)

[![](wooclap-questions_files/figure-html/binwidths-2.png)](wooclap-questions_files/figure-html/binwidths-2.png)

[![](wooclap-questions_files/figure-html/binwidths-3.png)](wooclap-questions_files/figure-html/binwidths-3.png)

[![](wooclap-questions_files/figure-html/binwidths-4.png)](wooclap-questions_files/figure-html/binwidths-4.png)

## Question 8

[Link to slides](https://sta199-f26.github.io/slides/05-exploratory-data-analysis-I-slides.html#/participate-2) · [Link to course notes](https://sta199-f26.github.io/slides/05-exploratory-data-analysis-I.html#participate-2)

What goes in the `[blank]` in the code below to calculate these summary statistics for each level of `gerry_24`?

``` downlit
gerrymander_24 |>
  # [blank]
  summarize(
    min = min(trump_24),
    q25 = quantile(trump_24, 0.25),
    median = median(trump_24),
    q75 = quantile(trump_24, 0.75),
    max = max(trump_24),
  )
```

1.  `filter(gerry_24)`
2.  `group_by(gerry_24)`
3.  `mutate(gerry_24)`
4.  `select(gerry_24)`

# Lecture 6: Exploratory data analysis II

## Question 9

[Link to slides](https://sta199-f26.github.io/slides/06-exploratory-data-analysis-II-slides.html#/review) · [Link to course notes](https://sta199-f26.github.io/slides/06-exploratory-data-analysis-II.html#review)

How would you write the following pipeline with `count()` instead? Select all that apply.

``` downlit
gerrymander_24 |>
  group_by(state) |>
  summarize(n = n()) |>
  arrange(desc(n))
```

1.  `gerrymander_24 |> arrange(state) |> count()`
2.  `gerrymander_24 |> count(state) |> arrange(desc(n))`
3.  `gerrymander_24 |> count(state) |> sort(n)`
4.  `gerrymander_24 |> count(state, sort = TRUE)`

# Lecture 7: Tidying data

## Question 10

[Link to slides](https://sta199-f26.github.io/slides/07-tidying-data-slides.html#/while-you-wait-participate) · [Link to course notes](https://sta199-f26.github.io/slides/07-tidying-data.html#while-you-wait-participate)

Which of the following plots does this code produce?

``` downlit
ggplot(gerrymander_24, aes(x = gerry_22, y = trump_24)) +
  geom_boxplot(aes(color = gerry_22)) +
  geom_beeswarm()
```

[![](wooclap-questions_files/figure-html/beeswarm-plots-1.png)](wooclap-questions_files/figure-html/beeswarm-plots-1.png)

[![](wooclap-questions_files/figure-html/beeswarm-plots-2.png)](wooclap-questions_files/figure-html/beeswarm-plots-2.png)

[![](wooclap-questions_files/figure-html/beeswarm-plots-3.png)](wooclap-questions_files/figure-html/beeswarm-plots-3.png)

[![](wooclap-questions_files/figure-html/beeswarm-plots-4.png)](wooclap-questions_files/figure-html/beeswarm-plots-4.png)

## Question 11

[Link to slides](https://sta199-f26.github.io/slides/07-tidying-data-slides.html#/recap-participate) · [Link to course notes](https://sta199-f26.github.io/slides/07-tidying-data.html#recap-participate)

Match the following logical operators to their definitions.

| Operator | Definition                          |
|:---------|:------------------------------------|
| `<=`     | \(i\) is not equal to?              |
| `>=`     | \(ii\) is exactly equal to?         |
| `==`     | \(iii\) is less than or equal to?   |
| `!=`     | \(iv\) is greater than or equal to? |

## Question 12

[Link to slides](https://sta199-f26.github.io/slides/07-tidying-data-slides.html#/recap-participate-1) · [Link to course notes](https://sta199-f26.github.io/slides/07-tidying-data.html#recap-participate-1)

Match the following definitions to their logical operators.

| Definition   | Operator          |
|:-------------|:------------------|
| is x AND y?  | \(i\) `!is.na(x)` |
| is x OR y?   | \(ii\) `x & y`    |
| is x NA?     | \(iii\) `x | y`   |
| is x not NA? | \(iv\) `is.na(x)` |

# Lecture 8: Joining data

## Question 13

[Link to slides](https://sta199-f26.github.io/slides/08-joining-data-slides.html#/participate) · [Link to course notes](https://sta199-f26.github.io/slides/08-joining-data.html#participate)

Put the following steps in order to compare the average state sales tax rates of swing states (Arizona, Georgia, Michigan, Nevada, North Carolina, Pennsylvania, and Wisconsin) vs. non-swing states:

1.  Group by `swing_state`
2.  Summarize to find the mean sales tax in each type of state
3.  Create a new variable called `swing_state` with levels `"Swing"` and `"Non-swing"`

## Question 14

[Link to slides](https://sta199-f26.github.io/slides/08-joining-data-slides.html#/participate-1) · [Link to course notes](https://sta199-f26.github.io/slides/08-joining-data.html#participate-1)

First, create a vector called `list_of_swing_states` that contains the names of the swing states.

``` downlit
list_of_swing_states <- c(
  "Arizona",
  "Georgia",
  "Michigan",
  "Nevada",
  "North Carolina",
  "Pennsylvania",
  "Wisconsin"
)
```

Then, fill in the blanks to create a new variable called `swing_state` in the `sales_taxes` data frame with levels `"Swing"` and `"Non-swing"`:

``` r
sales_taxes <- sales_taxes |>
  __BLANK_1__(
    swing_state = __BLANK_2__(
      state __BLANK_3__ list_of_swing_states, "Swing", "Non-swing"
    )
  )
```

## Question 15

[Link to slides](https://sta199-f26.github.io/slides/08-joining-data-slides.html#/participate-2) · [Link to course notes](https://sta199-f26.github.io/slides/08-joining-data.html#participate-2)

Fill in the blank to compare the average state sales tax rates of swing states vs. non-swing states.

``` r
sales_taxes |>
  __BLANK__ |>
  summarize(mean_state_tax = mean(state_tax_rate))
```

1.  `arrange(swing_state)`
2.  `filter(swing_state == "Swing")`
3.  `group_by(swing_state)`
4.  `group_by(list_of_swing_states)`

## Question 16

[Link to slides](https://sta199-f26.github.io/slides/08-joining-data-slides.html#/participate-3) · [Link to course notes](https://sta199-f26.github.io/slides/08-joining-data.html#participate-3)

First, create two vectors called `pacific_coast` and `atlantic_coast` that contain the respective states.

``` downlit
pacific_coast <- c("Alaska", "Washington", "Oregon", "California", "Hawaii")
atlantic_coast <- c(
  "Connecticut",
  "Delaware",
  "Georgia",
  "Florida",
  "Maine",
  "Maryland",
  "Massachusetts",
  "New Hampshire",
  "New Jersey",
  "New York",
  "North Carolina",
  "Rhode Island",
  "South Carolina",
  "Virginia"
)
```

Then, fill in the blank to create a new variable called `coast`:

``` r
sales_taxes <- sales_taxes |>
  mutate(
    coast = __BLANK__(
      state %in% atlantic_coast ~ "Atlantic",
      state %in% pacific_coast ~ "Pacific",
      .default = "Neither"
    )
  )
```

# Lecture 9: Data types and classes

## Question 17

[Link to slides](https://sta199-f26.github.io/slides/09-data-types-classes-slides.html#/making-vectors-from-vectors) · [Link to course notes](https://sta199-f26.github.io/slides/09-data-types-classes.html#making-vectors-from-vectors)

We have a vector, `x`, of type character: `x <- c("a", "b", "c")`. And another vector, `y`, of type double: `y <- c(1, 2, 3)`.

What happens if we combine them into a new vector, `z <- c(x, y)`? What type will `z` be?

1.  character
2.  double
3.  integer
4.  logical

## Question 18

[Link to slides](https://sta199-f26.github.io/slides/09-data-types-classes-slides.html#/participate-1) · [Link to course notes](https://sta199-f26.github.io/slides/09-data-types-classes.html#participate-1)

What is the output of `typeof(c(1.2, 3L))`?

1.  `"character"`
2.  `"double"`
3.  `"integer"`
4.  `"logical"`

# Lecture 13: Web scraping many pages

## Question 19

[Link to slides](https://sta199-f26.github.io/slides/13-web-scraping-many-pages-slides.html#/while-you-wait-participate) · [Link to course notes](https://sta199-f26.github.io/slides/13-web-scraping-many-pages.html#while-you-wait-participate)

The following code extracts titles of opinion articles from The Chronicle website:

``` downlit
page <- read_html(
  "https://www2.stat.duke.edu/~cr173/data/dukechronicle-opinion/www.dukechronicle.com/section/opinionabc4.html"
)

titles <- page |>
  html_elements("#__snw-main-content .text-xl") |>
  html_text()
```

Which of the following needs to change to extract column titles instead?

1.  Change the URL in `read_html()`
2.  Change the function `html_elements()` to `html_element()`
3.  Change the CSS selector `#__snw-main-content .text-xl` to `.space-y-4 .text-brand`
4.  Change the function `html_text()` to `html_attr()`

## Question 20

[Link to slides](https://sta199-f26.github.io/slides/13-web-scraping-many-pages-slides.html#/participate) · [Link to course notes](https://sta199-f26.github.io/slides/13-web-scraping-many-pages.html#participate)

Put the following tasks in order to scrape data from a website:

1.  Use `read_html()` to read the page’s source code into R
2.  Put the components together in a data frame (a tibble) and analyze it like you analyze any other data
3.  Use the SelectorGadget to identify tags for elements you want to grab
4.  Use other functions from the **rvest** package to parse the elements you’re interested in

# Lecture 15: Linear regression with a single predictor

## Question 21

[Link to slides](https://sta199-f26.github.io/slides/15-linear-regression-single-predictor-slides.html#/participate) · [Link to course notes](https://sta199-f26.github.io/slides/15-linear-regression-single-predictor.html#participate)

Which of the following is the best guess for the correlation between the two variables below?

[![](wooclap-questions_files/figure-html/cor-question-1.png)](wooclap-questions_files/figure-html/cor-question-1.png)

1.  -0.95
2.  -0.25
3.  0.00
4.  0.50
5.  0.80

## Question 22

[Link to slides](https://sta199-f26.github.io/slides/15-linear-regression-single-predictor-slides.html#/participate-1) · [Link to course notes](https://sta199-f26.github.io/slides/15-linear-regression-single-predictor.html#participate-1)

We fit a model predicting mental-distress prevalence from food-insecurity prevalence for counties in North Carolina. The slope of the fitted model is 0.184. Which of the following is the best interpretation?

1.  Increasing food insecurity by one percentage point causes mental-distress prevalence to increase by 0.184 percentage points.
2.  For each percentage-point county food-insecurity prevalence is higher, mental-distress prevalence is expected to be higher, on average, by 0.184 percentage points.
3.  For each one percentage-point increase in mental-distress prevalence, predicted food-insecurity prevalence is 0.184 percentage points higher.
4.  Every adult experiencing food insecurity has 0.184 additional mentally unhealthy days.

## Question 23

[Link to slides](https://sta199-f26.github.io/slides/15-linear-regression-single-predictor-slides.html#/participate-2) · [Link to course notes](https://sta199-f26.github.io/slides/15-linear-regression-single-predictor.html#participate-2)

The intercept of the fitted model from the previous question is 15.2. Which is the best interpretation?

1.  For a county with 0% food-insecurity prevalence, the model predicts 15.2% mental-distress prevalence.
2.  For a county with 0% mental-distress prevalence, the model predicts 15.2% food-insecurity prevalence.
3.  A one percentage-point increase in food-insecurity prevalence predicts a 15.2 percentage-point increase in mental distress.
4.  The average North Carolina county has 15.2% mental-distress prevalence.

# Lecture 16: Linear regression with outliers and categorical predictors

## Question 24

[Link to slides](https://sta199-f26.github.io/slides/16-linear-regression-outliers-categorical-slides.html#/while-you-wait-participate) · [Link to course notes](https://sta199-f26.github.io/slides/16-linear-regression-outliers-categorical.html#while-you-wait-participate)

Using the model from the previous questions, Durham County had a residual of -2.60 percentage points. Which of the following best fills the blank below?

> The model \_\_\_\_\_\_\_ by 2.60 percentage points.

1.  overpredicted mental-distress prevalence
2.  underpredicted mental-distress prevalence
3.  overpredicted food-insecurity prevalence
4.  underpredicted food-insecurity prevalence

## Question 25

[Link to slides](https://sta199-f26.github.io/slides/16-linear-regression-outliers-categorical-slides.html#/participate) · [Link to course notes](https://sta199-f26.github.io/slides/16-linear-regression-outliers-categorical.html#participate)

What function goes in the blank to make Tier 3 the baseline level in the `development_tier` variable?

``` r
nc_places |>
  mutate(
    development_tier = ___(development_tier, "Tier 3")
  )
```

1.  `level_reorder`
2.  `fct_relevel`
3.  `fct_reorder`
4.  `str_relevel`

## Question 26

[Link to slides](https://sta199-f26.github.io/slides/16-linear-regression-outliers-categorical-slides.html#/participate-1) · [Link to course notes](https://sta199-f26.github.io/slides/16-linear-regression-outliers-categorical.html#participate-1)

What is the baseline level of `development_tier` in the following model?

``` downlit
linear_reg() |>
  fit(
    mental_distress ~ development_tier,
    data = nc_places_tier_2
  ) |>
  tidy()
```

    # A tibble: 3 × 5
      term                   estimate std.error statistic   p.value
      <chr>                     <dbl>     <dbl>     <dbl>     <dbl>
    1 (Intercept)               18.4      0.136    136.   1.75e-112
    2 development_tierTier 1     1.00     0.192      5.22 1.04e-  6
    3 development_tierTier 3    -1.57     0.235     -6.70 1.40e-  9

1.  Tier 1
2.  Tier 2
3.  Tier 3
4.  Cannot tell from the output

# Lecture 17: Linear regression with multiple predictors

## Question 27

[Link to slides](https://sta199-f26.github.io/slides/17-linear-regression-multiple-predictors-slides.html#/while-you-wait-participate) · [Link to course notes](https://sta199-f26.github.io/slides/17-linear-regression-multiple-predictors.html#while-you-wait-participate)

Which of the following is true about linear regression models?

1.  The regression line always passes through the origin (x = 0, y = 0).
2.  The slope indicates the average change in the outcome for a one-unit increase in the predictor.
3.  The intercept indicates the average value of the predictor when the outcome is 0.
4.  The least squares regression line minimizes the sum of the vertical distances between the observed and predicted values of the outcome.

## Question 28

[Link to slides](https://sta199-f26.github.io/slides/17-linear-regression-multiple-predictors-slides.html#/participate-2) · [Link to course notes](https://sta199-f26.github.io/slides/17-linear-regression-multiple-predictors.html#participate-2)

What do the following look like on a scatterplot?

- **Tier 1:** \\\widehat{\text{mental distress %}} = 6.04 + 0.379 \times \text{loneliness %}\\
- **Tier 2:** \\\widehat{\text{mental distress %}} = 5.66 + 0.379 \times \text{loneliness %}\\
- **Tier 3:** \\\widehat{\text{mental distress %}} = 4.63 + 0.379 \times \text{loneliness %}\\

1.  Parallel lines with different intercepts
2.  Parallel lines with the same intercept
3.  Lines with different slopes and different intercepts
4.  Lines with different slopes and the same intercept

# Lecture 18: Model selection and overfitting

## Question 29

[Link to slides](https://sta199-f26.github.io/slides/18-model-selection-overfitting-slides.html#/participate) · [Link to course notes](https://sta199-f26.github.io/slides/18-model-selection-overfitting.html#participate)

We want to predict `mental_distress` using backward elimination with adjusted \\R^2\\ as the decision criterion. The candidate predictors are `development_tier`, `loneliness`, and `short_sleep`. Which variable should we drop in Step 1 of backward elimination?

| Predictor removed | Adjusted R² |
|:------------------|------------:|
| None (full model) |      0.6780 |
| Development tier  |      0.5868 |
| Loneliness        |      0.6121 |
| Short sleep       |      0.6810 |

1.  Development tier
2.  Loneliness
3.  Short sleep
4.  None; keep all three predictors

## Question 30

[Link to slides](https://sta199-f26.github.io/slides/18-model-selection-overfitting-slides.html#/participate-1) · [Link to course notes](https://sta199-f26.github.io/slides/18-model-selection-overfitting.html#participate-1)

Which variable should we drop in Step 2 of backward elimination, starting from the model `mental_distress ~ development_tier + loneliness`?

| Predictor removed    | Adjusted R² |
|:---------------------|------------:|
| None (current model) |      0.6810 |
| Development tier     |      0.5881 |
| Loneliness           |      0.5452 |

1.  Development tier
2.  Loneliness
3.  None; keep both predictors and stop

# Lecture 19: Logistic regression I

## Question 31

[Link to slides](https://sta199-f26.github.io/slides/19-logistic-regression-I-slides.html#/participate) · [Link to course notes](https://sta199-f26.github.io/slides/19-logistic-regression-I.html#participate)

If \\p\\ is the probability of success, what is the following called?

\\ \frac{p}{1-p} \\

1.  Probability of failure
2.  Odds of failure
3.  Odds of success
4.  Log-odds of success

# Lecture 21: Spending your data

## Question 32

[Link to slides](https://sta199-f26.github.io/slides/21-spending-your-data-slides.html#/while-you-wait-participate) · [Link to course notes](https://sta199-f26.github.io/slides/21-spending-your-data.html#while-you-wait-participate)

What does [`set.seed()`](https://rdrr.io/r/base/Random.html) do?

1.  It generates a random number each time it is called.
2.  It seeds the data randomly.
3.  It sets the random number generator to a specific state so results are reproducible.
4.  It avoids skewness in results.

## Question 33

[Link to slides](https://sta199-f26.github.io/slides/21-spending-your-data-slides.html#/participate) · [Link to course notes](https://sta199-f26.github.io/slides/21-spending-your-data.html#participate)

We split the `chicago_taxi` data into training (`chicago_taxi_train`) and testing (`chicago_taxi_test`) sets. Which dataset should we use for exploratory data analysis?

1.  The entire data `chicago_taxi`
2.  The training data `chicago_taxi_train`
3.  The testing data `chicago_taxi_test`

## Question 34

[Link to slides](https://sta199-f26.github.io/slides/21-spending-your-data-slides.html#/participate-1) · [Link to course notes](https://sta199-f26.github.io/slides/21-spending-your-data.html#participate-1)

Which of the following best describes the area annotated on the ROC curve?

[![ROC curve with sensitivity on the y-axis and 1 - specificity on the x-axis. The bottom right corner of the plot, where 1 - specificity is 1 and sensitivity is 0, is circled and marked with a question mark.](../slides/images/21/roc-curve-annotated-question.png)](../slides/images/21/roc-curve-annotated-question.png)

1.  Where all positives are classified as positive, and all negatives are classified as negative
2.  Where true positive rate = false positive rate
3.  Where all positives are classified as negative, and all negatives are classified as positive

# Lecture 23: Quantifying uncertainty

## Question 35

[Link to slides](https://sta199-f26.github.io/slides/23-quantifying-uncertainty-slides.html#/participate-2) · [Link to course notes](https://sta199-f26.github.io/slides/23-quantifying-uncertainty.html#participate-2)

Students in the class reported their average daily screen time (`screen`, in hours) and their average nightly sleep (`sleep`, in hours) over the past week. Below is a 95% bootstrap confidence interval for the slope of the model predicting sleep from screen time.

``` downlit
set.seed(1116)

obs_fit <- screen_sleep |>
  specify(sleep ~ screen) |>
  fit()

boot_fits <- screen_sleep |>
  specify(sleep ~ screen) |>
  generate(reps = 1000, type = "bootstrap") |>
  fit()

boot_fits |>
  get_confidence_interval(
    point_estimate = obs_fit,
    level = 0.95,
    type = "percentile"
  ) |>
  filter(term == "screen")
```

    # A tibble: 1 × 3
      term   lower_ci upper_ci
      <chr>     <dbl>    <dbl>
    1 screen  -0.0922    0.532

The interval includes 0. What does that tell us?

# Lecture 24: Making decisions

## Question 36

[Link to slides](https://sta199-f26.github.io/slides/24-making-decisions-slides.html#/participate) · [Link to course notes](https://sta199-f26.github.io/slides/24-making-decisions.html#participate)

Which of the following is true about confidence intervals?

1.  They’re for a sample statistic.
2.  They’re for a population parameter.
3.  They can be for either a sample statistic or a population parameter.
4.  They’re neither for a sample statistic nor a population parameter.

## Question 37

[Link to slides](https://sta199-f26.github.io/slides/24-making-decisions-slides.html#/participate-1) · [Link to course notes](https://sta199-f26.github.io/slides/24-making-decisions.html#participate-1)

If you want to be very certain (i.e., more confident) that you capture the population parameter, should you use a wider or a narrower interval?

1.  Wider
2.  Narrower
3.  Depends on the situation

## Question 38

[Link to slides](https://sta199-f26.github.io/slides/24-making-decisions-slides.html#/participate-2) · [Link to course notes](https://sta199-f26.github.io/slides/24-making-decisions.html#participate-2)

For houses in Duke Forest, the slope of the model predicting price from area is 159. Which pair of hypotheses is correct for testing whether area is a useful predictor of price for houses in Duke Forest?

1.  \\H_0: b_1 = 0\\, \\H_A: b_1 \ne 0\\
2.  \\H_0: \beta_1 = 0\\, \\H_A: \beta_1 \ne 0\\
3.  \\H_0: \beta_1 = 159\\, \\H_A: \beta_1 \ne 159\\
4.  \\H_0: \beta_1 \ne 0\\, \\H_A: \beta_1 = 0\\

## Question 39

[Link to slides](https://sta199-f26.github.io/slides/24-making-decisions-slides.html#/participate-3) · [Link to course notes](https://sta199-f26.github.io/slides/24-making-decisions.html#participate-3)

The p-value for the test in the previous question is the probability of…

1.  observing a sample slope of 159 or more extreme, if \\\beta_1 = 0\\
2.  \\\beta_1\\ being 0, given that we observed a sample slope of 159
3.  observing a sample slope of exactly 159, if \\\beta_1 = 0\\
4.  the alternative hypothesis being true, given the data

## Question 40

[Link to slides](https://sta199-f26.github.io/slides/24-making-decisions-slides.html#/participate-4) · [Link to course notes](https://sta199-f26.github.io/slides/24-making-decisions.html#participate-4)

We simulate a null distribution of slopes by shuffling (permuting) prices across houses 1000 times, using `set.seed(1738)`. Before we plot it: where do you expect the null distribution of slopes to be centered?

1.  Around 0
2.  Around 159, the observed slope
3.  Around 1738, the seed
4.  Around the average house price
5.  It depends on the seed, so we can’t know ahead of time

## Question 41

[Link to slides](https://sta199-f26.github.io/slides/24-making-decisions-slides.html#/participate-5) · [Link to course notes](https://sta199-f26.github.io/slides/24-making-decisions.html#participate-5)

If we shade the area beyond \\\pm 159\\ on the null distribution, what will the shaded area look like?

1.  Essentially nothing will be shaded, because 159 is far out in the tails
2.  About 5% of the distribution will be shaded
3.  About half of the distribution will be shaded
4.  All of it will be shaded, because 159 \> 0

## Question 42

[Link to slides](https://sta199-f26.github.io/slides/24-making-decisions-slides.html#/participate-6) · [Link to course notes](https://sta199-f26.github.io/slides/24-making-decisions.html#participate-6)

R reports a p-value of 0. What’s the best interpretation?

1.  It is impossible to observe a slope of 159 if \\\beta_1 = 0\\
2.  None of the 1000 shuffled slopes were as or more extreme than 159, so the p-value is very small (less than 1/1000)
3.  We have proven that \\\beta_1 \ne 0\\
4.  Something went wrong with the simulation

## Question 43

[Link to slides](https://sta199-f26.github.io/slides/24-making-decisions-slides.html#/participate-7) · [Link to course notes](https://sta199-f26.github.io/slides/24-making-decisions.html#participate-7)

Which conclusion is best supported by this hypothesis test?

1.  Reject \\H_0\\: the data provide convincing evidence of a linear relationship between area and price for houses in Duke Forest
2.  Reject \\H_0\\: we’ve shown that \\\beta_1 = 159\\
3.  Reject \\H_0\\: larger area causes houses in Duke Forest to be more expensive
4.  Fail to reject \\H_0\\: the p-value is 0, which is less than any reasonable cutoff

## Question 44

[Link to slides](https://sta199-f26.github.io/slides/24-making-decisions-slides.html#/participate-8) · [Link to course notes](https://sta199-f26.github.io/slides/24-making-decisions.html#participate-8)

In the screen time and sleep example, the p-value for testing whether there is a linear relationship between screen time and sleep was about 0.23, so we fail to reject \\H_0\\. What does that mean?

1.  There is no relationship between screen time and sleep
2.  These data don’t provide convincing evidence of a relationship between screen time and sleep
3.  Screen time has no effect on sleep
4.  We’ve proven \\H_0\\ is true

# Lecture 25: Looking further

## Question 45

[Link to slides](https://sta199-f26.github.io/slides/25-looking-further-slides.html#/participate-3) · [Link to course notes](https://sta199-f26.github.io/slides/25-looking-further.html#participate-3)

A study investigating sex discrimination in the 1970s asked 48 bank supervisors who identified as male to decide whether a candidate should be promoted, based on personnel files that were identical except that half of them indicated the candidate was male and the other half indicated the candidate was female. Which of the following is the correct null hypothesis for this study? Select all that apply.

1.  Sex and promotion decision are independent
2.  Sex and promotion decision are dependent
3.  Males are more likely to be promoted
4.  Females are more likely to be promoted
5.  Males and females are equally likely to be promoted

## Question 46

[Link to slides](https://sta199-f26.github.io/slides/25-looking-further-slides.html#/participate-4) · [Link to course notes](https://sta199-f26.github.io/slides/25-looking-further.html#participate-4)

Which of the following is the correct alternative hypothesis for the study in the previous question?

1.  Males are more likely to be promoted
2.  Females are more likely to be promoted
3.  Males and females are equally likely to be promoted
4.  Males and females are not equally likely to be promoted

## Question 47

[Link to slides](https://sta199-f26.github.io/slides/25-looking-further-slides.html#/whats-the-chance-of-winning) · [Link to course notes](https://sta199-f26.github.io/slides/25-looking-further.html#whats-the-chance-of-winning)

What is the probability of getting an outcome \\\ge\\ 4 when rolling a 6-sided die? What is the probability when rolling a 12-sided die?

1.  6-sided: \\\frac{3}{4}\\, 12-sided: \\\frac{1}{2}\\
2.  6-sided: \\\frac{1}{3}\\, 12-sided: \\\frac{2}{3}\\
3.  6-sided: \\\frac{1}{2}\\, 12-sided: \\\frac{3}{4}\\
4.  6-sided: \\\frac{2}{3}\\, 12-sided: \\\frac{1}{3}\\

## Question 48

[Link to slides](https://sta199-f26.github.io/slides/25-looking-further-slides.html#/initial-guess) · [Link to course notes](https://sta199-f26.github.io/slides/25-looking-further.html#initial-guess)

There are two dice, A and B. One of them is the good die (12-sided) and the other is the bad die (6-sided). You have no idea whether I have chosen A to be the good die or the bad die. Before we collect any data, what is your best guess for the probability that A is the good die and B is the bad die?

1.  P(A good, B bad) = 0.33; P(A bad, B good) = 0.67
2.  P(A good, B bad) = 0.50; P(A bad, B good) = 0.50
3.  P(A good, B bad) = 0; P(A bad, B good) = 1
4.  P(A good, B bad) = 0.25; P(A bad, B good) = 0.75
