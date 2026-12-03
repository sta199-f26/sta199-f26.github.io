# Final exam review

Suggested answers

1.  \(d\) To set all points to the same color, `color = "blue"` goes outside of `aes()`. Inside `aes()`, `"blue"` is treated as a value to map to color, not as the color blue, so options (a) and (c) result in a legend and points that aren’t blue. Option (b) results in an error, since there is no variable called `blue`.

2.  \(b\) 2. The rows with `id` 2 and 5 meet both conditions. The row with `id` 4 is dropped since its `score` is `NA`, so `score < 45` is `NA`, and `filter()` only keeps rows where the conditions are `TRUE`.

3.  \(c\) `quizzes |> pivot_longer(cols = !student, names_to = "quiz", values_to = "score")`. The names of the quiz columns go into a new column called `quiz` and their values go into a new column called `score`.

4.  \(e\) `right_join`. All rows of `exams` (the data frame on the right) are kept, and `name` is `NA` for `id` 4, which doesn’t appear in `students`.

5.  \(b\) `"double"`. All elements of a vector have the same type, so `FALSE` and `3L` are coerced to doubles.

6.  \(b\) `read_csv("survey.csv", skip = 2, na = c("", "NA", "N/A"))`. The first two lines are skipped so that the third line supplies the column names, and `"N/A"` is added to the strings that represent missing values.

7.  \(c\) The website would be scraped again each time the document is rendered. This is slow, puts unnecessary load on the website, and can change your results if the website changes.

8.  \(d\) “No clear leader: the difference between the candidates is within the poll’s uncertainty”. The other headlines ignore the uncertainty of the estimates.

9.  \(a\) The claim is wrong. Other predictors can act as proxies for gender, and past hiring decisions may themselves be biased. Bias in, bias out.

10. \(c\) The residual is -1.5, the model overpredicted the wait time. Residual = observed - predicted = 5.5 - 7 = -1.5.

11. \(a\) The relationship between x and y is linear. In (b) and (c), y only takes on two or three distinct values, and in (d) the relationship is curved.

12. \(d\) It is both a leverage point and an influential point. It’s horizontally far from the center of the cloud of points (leverage), and the slope of the line changes substantially when it’s removed (influential).

13. \(c\) R-squared of Model I \\\>\\ R-squared of Model II. The points are closer to the line in Model I, so the model explains more of the variability in y. This stronger relationship, with the same sample size, also means that the p-value for the slope is smaller, not larger, for Model I. AUC and log-odds are for logistic regression, not for linear regression with a numerical outcome.

14. \(c\) Remove `color`, since removing it results in the highest adjusted \\R^2\\, which is also higher than the adjusted \\R^2\\ of the full model.

15. \(c\) Categorical with two levels. Logistic regression models the probability of one of the two levels.

16. \(a\) False positive. The email is not spam (actual negative), but the model classified it as spam (predicted positive).

17. \(a\) The model is overfit: it captured random noise in the training set that doesn’t generalize to new data.

18. \(c\) High sensitivity, to keep the false negative rate low. Sensitivity = 1 - false negative rate, and a false negative here is a patient with the disease who is missed.

19. \(b\) The variability of a statistic across different samples from the same population.

20. \(d\) All of the above.

21. \(b\) 2.5%. The 0.975 quantile has 97.5% of the distribution to its left, which leaves 2.5% to its right.

22. \(c\) We are 95% confident that the mean number of texts per month of all American teens is between 1450 and 1550. A confidence interval is about a population parameter, here the mean for all American teens, not about individual teens or the means of other samples.

23. \(b\) Margin of error: 1, confidence interval: (4, 6). The standard deviation of the bootstrap distribution is the standard error, 0.5. The margin of error for a 95% confidence interval is approximately 2 standard errors, \\2 \times 0.5 = 1\\, and the interval is the observed slope plus or minus the margin of error, \\5 \pm 1\\.

24. \(b\) Fail to reject the null. The p-value, 0.06, is greater than the discernibility level, 0.01. We never “accept” the null, since not having enough evidence against it doesn’t show that it’s true.

25. \(a\) Reject the null. The p-value, 0.0342, is less than the discernibility level, 0.05.

26. \(b\) 0. There is no clear upward or downward pattern in the scatterplot.

27. \(c\) `summarize`. The correlation is a single number that summarizes the two columns.

28. \(c\) BLANK 1: `generate`, BLANK 2: `bootstrap`. `generate()` creates the resamples, and `type = "bootstrap"` takes them with replacement. Permuting is for simulating a null distribution in a hypothesis test.

