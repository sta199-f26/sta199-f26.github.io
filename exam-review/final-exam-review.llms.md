# Final exam review

Questions

> **NOTE:**
>
> Suggested answers can be found [here](../exam-review/final-exam-review-A.llms.md), but resist the urge to peek before you go through it yourself.

# Medley

## Question 1

Which of the following creates a scatterplot of `score` vs. `runtime` from a data frame called `movies`, where **all** points are blue and there is no legend?

1.  ``` downlit
    ggplot(movies, aes(x = runtime, y = score, color = "blue")) +
      geom_point()
    ```

2.  ``` downlit
    ggplot(movies, aes(x = runtime, y = score, color = blue)) +
      geom_point()
    ```

3.  ``` downlit
    ggplot(movies, aes(x = runtime, y = score)) +
      geom_point(aes(color = "blue"))
    ```

4.  ``` downlit
    ggplot(movies, aes(x = runtime, y = score)) +
      geom_point(color = "blue")
    ```

## Question 2

The data frame `df_scores` is shown below.

    # A tibble: 5 × 3
         id group score
      <int> <chr> <dbl>
    1     1 A        50
    2     2 B        40
    3     3 A        30
    4     4 B        NA
    5     5 C        10

How many rows does the result of the following pipeline have?

``` downlit
df_scores |>
  filter(group != "A", score < 45)
```

1.  1

2.  2

3.  3

4.  4

## Question 3

The data frame `quizzes` is shown below.

    # A tibble: 3 × 4
      student quiz_1 quiz_2 quiz_3
      <chr>    <dbl>  <dbl>  <dbl>
    1 Ada          8      9     10
    2 Ben          6      7      9
    3 Cal          9      7      8

You want to make a plot that starts with `ggplot(aes(x = quiz, y = score, color = student))`. Which of the following prepares the data for this plot?

1.  `quizzes |> pivot_wider(names_from = quiz, values_from = score)`

2.  `quizzes |> pivot_longer(cols = student, names_to = "quiz", values_to = "score")`

3.  `quizzes |> pivot_longer(cols = !student, names_to = "quiz", values_to = "score")`

4.  `quizzes |> pivot_longer(cols = !student, names_to = "score", values_to = "quiz")`

## Question 4

The data frames `students` and `exams` are shown below.

    # A tibble: 3 × 2
         id name 
      <dbl> <chr>
    1     1 Ada  
    2     2 Ben  
    3     3 Cal  

    # A tibble: 3 × 2
         id  exam
      <dbl> <dbl>
    1     1    95
    2     2    88
    3     4    91

Which function goes in the blank to get the output shown below?

``` r
students |>
   _____(exams, join_by(id))
```

    # A tibble: 3 × 3
         id name   exam
      <dbl> <chr> <dbl>
    1     1 Ada      95
    2     2 Ben      88
    3     4 <NA>     91

1.  `anti_join`

2.  `full_join`

3.  `inner_join`

4.  `left_join`

5.  `right_join`

## Question 5

What is the output of `typeof(c(FALSE, 3L, 1.2))`?

1.  `"character"`

2.  `"double"`

3.  `"integer"`

4.  `"logical"`

## Question 6

The first few lines of the file `survey.csv` are shown below.

``` default
Dining survey
Collected in Fall 2026
name,year,visits
Ada,Junior,12
Ben,N/A,7
Cal,Senior,N/A
```

Which of the following reads this file in with the correct column names and with each `N/A` treated as a missing value?

1.  `read_csv("survey.csv", na = c("", "NA", "N/A"))`

2.  `read_csv("survey.csv", skip = 2, na = c("", "NA", "N/A"))`

3.  `read_csv("survey.csv", skip = 3, na = c("", "NA", "N/A"))`

4.  `read_csv("survey.csv", skip = 2)`

## Question 7

When we scraped opinion articles from The Chronicle, we wrote the scraping code in an R script, saved the scraped data to a file, and then read that file into a Quarto document for the analysis. What is the main reason for **not** putting the scraping code directly in the Quarto document?

1.  The **rvest** package doesn’t work in Quarto documents.

2.  Quarto documents can’t display data that come from the web.

3.  The website would be scraped again each time the document is rendered.

4.  Data scraped in a Quarto document can’t be saved as a CSV file.

