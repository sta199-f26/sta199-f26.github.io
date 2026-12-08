# Wooclap questions from lectures

Suggested answers

1.  The 94 rows were removed from the plot and not included in the box plot. The warning says they contain “non-finite” values, which most often means they’re missing (`NA`) for the variable being plotted, so ggplot2 has nothing to draw for them.
2.  \(c\) The data are being visualized with a scatterplot (`geom_point()`) and a smooth line (`geom_smooth()`). `mtcars` is the data frame, not a variable, the function in the blank is `aes()`, and no variable is mapped to color.
3.  \(c\) Must refer to variable in a data frame with `$`: `gss$happiness`. `happiness` is a column in `gss`, not an object in the environment, so R can’t find it on its own.
4.  \(c\) It passes the output from the previous command into the first argument of the function in the next command.
5.  \(c\) 3 columns, can’t tell how many rows. `select()` keeps 3 columns, but how many rows `filter()` keeps depends on how many observations have `x1 == "a"`, which we don’t know.
6.  Answers will vary. Some good first steps: read the documentation (codebook) to learn what each row and column represents, check the number of rows and columns (e.g., with `glimpse()` or `dim()`), check the type of each variable, look for missing values, calculate summary statistics, and visualize the distributions of individual variables and the relationships between them.
7.  \(b\) Binwidth = 5. A binwidth of 1 is too narrow and gives a noisy histogram, while binwidths of 10 and 25 are too wide and hide the shape of the distribution.
8.  \(b\) `group_by(gerry_24)`. Grouping before `summarize()` calculates the summary statistics for each level of `gerry_24`.
9.  \(b\) and (d). `count(state)` counts the number of rows for each state, in a column called `n`. Then you can sort the counts with `arrange(desc(n))` or with the `sort = TRUE` argument of `count()`. `sort()` is for vectors, not data frames.
10. \(a\) Plot A. `color = gerry_22` is mapped only in `geom_boxplot()`, so the box plots are colored and the points from `geom_beeswarm()` are not. In Plot D, the color mapping is in `ggplot()`, so it applies to both the box plots and the points.
11. `<=`: (iii) is less than or equal to?; `>=`: (iv) is greater than or equal to?; `==`: (ii) is exactly equal to?; `!=`: (i) is not equal to?
12. is x AND y?: (ii) `x & y`; is x OR y?: (iii) `x | y`; is x NA?: (iv) `is.na(x)`; is x not NA?: (i) `!is.na(x)`
13. (c), (a), (b). First create the `swing_state` variable, then group by it, then summarize to find the mean sales tax for each type of state.
14. BLANK 1: `mutate`, BLANK 2: `if_else`, BLANK 3: `%in%`.
15. \(c\) `group_by(swing_state)`. `filter()` would keep only the swing states, so there would be nothing to compare them to, and `list_of_swing_states` is a vector, not a column in `sales_taxes`.
16. `case_when`. Unlike `if_else()`, `case_when()` can handle more than two conditions.
17. \(a\) character. All elements of a vector have the same type, so the doubles are coerced to characters: `"a"`, `"b"`, `"c"`, `"1"`, `"2"`, `"3"`.
18. \(b\) `"double"`. `1.2` is a double and `3L` is an integer, and the integer is coerced to a double.
19. \(c\) Change the CSS selector. The page and the functions stay the same; only the elements you’re selecting change.
20. (a), (c), (d), (b). Read the page into R with `read_html()`, use the SelectorGadget to identify the elements you want, parse the elements with other **rvest** functions (e.g., `html_elements()` and `html_text()`), and put the results together in a tibble.
21. \(d\) 0.50. There is a moderate, positive relationship between the two variables: y tends to increase as x increases, but with a lot of scatter around the trend.
22. \(b\) For each percentage-point county food-insecurity prevalence is higher, mental-distress prevalence is expected to be higher, on average, by 0.184 percentage points. These are observational data, so we can’t make a causal claim as in (a). Option (c) switches the outcome and the predictor, and (d) is about individuals and days, but the data are prevalences for counties.
23. \(a\) For a county with 0% food-insecurity prevalence, the model predicts 15.2% mental-distress prevalence.
24. \(a\) overpredicted mental-distress prevalence. Residual = observed - predicted, so a negative residual means that the predicted value was higher than the observed value. Mental-distress prevalence is the outcome, so it’s the variable the model predicts.
25. \(b\) `fct_relevel`. It moves `"Tier 3"` to be the first level of the factor, which makes it the baseline.
26. \(b\) Tier 2. The output has coefficients for Tier 1 and Tier 3 but not for Tier 2, so Tier 2 is the baseline.
27. \(b\) The slope indicates the average change in the outcome for a one-unit increase in the predictor. The line doesn’t need to pass through the origin, the intercept is the predicted value of the outcome when the predictor is 0, and the least squares line minimizes the sum of the **squared** residuals.
28. \(a\) Parallel lines with different intercepts. All three lines have the same slope, 0.379, and different intercepts.
29. \(c\) Short sleep. Removing it results in the highest adjusted \\R^2\\ (0.6810), which is also higher than the adjusted \\R^2\\ of the full model (0.6780).
30. \(c\) None; keep both predictors and stop. Removing either predictor decreases adjusted \\R^2\\, so the selected model is `mental_distress ~ development_tier + loneliness`.
31. \(c\) Odds of success.
32. \(c\) It sets the random number generator to a specific state so results are reproducible.
33. \(b\) The training data `chicago_taxi_train`. The testing data are set aside for evaluating the final model, so we shouldn’t look at them while exploring the data and building models.
34. \(c\) Where all positives are classified as negative, and all negatives are classified as positive. At this point, sensitivity (true positive rate) is 0 and 1 - specificity (false positive rate) is 1, i.e., every prediction is wrong.
35. The interval goes from about -0.09 to 0.53 hours, so 0 is a plausible value for the slope of the population model. That means these data don’t provide convincing evidence of a linear relationship between screen time and sleep: the true slope could be negative, zero, or positive.
36. \(b\) They’re for a population parameter. We know the value of the sample statistic; the interval gives a range of plausible values for the population parameter we’re estimating.
37. \(a\) Wider. To be more confident that you capture the parameter, you need to give a wider range of plausible values.
38. \(b\) \\H_0: \beta_1 = 0\\, \\H_A: \beta_1 \ne 0\\. Hypotheses are about population parameters (\\\beta_1\\), not sample statistics (\\b_1\\), and the null hypothesis is the “nothing is going on” hypothesis that area is not a useful predictor of price.
39. \(a\) observing a sample slope of 159 or more extreme, if \\\beta_1 = 0\\. The p-value is calculated assuming the null hypothesis is true; it’s not the probability that the null or the alternative hypothesis is true.
40. \(a\) Around 0. Shuffling prices across houses breaks any relationship between area and price, so the simulated slopes are centered at the null value, 0.
41. \(a\) Essentially nothing will be shaded, because 159 is far out in the tails of the null distribution.
42. \(b\) None of the 1000 shuffled slopes were as or more extreme than 159, so the p-value is very small (less than 1/1000). It’s not impossible to observe such a slope if \\\beta_1 = 0\\, just very unlikely, and a hypothesis test never proves a hypothesis.
43. \(a\) Reject \\H_0\\: the data provide convincing evidence of a linear relationship between area and price for houses in Duke Forest. The test doesn’t show that \\\beta_1\\ is equal to the observed slope, these are observational data so we can’t make a causal claim, and a small p-value means we reject the null hypothesis, not fail to reject it.
44. \(b\) These data don’t provide convincing evidence of a relationship between screen time and sleep. Failing to reject the null hypothesis doesn’t prove that it’s true, and with observational data we can’t make claims about the effect of screen time.
45. \(a\) and (e). The null hypothesis is that sex and promotion decision are independent, i.e., males and females are equally likely to be promoted (\\p\_{Male} = p\_{Female}\\).
46. \(d\) Males and females are not equally likely to be promoted (\\p\_{Male} \ne p\_{Female}\\). The alternative hypothesis is that sex and promotion decision are dependent.
47. \(c\) 6-sided: \\\frac{1}{2}\\, 12-sided: \\\frac{3}{4}\\. Rolling 4, 5, or 6 on a 6-sided die is 3 of 6 outcomes, and rolling 4 through 12 on a 12-sided die is 9 of 12 outcomes.
48. \(b\) P(A good, B bad) = 0.50; P(A bad, B good) = 0.50. With no information about which die is which, both possibilities are equally likely.
