# Looking further

Lecture 25

Author

Affiliation

Dr. Mine Çetinkaya-Rundel

Duke University\
STA 199 - Fall 2026

Published

December 2, 2025

# Warm-up

## Give feedback!

**Give feedback!**

- Take 2 minutes to fill out the TA evaluation form – link in your email! Due Monday, December 8th.

- Nominate a TA for the StatSci TA of the Year award by sending an email to <dus@stat.duke.edu> with a brief narrative for your nomination.

- Please also fill out the course evaluation (on DukeHub) as well, I’d love to your feedback!

[TABLE]

## Announcements

- HW 7: Due tonight

- My office hours today – Kenna will be subbing for me 3:30-5 pm in Old Chem 203B

- Lecture recordings are [posted](https://duke.hosted.panopto.com/Panopto/Pages/Sessions/List.aspx?folderID=0a98c9f0-7711-4f02-85be-b4a400f5c41f)

- Final exam office hourse [posted](https://docs.google.com/spreadsheets/d/1ecv7aJCSpDThmbBXkY3AkkpNKSyu4ISAlDXSjZx-WQA/edit?gid=373242759#gid=373242759)

## Awards

- Most likely to win in Vegas

- Best team name

# From last time

## Participate 📱💻

R reports a p-value of 0. What’s the best interpretation?

- It is impossible to observe a slope of 159 if \\\beta_1 = 0\\
- None of the 1000 shuffled slopes were as or more extreme than 159, so the p-value is very small (less than 1/1000)
- We have proven that \\\beta_1 \ne 0\\
- Something went wrong with the simulation

[![QR code for Wooclap](images/25/wooclap-qr.png)](images/25/wooclap-qr.png)

Go to [wooclap.com](https://app.wooclap.com/KLELKIE) and use the code KLELKIE.

## Participate 📱💻

Which conclusion is best supported by this hypothesis test?

- Reject \\H_0\\: the data provide convincing evidence of a linear relationship between area and price for houses in Duke Forest
- Reject \\H_0\\: we’ve shown that \\\beta_1 = 159\\
- Reject \\H_0\\: larger area causes houses in Duke Forest to be more expensive
- Fail to reject \\H_0\\: the p-value is 0, which is less than any reasonable cutoff

[![QR code for Wooclap](images/25/wooclap-qr.png)](images/25/wooclap-qr.png)

Go to [wooclap.com](https://app.wooclap.com/KLELKIE) and use the code KLELKIE.

## Participate 📱💻

In Example 1 (screen time and sleep), the p-value was about 0.23, so we fail to reject \\H_0\\. What does that mean?

- There is no relationship between screen time and sleep
- These data don’t provide convincing evidence of a relationship between screen time and sleep
- Screen time has no effect on sleep
- We’ve proven \\H_0\\ is true

[![QR code for Wooclap](images/25/wooclap-qr.png)](images/25/wooclap-qr.png)

Go to [wooclap.com](https://app.wooclap.com/KLELKIE) and use the code KLELKIE.

# Decision making with hypothesis tests

## Setup

``` downlit
library(tidyverse)
library(tidymodels)
```

    Warning: package 'dials' was built under R version 4.6.2

    Warning: package 'parsnip' was built under R version 4.6.2

    Warning: package 'yardstick' was built under R version 4.6.2

``` downlit
library(openintro)
library(janitor)
```

## Sex discrimination in hiring

- A study investigating sex discrimination in the 1970s was set in the context of personnel decisions within a bank. The research question we hope to answer is, “Are individuals who identify as female discriminated against in promotion decisions made by their managers who identify as male?”

- This study considered sex roles, and only allowed for options of “male” and “female”. The identities being considered are not gender identities and the study allowed only for a binary classification of sex.

Rosen, B., and T. H. Jerdee. 1974. “Influence of Sex Role Stereotypes on Personnel Decisions.” Journal of Applied Psychology 59 (1): 9. <https://doi.org/doi.org/10.1037/h0035834>.

## Study design

- Participants: 48 bank supervisors who identified as male, attending a management institute at the University of North Carolina in 1972

- Task: Assume the role of the personnel director of a bank and judge whether a candidate should be promoted to a branch manager position based on personnel files they were randomly assigned

- Personnel files: Identical except that half of them indicated the candidate identified as male and the other half indicated the candidate identified as female

- Variables: `sex` (male or female), `decision` (promoted or not promoted)

## Participate 📱💻

Which of the following is the correct null hypothesis for this study?

- Sex and promotion decision are independent
- Sex and promotion decision are dependent
- Males are more likely to be promoted
- Females are more likely to be promoted
- Males and females are equally likely to be promoted

[![QR code for Wooclap](images/25/wooclap-qr.png)](images/25/wooclap-qr.png)

Go to [wooclap.com](https://app.wooclap.com/KLELKIE) and use the code KLELKIE.

## Participate 📱💻

Which of the following is the correct alternative hypothesis for this study?

- Males are more likely to be promoted
- Females are more likely to be promoted
- Males and females are equally likely to be promoted
- Males and females are not equally likely to be promoted

[![QR code for Wooclap](images/25/wooclap-qr.png)](images/25/wooclap-qr.png)

Go to [wooclap.com](https://app.wooclap.com/KLELKIE) and use the code KLELKIE.

## Hypotheses

p = Proportion of candidates promoted

\

. . .

**Null hypothesis:** Sex and promotion decision are independent, i.e., males and females are equally likely to be promoted.

\\ p\_{Male} = p\_{Female} \\

**Alternative hypothesis:** Sex and promotion decision are dependent, i.e., males and females are not equally likely to be promoted.

\\ p\_{Male} \ne p\_{Female} \\

## Data

``` downlit
sex_discrimination |>
  count(decision, sex) |>
  pivot_wider(
    names_from = decision,
    values_from = n
  ) |>
  mutate(
    total = promoted + `not promoted`,
    p_prmtd = promoted / total
  )
```

    # A tibble: 2 × 5
      sex    promoted `not promoted` total p_prmtd
      <fct>     <int>          <int> <int>   <dbl>
    1 male         21              3    24   0.875
    2 female       14             10    24   0.583

\
\
\
\
\

Observed difference in promotion rates

(male - female)

= 0.875 - 0.583

= 0.292

## Simulating under the null

[![Diagram of one randomization shuffle. Left: the observed data, 24 male files and 24 female files, each promoted (red) or not promoted (white); observed difference in promotion rates is 0.292. Right: the 48 files are shuffled, split into two groups of 24 labeled male and female, and sorted within group; the shuffled difference is shown in the header.](25-looking-further_files/figure-revealjs/shuffle-diagram-1.png)](25-looking-further_files/figure-revealjs/shuffle-diagram-1.png)

## Observed

``` downlit
obs_diff <- sex_discrimination |>
  specify(decision ~ sex, success = "promoted") |>
  calculate(
    stat = "diff in props",
    success = "promoted",
    order = c("male", "female")
  )

obs_diff
```

    Response: decision (factor)
    Explanatory: sex (factor)
    # A tibble: 1 × 1
       stat
      <dbl>
    1 0.292

## Null distribution

``` downlit
set.seed(199)
null_dist <- sex_discrimination |>
  specify(decision ~ sex, success = "promoted") |>
  hypothesize(null = "independence") |>
  generate(reps = 10000, type = "permute") |>
  calculate(
    stat = "diff in props",
    success = "promoted",
    order = c("male", "female")
  )

null_dist
```

    Response: decision (factor)
    Explanatory: sex (factor)
    Null Hypothesis: indepe...
    # A tibble: 10,000 × 2
       replicate    stat
           <int>   <dbl>
     1         1 -0.208 
     2         2  0.125 
     3         3 -0.0417
     4         4 -0.0417
     5         5  0.125 
     6         6 -0.125 
     7         7 -0.0417
     8         8 -0.0417
     9         9 -0.0417
    10        10 -0.0417
    # ℹ 9,990 more rows

## Visualizing the null distribution

``` downlit
visualize(null_dist)
```

[![](25-looking-further_files/figure-revealjs/unnamed-chunk-4-1.png)](25-looking-further_files/figure-revealjs/unnamed-chunk-4-1.png)

## Visualizing the p-value

``` downlit
visualize(null_dist) +
  shade_p_value(obs_stat = obs_diff, direction = "two-sided")
```

[![](25-looking-further_files/figure-revealjs/unnamed-chunk-5-1.png)](25-looking-further_files/figure-revealjs/unnamed-chunk-5-1.png)

## Calculating the p-value

``` downlit
get_p_value(
  null_dist,
  obs_stat = obs_diff,
  direction = "two-sided"
)
```

    # A tibble: 1 × 1
      p_value
        <dbl>
    1   0.044

## Conclusion

With a p-value smaller than 0.05, we reject the null hypothesis and conclude that the data provide convincing evidence of a discernible difference between the male and female promotion rate, i.e., sex discrimination in promotion decisions.

# Decision making, the Bayesian way

## What’s the chance of winning?

What is the probability of getting an outcome \\\ge\\ 4 when rolling a 6-sided die? What is the probability when rolling a 12-sided die?

- 6-sided: \\\frac{3}{4}\\, 12-sided: \\\frac{1}{2}\\
- 6-sided: \\\frac{1}{3}\\, 12-sided: \\\frac{2}{3}\\
- 6-sided: \\\frac{1}{2}\\, 12-sided: \\\frac{3}{4}\\
- 6-sided: \\\frac{2}{3}\\, 12-sided: \\\frac{1}{3}\\

[![QR code for Wooclap](images/25/wooclap-qr.png)](images/25/wooclap-qr.png)

Go to [wooclap.com](https://app.wooclap.com/KLELKIE) and use the code KLELKIE.

## Which die is the good die?

You’re playing a game where you win if the die roll is \\\ge\\ 4. If you could get your pick, which die would you prefer to play this game with?

- 6-sided
- 12-sided

## Interpretation of probability

- Frequentist interpretation:
  - The probability of an outcome is the proportion of times the outcome would occur if we observed the **random process** an infinite number of times.
  - Single main stream school until recently.
  - What we’ve been using so far in this course.
- Bayesian interpretation:
  - A Bayesian interprets probability as a subjective degree of belief: For the same event, two separate people could have differing probabilities.
  - Largely popularized by revolutionary advance in computational technology and methods during the last twenty years.

## Set up

- I have two dice: one 6-sided, the other 12-sided.

- We’re going to play a game where I’m going to call them die A and die B, and you won’t know which one is which.

- You pick die A or B, I roll it, and I tell you if you win or not, where winning is getting a number \\\ge\\ 4. If you win, you get a piece of candy. If you lose, I get to keep the candy.

- We’ll play this multiple times with different contestants.

- I will not swap die A and B at any point.

- We’ll record which die each contestant picks and whether they won or lost.

- The ultimate goal is to come to a class consensus about whether A or B is the good die.

- You get to pick how long you want to keep playing, but remember, each time you guess wrong, you lose a piece of candy (so there is a cost associated with too many tries). If you make the wrong decision, you lose all the candy.

## Hypotheses and decisions

[![](images/25/hypotheses-decisions.png)](images/25/hypotheses-decisions.png)

**Sampling isn’t free!**

At each trial you risk losing pieces of candy if you lose (the die comes up \\\<\\ 4). Too many trials means you won’t have much candy left. And if we spend too much class time and we may not get through all the material.

## Initial guess

You have no idea if I have chosen A to be the good die (12-sided) or bad die (6-sided). Then, before we collect any data, what is your best guess for A is the good die and B is the bad die?

- P(A good, B bad) = 0.33; P(A bad, B good) = 0.67
- P(A good, B bad) = 0.50; P(A bad, B good) = 0.50
- P(A good, B bad) = 0; P(A bad, B good) = 1
- P(A good, B bad) = 0.25; P(A bad, B good) = 0.75

[![QR code for Wooclap](images/25/wooclap-qr.png)](images/25/wooclap-qr.png)

Go to [wooclap.com](https://app.wooclap.com/KLELKIE) and use the code KLELKIE.

## Prior probabilities

- These are your **prior probabilities** for the two competing claims (hypotheses):

  - \\H_1\\: A good, B bad
  - \\H_2\\: A bad, B good

- That is, these probabilities represent what you believe before seeing any data.

- You could have conceivably made up these probabilities, but instead you have chosen to make an educated guess.

## Results

[![](images/25/data.png)](images/25/data.png)

## Decision making

What is your decision?

\

How did you make this decision?

## Probability tree - roll 1

What is the probability, based on the outcome of the {first} roll, that A is the good die (and B is the bad die)?

## Probability tree - roll 1

**Scenario 1: A, won**

[![Probability tree for the first roll. Prior: A good (12-sided) 0.50, A bad (6-sided) 0.50. If A is good, P(win) = 0.75 and P(lose) = 0.25; if A is bad, P(win) = 0.50 and P(lose) = 0.50. The two win branches are highlighted, with joint probabilities 0.375 and 0.250.](25-looking-further_files/figure-revealjs/tree-roll-1-win-1.png)](25-looking-further_files/figure-revealjs/tree-roll-1-win-1.png)

\

Contestant picked A and **won**.

\\ \begin{aligned} &P(\text{A good} \mid \text{win}) \\ &= \frac{P(\text{A good and win})}{P(\text{win})} \\ &= \frac{0.375}{0.375 + 0.250} \\ &= 0.6 \end{aligned} \\

Winning with A makes us *more* confident that A is the good die: 0.5 \\\rightarrow\\ 0.6.

## Probability tree - roll 1

**Scenario 2: A, lost**

[![Probability tree for the first roll. Prior: A good (12-sided) 0.50, A bad (6-sided) 0.50. If A is good, P(win) = 0.75 and P(lose) = 0.25; if A is bad, P(win) = 0.50 and P(lose) = 0.50. The two lose branches are highlighted, with joint probabilities 0.125 and 0.250.](25-looking-further_files/figure-revealjs/tree-roll-1-lose-1.png)](25-looking-further_files/figure-revealjs/tree-roll-1-lose-1.png)

\

Contestant picked A and **lost**.

\\ \begin{aligned} &P(\text{A good} \mid \text{lose}) \\ &= \frac{P(\text{A good and lose})}{P(\text{lose})} \\ &= \frac{0.125}{0.125 + 0.250} \\ &\approx 0.333 \end{aligned} \\

Losing with A makes us *less* confident that A is the good die: 0.5 \\\rightarrow\\ 0.333.

## Probability tree - roll 1

**Scenario 3: B, won**

[![Probability tree for the first roll with die B. Prior: A good and B bad 0.50, A bad and B good 0.50. If A is good, B is 6-sided, so P(win) = 0.50 and P(lose) = 0.50; if A is bad, B is 12-sided, so P(win) = 0.75 and P(lose) = 0.25. The two win branches are highlighted, with joint probabilities 0.250 and 0.375.](25-looking-further_files/figure-revealjs/tree-roll-1-b-win-1.png)](25-looking-further_files/figure-revealjs/tree-roll-1-b-win-1.png)

\

Contestant picked B and **won**.

\\ \begin{aligned} &P(\text{A good} \mid \text{win}) \\ &= \frac{P(\text{A good and win})}{P(\text{win})} \\ &= \frac{0.250}{0.250 + 0.375} \\ &= 0.4 \end{aligned} \\

Winning with B makes us *less* confident that A is the good die: 0.5 \\\rightarrow\\ 0.4.

## Probability tree - roll 1

**Scenario 4: B, lost**

[![Probability tree for the first roll with die B. Prior: A good and B bad 0.50, A bad and B good 0.50. If A is good, B is 6-sided, so P(win) = 0.50 and P(lose) = 0.50; if A is bad, B is 12-sided, so P(win) = 0.75 and P(lose) = 0.25. The two lose branches are highlighted, with joint probabilities 0.250 and 0.125.](25-looking-further_files/figure-revealjs/tree-roll-1-b-lose-1.png)](25-looking-further_files/figure-revealjs/tree-roll-1-b-lose-1.png)

\

Contestant picked B and **lost**.

\\ \begin{aligned} &P(\text{A good} \mid \text{lose}) \\ &= \frac{P(\text{A good and lose})}{P(\text{lose})} \\ &= \frac{0.250}{0.250 + 0.125} \\ &\approx 0.667 \end{aligned} \\

Losing with B makes us *more* confident that A is the good die: 0.5 \\\rightarrow\\ 0.667.

## Posterior probability

- The probability

\\ {P(A~is~good~\|~outcome~of~1^{st}~roll)} \\

is also called the **posterior probability**.

- Posterior probability is generally defined as P(hypothesis \\\|\\ data). It tells us the probability of a hypothesis we set forth, given the data we just observed. It depends on both the prior probability we set and the observed data.

- This is different than a p-value (a Frequentist concept) which is roughly P(data \\\|\\ hypothesis).

- In the next iteration (roll) we get to take advantage of what we learned from the data.

- In other words, we update our prior with our posterior.

## Recap: Bayesian inference

- Take advantage of prior information, like a previously published study or a physical model.

- Naturally integrate data as you collect it, and update your priors.

- Avoid the counter-intuitive Frequentist definition of a p-value as the P(observed or more extreme outcome \\\|\\ \\H_0\\ is true). Instead base decisions on the posterior probability, P(hypothesis is true \\\|\\ observed data).

- **Watch out!** A good prior helps, a bad prior hurts, but the prior matters less the more data you have.

- More advanced Bayesian techniques offer flexibility not present in Frequentist models.

# And finally…

## Thank you!

[![](images/25/thank-you.png)](images/25/thank-you.png)