## Question 8

A poll of a random sample of likely voters finds that 48% support Candidate A and 46% support Candidate B, with a margin of error of \\\pm\\ 3 percentage points for each estimate. Which of the following headlines represents these results most responsibly?

1.  “Candidate A will win the election”

2.  “Candidate A is ahead of Candidate B among all voters”

3.  “Support for Candidate A is exactly 2 percentage points higher than support for Candidate B”

4.  “No clear leader: the difference between the candidates is within the poll’s uncertainty”

## Question 9

A company trains a model on its past hiring decisions to predict which applicants to interview. Gender is not one of the predictors in the model, so the company claims that the model can’t be biased by gender. Which of the following is the best response to this claim?

1.  The claim is wrong. Other predictors can act as proxies for gender, and past hiring decisions may themselves be biased.

2.  The claim is wrong. A model can only be unbiased if it includes all available variables, including gender.

3.  The claim is correct. A model can’t use information that isn’t one of its predictors.

4.  The claim is correct, as long as the model is trained on a large enough number of past decisions.

## Question 10

A model predicts a wait time of 7 minutes for a campus bus that actually arrives after 5.5 minutes. Which of the following is true?

1.  The residual is 1.5, the model underpredicted the wait time.

2.  The residual is 1.5, the model overpredicted the wait time.

3.  The residual is -1.5, the model overpredicted the wait time.

4.  The residual is -1.5, the model underpredicted the wait time.

## Question 11

In which case is a linear model most appropriate?

[![](final-exam-review_files/figure-html/unnamed-chunk-8-1.png)](final-exam-review_files/figure-html/unnamed-chunk-8-1.png)

## Question 12

In the plot below, the solid line is the least squares regression line fit to all of the points, and the dashed line is the least squares regression line fit without the point marked with a triangle.

[![](final-exam-review_files/figure-html/influential-point-1.png)](final-exam-review_files/figure-html/influential-point-1.png)

Which of the following best describes the point marked with a triangle?

1.  It is neither a leverage point nor an influential point.

2.  It is a leverage point, but not an influential point.

3.  It is an influential point, but not a leverage point.

4.  It is both a leverage point and an influential point.

## Question 13

Which of the following is true about the models below? Note that both models are fit to equally sized datasets (n = 100).

[![](final-exam-review_files/figure-html/unnamed-chunk-9-1.png)](final-exam-review_files/figure-html/unnamed-chunk-9-1.png)

1.  AUC of Model I \> AUC of Model II

2.  p-value for the slope of Model I \> p-value for the slope of Model II

3.  R-squared of Model I \> R-squared of Model II

4.  Log-odds of Model I \> Log-odds of Model II

## Question 14

You’re using backward elimination with adjusted \\R^2\\ to select a model for predicting the prices of used cars. You start with a full model with three predictors: `age`, `mileage`, and `color`. The adjusted \\R^2\\ values of the full model and of the models with one predictor removed are shown below.

| Predictor removed | Adjusted \\R^2\\ |
|-------------------|------------------|
| None (full model) | 0.782            |
| `age`             | 0.701            |
| `mileage`         | 0.745            |
| `color`           | 0.786            |

What should you do in this step?

1.  Remove `age`, since removing it changes adjusted \\R^2\\ the most.

2.  Remove `mileage`, since its adjusted \\R^2\\ is between the other two.

3.  Remove `color`, since removing it results in the highest adjusted \\R^2\\.

4.  Keep all three predictors, since the full model always has the highest adjusted \\R^2\\.

## Question 15

In logistic regression, the response variable `y` is what type?

1.  Numerical continuous.

2.  Numerical discrete.

3.  Categorical with two levels.

4.  Categorical with three levels.

## Question 16

A logistic regression model predicts whether an email is spam, where spam is the **positive** outcome. The model misclassifies an email from your grandmother as spam. That’s an example of a…

1.  False positive.

2.  False negative.

## Question 17

You fit a logistic regression model with many predictors to a training set. The model correctly classifies 98% of the observations in the training set but only 61% of the observations in the testing set. Which of the following is the best explanation for this?

1.  The model is overfit: it captured random noise in the training set that doesn’t generalize to new data.

2.  The model has too few predictors to capture the relationships in the training set.