29. \(b\) (-0.10, 0.10). The middle 95% of the bootstrap distribution runs from approximately -0.09 to 0.10.

30. (b), (c), and (e). Before pivoting, there is one row for each of the 35 observed cut and color combinations, with columns `cut`, `color`, and `n`. After pivoting, there is one row per cut and one column per color, plus the `cut` column. The values are counts, not mean prices. A stacked bar plot can display the counts for these two categorical variables.

31. \(a\) and (c). `inner_join()` keeps only diamonds whose cuts appear in `cuts_of_interest_df`. `right_join()` also gives the desired subset because all three requested cuts appear in `diamonds_review`. Since `cuts_of_interest_df` contains only the join column and has no duplicate cuts, these joins add no columns or duplicate rows. `left_join()` and `full_join()` keep diamonds with Premium and Ideal cuts as well.

32. BLANK 1: `filter`, BLANK 2: `%in%`, BLANK 3: `write_csv`.

33. \(a\) `carat + price`, since its AUC is higher (approximately 0.563, compared with 0.521 for `carat` only). A higher AUC indicates better discrimination between the two outcomes across thresholds. Both values are close to 0.5, so neither model distinguishes the groups particularly well.

34. 1.  True positives: 23 (actual Yes, predicted Yes). False positives: 22 (actual No, predicted Yes). True negatives: 119 (actual No, predicted No). False negatives: 86 (actual Yes, predicted No).
    2.  False positive rate = FP / (FP + TN) = \\22 / (22 + 119)\\. The denominator includes all diamonds that do not have an Ideal cut.
    3.  The testing set contains diamonds that weren’t used to fit the model, so it lets us evaluate how well the model predicts outcomes for new observations. Performance on the training set can be overly optimistic because the model was fit to those same observations.

35. \(a\) `"Medium"`. The first matching condition determines the value, and 220 is greater than 190. To label flippers longer than 210 millimeters as `"Long"`, that condition should come first.

36. (a), (b), and (d). There is one row for each of the six species and sex combinations, with columns `species`, `sex`, and `median_mass`. By default, `summarize()` drops the last grouping variable, so the result is grouped by `species` only.

37. BLANK 1: `mutate`, BLANK 2: `case_when`, BLANK 3: `&`, BLANK 4: `>=`, BLANK 5: `relocate`.

38. (a), (c), and (d). Adelie is the baseline species. Without an interaction, the model estimates the same slope for flipper length for all three species, with different intercepts. The intercept corresponds to an Adelie penguin with a flipper length of 0 millimeters, which is outside the observed range and isn’t meaningful for a typical penguin.

39. (a), (b), and (e). The interaction adds two coefficients, allowing each species to have its own slope for flipper length. Adding predictors to a linear model fit to the same data cannot decrease \\R^2\\. Adjusted \\R^2\\ can increase or decrease because it penalizes additional coefficients.

40. 1.  The predicted log-odds for Email A are \\-1.83 - 0.0653 \times 5 + 1.97 \times 0\\, so the predicted probability is

        \\ \hat{p} = \frac{e^{-1.83 - 0.0653 \times 5}}{1 + e^{-1.83 - 0.0653 \times 5}} \\

    2.  The odds are \\p / (1 - p)\\:

        - Email A: \\0.104 / (1 - 0.104)\\
        - Email C: \\0.453 / (1 - 0.453)\\

    3.  The odds ratios are the exponentiated slopes, which are in the `exp_estimate` column, since each pair of emails differs by one unit of a single predictor.

        - B vs. A: 0.937. Email B has 1 thousand more characters than Email A, and `winner` is the same for both, so the odds ratio is the exponentiated slope of `num_char`, \\e^{-0.0653}\\.
        - C vs. A: 7.14. “winner” appears in Email C but not in Email A, and they have the same number of characters, so the odds ratio is the exponentiated slope of `winneryes`, \\e^{1.97}\\.

    4.  Holding the number of characters constant, the odds of being spam for emails where “winner” appears are predicted to be 7.14 times the odds for emails where it doesn’t appear.

    5.  None of them, since all three predicted probabilities are below 0.5. Lowering the threshold to 0.25 would make false positives more common: more emails would be classified as spam (including Email C), and some of these would be emails that are not actually spam. False negatives would become less common.

41. True. Bootstrap samples are taken from the original sample, so their proportions vary around the proportion in the original sample, \\\hat{p}\\.