3.  The testing set should have been used to fit the model as well.

4.  The model has high sensitivity but low specificity.

## Question 18

A hospital uses a model to screen patients for a serious disease that is treatable if caught early. Patients who are classified as positive get an inexpensive and safe follow-up test. Missing a patient who has the disease is much worse than sending a healthy patient to the follow-up test. Which of the following should the hospital prioritize when choosing a classification threshold?

1.  High specificity, to keep the false negative rate low.

2.  High specificity, to keep the false positive rate low.

3.  High sensitivity, to keep the false negative rate low.

4.  High sensitivity, to keep the false positive rate low.

## Question 19

What is sampling variability?

1.  The variability of the outcome variable.

2.  The variability of a statistic across different samples from the same population.

3.  The difference between a treatment and control group.

4.  The variability across different models.

## Question 20

Which of the following is true about bootstrapping?

1.  Bootstrap samples are drawn from the original sample with replacement.

2.  Bootstrap samples are the same size (n) as our original sample.

3.  The bootstrap uses the original sample to approximate the entire population.

4.  All of the above.

## Question 21

How much of a distribution is to the **right** of its 0.975 quantile?

1.  0.975%

2.  2.5%

3.  50%

4.  97.5%

## Question 22

A survey based on a random sample of 2,045 American teenagers found that a 95% confidence interval for the mean number of texts sent per month was (1450, 1550). A valid interpretation of this interval is

1.  95% of all teens who text send between 1450 and 1550 text messages per month.

2.  If a new survey with the same sample size were to be taken, there is a 95% chance that the mean number of texts in the sample would be between 1450 and 1550.

3.  We are 95% confident that the mean number of texts per month of all American teens is between 1450 and 1550.

4.  We are 95% confident that, were we to repeat this survey, the mean number of texts per month of those taking part in the survey would be between 1450 and 1550.

## Question 23

You fit a model predicting exam score from hours of study, using a random sample of students, and the slope is 5 points per hour. You then construct a bootstrap distribution of the slope, and its standard deviation is 0.5. Using the standard error method, what are the approximate margin of error and 95% confidence interval for the slope?

1.  Margin of error: 0.5, confidence interval: (4.5, 5.5)

2.  Margin of error: 1, confidence interval: (4, 6)

3.  Margin of error: 1, confidence interval: (-1, 1)

4.  Margin of error: 2, confidence interval: (3, 7)

## Question 24

If the p-value is 0.06 and our discernibility level is 0.01, what do we do?

1.  Accept the null.

2.  Fail to reject the null.

3.  Reject the null.

4.  Eat the null.

## Question 25

If the p-value is 0.0342 and our discernibility level is 0.05, what do we do?

1.  Reject the null.

2.  Accept the null.

3.  Fail to reject the null.

4.  Reject the alternative.

# General Social Survey

The General Social Survey is a high-quality survey which gathers data on American society and opinions, conducted since 1972. This data set is a sample of 500 entries from the GSS, spanning years 1973-2018, including demographic markers and some economic variables.[^1]

``` downlit
gss
```

    # A tibble: 500 × 11
        year   age sex    college   partyid hompop hours income class finrela weight
       <dbl> <dbl> <fct>  <fct>     <fct>    <dbl> <dbl> <ord>  <fct> <fct>    <dbl>
     1  2014    36 male   degree    ind          3    50 $2500… midd… below …  0.896
     2  1994    34 female no degree rep          4    31 $2000… work… below …  1.08 
     3  1998    24 male   degree    ind          1    40 $2500… work… below …  0.550
     4  1996    42 male   no degree ind          4    40 $2500… work… above …  1.09 
     5  1994    31 male   degree    rep          2    40 $2500… midd… above …  1.08 
     6  1996    32 female no degree rep          4    53 $2500… midd… average  1.09 
     7  1990    48 female no degree dem          2    32 $2500… work… below …  1.06 
     8  2016    36 female degree    ind          1    20 $2500… midd… above …  0.478
     9  2000    30 female degree    rep          5    40 $2500… midd… average  1.10 
    10  1998    33 female no degree dem          2    40 $1500… work… far be…  0.550
    # ℹ 490 more rows

Suppose you want to estimate the correlation between `hours` (number of hours worked in week before survey, truncated at 89) and `age` (age at time of survey, truncated at 89).

## Question 26

Which of the following is the **best** estimate of the correlation between `hours` and `age`?

[![](final-exam-review_files/figure-html/unnamed-chunk-11-1.png)](final-exam-review_files/figure-html/unnamed-chunk-11-1.png)

1.  -0.7

2.  0

3.  0.9

4.  0.6

## Question 27

Fill in the blank in the code below for computing the correlation between `hours` and `age`.

``` r
gss |>
  _____(r = cor(hours, age))
```

1.  `filter`

2.  `mutate`

3.  `summarize`

4.  `group_by`

## Question 28

Fill in the blanks in the code below for simulating the bootstrap distribution of the correlation between `hours` and `age` using 1,000 bootstrap samples.

``` r
gss |>
   specify(hours ~ age) |>
   _[BLANK 1]_(reps = 1000, type = "_[BLANK 2]_") |>
   calculate(stat = "correlation")
```

1.  BLANK 1: `hypothesize`, BLANK 2: `bootstrap`

2.  BLANK 1: `mutate`, BLANK 2: `permute`

3.  BLANK 1: `generate`, BLANK 2: `bootstrap`

4.  BLANK 1: `generate`, BLANK 2: `permute`

## Question 29

The bootstrap distribution from the previous question is visualized below. What is the approximate 95% confidence interval for the correlation between `hours` and `age`?

[![](final-exam-review_files/figure-html/unnamed-chunk-14-1.png)](final-exam-review_files/figure-html/unnamed-chunk-14-1.png)

1.  (-0.15, 0.15)

2.  (-0.10, 0.10)

3.  (-0.05, 0.05)

4.  (0.05, 0.15)

# Diamonds

In this part, you’ll work with a random sample of 1,000 diamonds from the `diamonds` dataset in the **ggplot2** package. The data frame is called `diamonds_review`, and the variables we’ll use are:

| Variable | Description                                                  |
|:---------|:-------------------------------------------------------------|
| `carat`  | Weight of the diamond, in carats                             |
| `cut`    | Quality of the cut: Fair, Good, Very Good, Premium, or Ideal |
| `color`  | Diamond color, from D (best) to J (worst)                    |
| `price`  | Price, in US dollars                                         |
| `ideal`  | Whether the diamond has an Ideal cut: `"No"` or `"Yes"`      |

    # A tibble: 1,000 × 5
       carat cut       color price ideal
       <dbl> <ord>     <ord> <int> <fct>
     1  0.58 Ideal     H      1421 Yes  
     2  1.31 Ideal     H      7519 Yes  
     3  1.54 Fair      I      6375 No   
     4  0.51 Very Good G      1438 No   
     5  1.28 Ideal     F     12841 Yes  
     6  0.3  Premium   G       776 No   
     7  1.05 Ideal     G      4608 Yes  
     8  0.51 Ideal     I      1575 Yes  
     9  1.07 Premium   H      4194 No   
    10  0.52 Premium   G      1577 No   
    # ℹ 990 more rows

## Question 30

Consider the following code and its output.

``` downlit
diamonds_review |>
  count(cut, color) |>
  pivot_wider(names_from = color, values_from = n)
```

    # A tibble: 5 × 8
      cut           D     E     F     G     H     I     J
      <ord>     <int> <int> <int> <int> <int> <int> <int>
    1 Fair          2     4     8     4     7     8     4
    2 Good         15    20    16    17     9     8     5
    3 Very Good    27    34    48    44    29    17    10
    4 Premium      33    39    33    46    57    25    13
    5 Ideal        50    81    69    83    70    43    22

Which of the following are **TRUE**? **Select all that apply.**

1.  Each row of the output represents a diamond.

2.  The output has 5 rows and 8 columns.

3.  Without the last step, the result would have 35 rows and 3 columns.

4.  The values in the D through J columns are mean prices.

5.  A stacked bar plot would be appropriate for visualizing the relationship between `cut` and `color`.

## Question 31

A teammate wants a data frame containing only the diamonds in `diamonds_review` with Fair, Good, or Very Good cuts, with the same columns as `diamonds_review`. They plan to use a join, and create the following data frame.

``` downlit
cuts_of_interest_df <- tibble(cut = c("Fair", "Good", "Very Good"))
```