42. False. Increasing the sample size decreases the standard error of the sample statistic, and hence the width of the confidence interval – not the number of bootstrap samples. Taking more bootstrap samples makes the endpoints of the interval more stable, i.e., they change less if you repeat the bootstrapping with a different seed.

43. 1.  Each student has a different random sample of movies, so each fits the model to different data and gets a different slope estimate. This is sampling variability.
    2.  Plot B shows the samples of 25 movies and Plot A shows the samples of 100 movies. Slopes from smaller samples vary more from sample to sample, so their distribution is wider. Both distributions are centered around the population slope.
    3.  We treat our sample as a stand-in for the population and take many samples from it, with replacement, each the same size as the original sample. We fit the model to each of these bootstrap samples and record the slope. The variability of the bootstrap slopes estimates how much the slope would vary from sample to sample if we could keep sampling from the population.

44. 1.  First, take a random sample of 500 movies, with replacement, from the original sample of 500 movies. Some movies will be selected more than once and some not at all. Then, fit the model predicting `score` from `runtime` and `year` to this bootstrap sample. Finally, record the slope of `runtime`.
    2.  We are 95% confident that, holding year of release constant, for each additional minute of runtime, the scores of movies are higher, on average, by 0.0160 to 0.0236 points.
    3.  For `runtime`, yes: the interval (0.0160, 0.0236) doesn’t include 0, so 0 is not a plausible value for the population slope. For `year`, no: the interval (-0.000528, 0.0111) includes 0, so it’s plausible that there is no relationship between year and score after accounting for runtime.
    4.  Narrower. A 90% confidence interval takes the middle 90% of the bootstrap distribution instead of the middle 95%. The trade-off is that the interval is more precise, but we are less confident that it captures the population slope.

45. Other correct rewrites are possible.
    1.  Failing to reject the null hypothesis doesn’t show that it’s true, only that we don’t have enough evidence against it. Rewrite: “We failed to reject the null hypothesis, so the data do not provide convincing evidence of a relationship between the budgets and scores of movies.”
    2.  The p-value is calculated assuming that the null hypothesis is true, so it can’t be the probability that the null hypothesis is true. Rewrite: “If there were no relationship between the budgets and scores of movies, the probability of observing a slope at least as extreme as the one in our sample would be 0.284.”
    3.  These are observational data: budgets were not randomly assigned to movies, so we can’t make causal conclusions, no matter how small the p-value is. Rewrite: “If the p-value had been smaller than 0.05, we could have concluded that the data provide convincing evidence of a relationship between the budgets and scores of movies.”

46. 1.  Intercept: Hourly employees are predicted to get a raise of 2.11%, on average. Slope: Salaried employees are predicted to get raises that are 1.28 percentage points higher, on average, than hourly employees.
    2.  \\H_0: \beta_1 = 0\\, there is no relationship between salary type and percent increase. \\H_A: \beta_1 \ne 0\\, there is a relationship between salary type and percent increase. Here \\\beta_1\\ is the population slope of the model predicting percent increase from salary type.
    3.  BLANK 1: `hypothesize`, BLANK 2: `independence`, BLANK 3: `permute`.
    4.  The raises (`percent_incr`) are shuffled across employees, while the salary types (`salary_type`) stay in place. Shuffling breaks any link between an employee’s salary type and their raise, so any relationship in the shuffled data is due to chance alone, which is what the null hypothesis says.
    5.  It’s centered around 0, because it’s simulated assuming that the null hypothesis, \\\beta_1 = 0\\, is true. The observed slope should be marked at 1.28, which is far in the right tail.
    6.  Assuming that there is no relationship between salary type and percent increase, the probability of observing a slope at least as extreme as 1.28, in either direction, is 0.006. (For a two-sided test, `get_p_value()` calculates this by doubling the proportion of simulated slopes in the smaller tail, here the proportion that are 1.28 or higher.)
    7.  Since the p-value, 0.006, is less than 0.05, we reject the null hypothesis. The data provide convincing evidence of a relationship between salary type and percent increase.
    8.  No. We rejected the null hypothesis that the slope is 0 at the 5% discernibility level, so we would expect 0 to not be among the plausible values in the corresponding 95% confidence interval. (The two methods are based on different simulations, so they can occasionally disagree when the p-value is close to 0.05.)
    9.  The employees in the spreadsheet volunteered their information and are not a random sample. Those who chose to share may differ from those who didn’t, e.g., they may be less satisfied with their raises. So, we should be cautious about generalizing the conclusion to all Blizzard employees, and we should not generalize it to employees of other companies.