All three of these cut levels appear in `diamonds_review`, and each appears exactly once in `cuts_of_interest_df`. Which of the following returns the data frame your teammate wants, ignoring row order and variable types? **Select all that apply.**

1.  `diamonds_review |> inner_join(cuts_of_interest_df, by = join_by(cut))`

2.  `diamonds_review |> left_join(cuts_of_interest_df, by = join_by(cut))`

3.  `diamonds_review |> right_join(cuts_of_interest_df, by = join_by(cut))`

4.  `diamonds_review |> full_join(cuts_of_interest_df, by = join_by(cut))`

## Question 32

Instead of using a join, another teammate uses the pipeline below to create a data frame called `diamonds_selected` containing only diamonds with Fair, Good, or Very Good cuts, and saves it to `data/diamonds-selected.csv`. Assume the `data` folder already exists.

``` r
cuts_of_interest <- c("Fair", "Good", "Very Good")

diamonds_selected <- diamonds_review |>
  _[BLANK 1]_(cut _[BLANK 2]_ cuts_of_interest)

_[BLANK 3]_(diamonds_selected, "data/diamonds-selected.csv")
```

Fill in the three blanks.

## Question 33

You want to classify diamonds as having an Ideal cut or not. You split the data and fit two logistic regression models to the training set: one using weight and price, and another using weight alone.

``` downlit
set.seed(221)

diamonds_review_split <- initial_split(diamonds_review, prop = 0.75)
diamonds_review_train <- training(diamonds_review_split)
diamonds_review_test <- testing(diamonds_review_split)

diamonds_ideal_fit <- logistic_reg() |>
  fit(ideal ~ carat + price, data = diamonds_review_train)

diamonds_carat_fit <- logistic_reg() |>
  fit(ideal ~ carat, data = diamonds_review_train)
```

The area under the ROC curve (AUC) for each model, evaluated on the same testing set and treating `"Yes"` as the **positive** outcome, is shown below.

``` downlit
diamonds_review_aug <- augment(
  diamonds_ideal_fit,
  new_data = diamonds_review_test
)
diamonds_carat_aug <- augment(
  diamonds_carat_fit,
  new_data = diamonds_review_test
)

bind_rows(
  roc_auc(
    diamonds_review_aug,
    truth = ideal,
    .pred_Yes,
    event_level = "second"
  ) |>
    mutate(model = "carat + price"),
  roc_auc(
    diamonds_carat_aug,
    truth = ideal,
    .pred_Yes,
    event_level = "second"
  ) |>
    mutate(model = "carat only")
) |>
  select(model, .estimate)
```

    # A tibble: 2 × 2
      model         .estimate
      <chr>             <dbl>
    1 carat + price     0.563
    2 carat only        0.521

If your goal is to distinguish Ideal from non-Ideal diamonds across classification thresholds, which model would you choose based on these results?

1.  `carat + price`, since its AUC is higher.

2.  `carat` only, since its AUC is lower.

3.  `carat` only, since models with fewer predictors always perform better on the testing set.

4.  Neither, since the models can only be compared after choosing a classification threshold.

## Question 34

The predictions for the testing set from the model using weight and price in Question 33, `diamonds_ideal_fit`, are summarized below. Treat `"Yes"` as the **positive** outcome.

``` downlit
diamonds_review_aug |>
  count(ideal, .pred_class)
```

    # A tibble: 4 × 3
      ideal .pred_class     n
      <fct> <fct>       <int>
    1 No    No            119
    2 No    Yes            22
    3 Yes   No             86
    4 Yes   Yes            23

1.  Identify the number of true positives, false positives, true negatives, and false negatives in the output.

2.  Write an expression for the false positive rate, using the counts in the output. You do not need to calculate the final numeric value.

3.  Explain why we evaluate these predictions on the testing set rather than the training set.

# Palmer penguins

In this part, you’ll work with measurements of penguins observed near Palmer Station, Antarctica. The data frame `penguins_review` contains the following variables, after removing observations with missing values for these variables.

| Variable            | Description                                   |
|:--------------------|:----------------------------------------------|
| `species`           | Penguin species: Adelie, Chinstrap, or Gentoo |
| `sex`               | Recorded sex: female or male                  |
| `flipper_length_mm` | Flipper length, in millimeters                |
| `body_mass_g`       | Body mass, in grams                           |

    # A tibble: 333 × 4
       species sex    flipper_length_mm body_mass_g
       <fct>   <fct>              <int>       <int>
     1 Adelie  male                 181        3750
     2 Adelie  female               186        3800
     3 Adelie  female               195        3250
     4 Adelie  female               193        3450
     5 Adelie  male                 190        3650
     6 Adelie  female               181        3625
     7 Adelie  male                 195        4675
     8 Adelie  female               182        3200
     9 Adelie  male                 191        3800
    10 Adelie  male                 198        4400
    # ℹ 323 more rows

## Question 35

You run the following code to create a new variable in the `penguins_review` data frame.

``` downlit
penguins_review |>
   mutate(
      flipper_group = case_when(
         flipper_length_mm > 190 ~ "Medium",
         flipper_length_mm > 210 ~ "Long",
         .default = "Short"
      )
   )
```

What is the value of `flipper_group` for a penguin with a flipper length of 220 millimeters?

1.  `"Medium"`

2.  `"Long"`

3.  `"Short"`

4.  `NA`

## Question 36

Consider the following pipeline. Every combination of `species` and `sex` appears in `penguins_review`.

``` downlit
penguins_review |>
   group_by(species, sex) |>
   summarize(median_mass = median(body_mass_g))
```

Which of the following are **TRUE** about the resulting data frame? **Select all that apply.**

1.  It has 6 rows.

2.  It has 3 columns.

3.  It is grouped by both `species` and `sex`.

4.  `median_mass` gives the median body mass for each distinct combination of species and sex.

5.  It has one row for each penguin in the original data frame.

## Question 37

You want to create a character variable called `mass_group` with the following logic:

- Below 3,500 grams: `"Small"`
- At least 3,500 but below 4,500 grams: `"Medium"`
- At least 4,500 grams: `"Large"`

You also want to move `body_mass_g` and `mass_group` to the beginning of the data frame, keeping all other columns. Fill in the five blanks in the pipeline below.

``` r
penguins_review <- penguins_review |>
  _[BLANK 1]_(
    mass_group = _[BLANK 2]_(
      body_mass_g < 3500 ~ "Small",
      body_mass_g >= 3500 _[BLANK 3]_ body_mass_g < 4500 ~ "Medium",
      body_mass_g _[BLANK 4]_ 4500 ~ "Large"
    )
  ) |>
  _[BLANK 5]_(body_mass_g, mass_group)
```

## Question 38

You fit a model predicting body mass from flipper length and species.

``` downlit
penguins_additive_fit <- linear_reg() |>
  fit(body_mass_g ~ flipper_length_mm + species, data = penguins_review)

tidy(penguins_additive_fit) |>
  select(term, estimate)
```

    # A tibble: 4 × 2
      term              estimate
      <chr>                <dbl>
    1 (Intercept)        -4013. 
    2 flipper_length_mm     40.6
    3 speciesChinstrap    -205. 
    4 speciesGentoo        285. 

Which of the following are **TRUE**? **Select all that apply.**

1.  The baseline species is Adelie.

2.  The model estimates a different slope for flipper length for each species.

3.  The intercept is the predicted body mass, in grams, for an Adelie penguin with a flipper length of 0 millimeters.

4.  The coefficient of `speciesGentoo` is the predicted difference in body mass, in grams, between Gentoo and Adelie penguins with the same flipper length.

5.  The intercept describes a typical penguin in these data.

## Question 39

You now consider a second model, fit to the same data, that includes an interaction between flipper length and species.

``` downlit
penguins_interaction_fit <- linear_reg() |>
  fit(body_mass_g ~ flipper_length_mm * species, data = penguins_review)
```

Compared with the model in Question 38, which of the following **must** be true? **Select all that apply.**

1.  The interaction model estimates more coefficients.

2.  Its \\R^2\\ is at least as large.

3.  Its adjusted \\R^2\\ is larger.

4.  Its fitted lines for the three species must be parallel.

5.  It allows the relationship between flipper length and body mass to have a different slope for each species.

# Building a spam filter

In this part, we revisit the `email` data from the Exam 2 review. The outcome variable is `spam`, which takes the value `1` if the email is spam, `0` otherwise.

## Question 40

A model is fit predicting `spam` from `num_char` (the number of characters in the email, in thousands) and `winner` (whether “winner” appeared in the email: `"no"` or `"yes"`).

``` downlit
email_fit <- logistic_reg() |>
  fit(spam ~ num_char + winner, data = openintro::email)

tidy(email_fit) |>
  select(term, estimate) |>
  mutate(exp_estimate = exp(estimate))
```

    # A tibble: 3 × 3
      term        estimate exp_estimate
      <chr>          <dbl>        <dbl>
    1 (Intercept)  -1.83          0.161
    2 num_char     -0.0653        0.937
    3 winneryes     1.97          7.14 

The model is then used to predict the probability of being spam for three new emails.

``` downlit
new_emails <- tibble(
  email = c("A", "B", "C"),
  num_char = c(5, 6, 5),
  winner = c("no", "no", "yes")
)

augment(email_fit, new_data = new_emails) |>
  select(email, num_char, winner, .pred_1)
```

    # A tibble: 3 × 4
      email num_char winner .pred_1
      <chr>    <dbl> <chr>    <dbl>
    1 A            5 no      0.104 
    2 B            6 no      0.0979
    3 C            5 yes     0.453 

You do not need a calculator for this question. Where you’re asked to show how you would calculate a value, write the expression with the numbers plugged in, but do not calculate the final numeric value.

1.  Show how you would calculate the predicted probability for Email A using the model output.

2.  Using the predicted probabilities, show how you would calculate the odds of being spam for Email A and for Email C.

3.  Using only the model output, and not the predicted probabilities, determine the odds ratio comparing Email B to Email A and the odds ratio comparing Email C to Email A. Explain how you know.

4.  Interpret the slope of `winner` in the context of the data, in terms of odds.

5.  If the classification threshold is 0.5, which of these emails would be classified as spam? Which type of error, a false positive or a false negative, would become more common if you lowered the threshold to 0.25? Explain your reasoning.

# Bootstrapping

## Question 41

True or false. And, if false, explain your reasoning.

> The bootstrap distribution of a sample proportion, \\\hat{p}\\, will be centered at approximately \\\hat{p}\\.

## Question 42

True or false. And, if false, explain your reasoning.

> Increasing the number of bootstrap samples will decrease the width of the confidence interval.

# Movies

In this part, we revisit the `movies` data from the Exam 2 review: a random sample of 500 movies released between 1980 and 2020 from the Internet Movie Database (IMDB). The variables we’ll use are:

- `score`: IMDB user rating, out of 10

- `runtime`: Duration of the movie, in minutes

- `year`: Year of release

- `budget_mil`: Budget of the movie, in millions of US dollars

## Question 43

Suppose, for this question only, that these 500 movies are the entire population of interest. Each of the 200 students in a class takes their own random sample of movies from this population, fits a model predicting `score` from `runtime`, and records the slope. They do this twice: once with samples of 25 movies and once with samples of 100 movies. The histograms below show the slopes the class recorded, and the dashed lines mark the population slope.

[![](final-exam-review_files/figure-html/movies-sampling-variability-1.png)](final-exam-review_files/figure-html/movies-sampling-variability-1.png)

1.  All students sampled from the same population. Why didn’t they all get the same slope?

2.  Which plot shows the slopes from the samples of 25 movies, and which shows the slopes from the samples of 100 movies? Explain your reasoning.

3.  In practice, we have only one sample and can’t go back to the population for more. Explain how bootstrapping lets us estimate how much the slope varies from sample to sample anyway.

## Question 44

We now go back to treating the 500 movies as a random sample. We fit a model predicting `score` from `runtime` and `year`, and use bootstrapping to construct confidence intervals for the slopes.

``` downlit
movies_fit <- movies |>
  specify(score ~ runtime + year) |>
  fit()

movies_fit
```

    # A tibble: 3 × 2
      term      estimate
      <chr>        <dbl>
    1 intercept -6.66   
    2 runtime    0.0193 
    3 year       0.00552

``` downlit
set.seed(1234)

movies_boot <- movies |>
  specify(score ~ runtime + year) |>
  generate(reps = 1000, type = "bootstrap") |>
  fit()

get_confidence_interval(
  movies_boot,
  point_estimate = movies_fit,
  level = 0.95,
  type = "percentile"
)
```

    # A tibble: 3 × 3
      term        lower_ci upper_ci
      <chr>          <dbl>    <dbl>
    1 intercept -17.7        5.11  
    2 runtime     0.0160     0.0236
    3 year       -0.000528   0.0111

1.  Describe, step by step, how one of the 1,000 bootstrap slopes for `runtime` is obtained. Include how many movies are sampled and how they are sampled.

2.  Interpret the 95% confidence interval for the slope of `runtime` in the context of the data.

3.  Based on the confidence intervals only, do these data provide convincing evidence, at the 5% discernibility level, that `runtime` is a discernible predictor of `score`, after accounting for `year`? What about `year`, after accounting for `runtime`? Explain your reasoning.

4.  Your friend wants a more precise interval and suggests using a 90% confidence level instead. Would the new intervals be wider or narrower? What is the trade-off?

## Question 45

Do movies with bigger budgets get higher scores? A team tests whether there is a relationship between `budget_mil` and `score`, using the movies with a known budget and a discernibility level of 0.05.

The p-value of the test is 0.284. Three team members each make a statement about the test, and each statement has a flaw. For each one, explain what is wrong and rewrite it so that it’s correct.

1.  “We failed to reject the null hypothesis, so we’ve shown that there is no relationship between the budgets and scores of movies.”

2.  “The probability that the null hypothesis is true is 0.284.”

3.  “If the p-value had been smaller than 0.05, we could have concluded that spending more money on a movie causes its score to go up.”

# Blizzard salaries

In this part, we revisit the `blizzard_salary` data from the earlier exam reviews, which come from a spreadsheet employees of Blizzard Entertainment circulated in 2020 to anonymously share their salaries and recent raises. The variables we’ll use are:

- `percent_incr`: Raise given in July 2020, as percent increase

- `salary_type`: Type of salary, with levels `Hourly` and `Salaried`

## Question 46

Is there a relationship between the type of salary an employee has and the raise they get? You fit a model predicting `percent_incr` from `salary_type`.

``` downlit
blizzard_fit <- blizzard_salary |>
  specify(percent_incr ~ salary_type) |>
  fit()

blizzard_fit
```

    # A tibble: 2 × 2
      term                estimate
      <chr>                  <dbl>
    1 intercept               2.11
    2 salary_typeSalaried     1.28

1.  Interpret the intercept and the slope in the context of the data.

2.  State the null and alternative hypotheses for answering this question, in words and in symbols.

3.  The code below simulates the null distribution. What goes in each of the blanks?

    ``` r
    blizzard_null <- blizzard_salary |>
      specify(percent_incr ~ salary_type) |>
      _[BLANK 1]_(null = "_[BLANK 2]_") |>
      generate(reps = 1000, type = "_[BLANK 3]_") |>
      fit()
    ```

4.  What is shuffled when each simulated dataset is generated, and what stays in place? Why does this create a world where the null hypothesis is true?

The null distribution of the slope is shown below, along with the p-value.

[![](final-exam-review_files/figure-html/blizzard-null-dist-1.png)](final-exam-review_files/figure-html/blizzard-null-dist-1.png)

``` downlit
get_p_value(
  blizzard_null,
  obs_stat = blizzard_fit,
  direction = "two-sided"
) |>
  filter(term == "salary_typeSalaried")
```

    # A tibble: 1 × 2
      term                p_value
      <chr>                 <dbl>
    1 salary_typeSalaried   0.006

5.  Around what value is the null distribution centered, and why? Mark the observed slope on the plot. Is it near the center of the distribution or in one of its tails?

6.  Interpret the p-value in the context of the data.

7.  What is the conclusion of the test at the 5% discernibility level? State it in the context of the data.

8.  Based on your conclusion in part (g), would you expect a 95% confidence interval for the slope to include 0? Explain your reasoning.

9.  Employees chose whether to add their information to the spreadsheet. How does this affect who you can generalize your conclusion to?

## Footnotes

[^1]: Note that this data is included for demonstration only, and should not be assumed to provide accurate estimates relating to the GSS. However, due to the high quality of the GSS, the unweighted data will approximate the weighted data in some analyses.
