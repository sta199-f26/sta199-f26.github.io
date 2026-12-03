# Lab 8

Leavin’ on a jet plane, decisively

Lab

Due: End of lab on Thurs, Dec 3

# Introduction

In Lab 7, you had access to population data—all flights out of RDU in 2024—and each of you took a different sample from it. This time, you’re in a much more realistic situation: you only have **one sample** of 100 flights out of RDU in 2024, and no access to the population.

You’ll use this sample to answer the following question:

> Is there a relationship between the distance a flight travels and its departure delay?

And you’ll do so with a hypothesis test.

## Getting started

By now you should be familiar with how to get started with a lab assignment by cloning the GitHub repo for the assignment. If you’re not sure how, refer back to an earlier lab.

Open the *lab-8.qmd* template Quarto file and update the `authors` field to add your name first (first and last) and then your teammates’ names (first and last). Render the document. Examine the rendered document and make sure your and your teammates’ names are updated in the document. Commit and push your changes with a meaningful commit message and push to GitHub.

Click to expand if you need a refresher on assignment guidelines.

### Code

Code should follow the [tidyverse style](https://style.tidyverse.org/). Particularly,

- there should be spaces before and line breaks after each `+` when building a `ggplot`,
- there should also be spaces before and line breaks after each `|>` in a data transformation pipeline,
- code should be properly indented,
- there should be spaces around `=` signs and spaces after commas.

Additionally, all code should be visible in the PDF output, i.e., should not run off the page on the PDF. Long lines that run off the page should be split across multiple lines with line breaks.[^1]

### Plots

- Plots should have an informative title and, if needed, also a subtitle.
- Axes and legends should be labeled with both the variable name and its units (if applicable).
- Careful consideration should be given to aesthetic choices.

### Workflow

Continuing to develop a sound workflow for reproducible data analysis is important as you complete the lab and other assignments in this course.

- You should have at least 3 commits with meaningful commit messages by the end of the assignment.
- Final versions of both your `.qmd` file and the rendered PDF should be pushed to GitHub.

## Packages

In this lab, we will work with the **tidyverse** and **tidymodels** packages.

``` downlit
library(tidyverse)
library(tidymodels)
```

## Data

The dataset, called `rdu-flights-sample.csv`, can be found in the `data` folder. It is a random sample of 100 flights that departed from RDU in 2024. It has the same variables as the data you worked with in Lab 7; the two we’ll focus on are:

- `distance`: Distance between the origin and destination airports, in miles
- `dep_delay`: Departure delay, in minutes (negative values indicate early departures)

# Questions

## Question 1

**Data + Visualize:**

1.  Load the data and store it as `rdu_flights_sample`.
2.  How many rows does the dataset have, and what does each row represent?
3.  What is the population these data were sampled from?
4.  Visualize the relationship between `distance` and `dep_delay` using a scatter plot. Also add a regression line to the scatter plot. Do not show the standard error ribbon around the regression line.
5.  Describe the relationship between the two variables. Based on the plot alone, do you think there is a relationship between distance and departure delay in the population? Why or why not?

## Question 2

**Model:**

1.  Fit a model predicting `dep_delay` from `distance` using the sample data, and store the result as `observed_fit`. Use **infer** functions (`specify()` and `fit()`) to do so. Display the result.
2.  Interpret the slope in the context of the data.

## Question 3

**Hypothesis testing:**

1.  Set hypotheses: State the null and alternative hypotheses for testing whether there is a relationship between distance and departure delay for flights out of RDU in 2024. Write the hypotheses in words or in symbols.

2.  Simulate null distribution: Simulate the null distribution of the slope using 1000 permutations, and store the result as `null_dist`. Set a seed before you simulate so that your results are reproducible. Build the pipeline step by step: `specify()`, then `hypothesize()`, then `generate()`, then `fit()`.

    1.  When generating each permuted dataset, which variable is shuffled and which stays in place?
    2.  Why does shuffling create a world where the null hypothesis is true?
    3.  How many rows does `null_dist` have? Why?

3.  Visualize null distribution: Visualize the null distribution and shade the area corresponding to the p-value.

    1.  Around what value is the null distribution centered? Why does this make sense?
    2.  Where does your observed slope from Question 3 fall in this distribution?

4.  Calculate p-value: Calculate the p-value. Then, interpret it in the context of the data.

    > **TIP:**
    > Your interpretation should start with “Assuming that there is no relationship between…” – why?

5.  Make a decision: Based on the p-value from Question 7, make a decision about the null hypothesis (reject or fail to reject) and state your conclusion in the context of the data.

## Question 4

**Communicating resuts:**

A classmate says: “Since we failed to reject the null hypothesis, we’ve shown that there is no relationship between distance and departure delay.” Do you agree? Explain your reasoning.

## Question 5

**Peeking at the population:**

We have a secret: we do have the population data for all flights that departed from RDU in 2024. For the population, the slope of the model predicting `dep_delay` from `distance` is 0.0012 minutes per mile.

1.  How does this compare to the slope you estimated from your sample in Question 3?
2.  Does your conclusion from Question 8 agree with what is true for the population? Explain.
3.  In practice, we almost never have access to the population. If we did, we wouldn’t need to do hypothesis testing. Why?

# Wrap-up

> **WARNING:**
>
> Before you wrap up the assignment, make sure that you render, commit, and push one final time so that the final versions of both your `.qmd` file and the rendered PDF are pushed to GitHub and your Git pane is empty. We will be checking these to make sure you have been practicing how to commit and push changes.

## Submission

By now you should also be familiar with how to submit your assignment in Gradescope.

Click to expand if you need a refresher on how to get started with a lab assignment.

Submit your PDF document to Gradescope by the end of the lab to be considered “on time”:

- Go to <http://www.gradescope.com> and click *Log in* in the top right corner.
- Click *School Credentials* \\\rightarrow\\ *Duke NetID* and log in using your NetID credentials.
- Click on your *STA 199* course.
- Click on the assignment, and you’ll be prompted to submit it.
- Mark all the pages associated with question. All the pages of your lab should be associated with at least one question (i.e., should be “checked”).

> **IMPORTANT:**
>
> Make sure you have:
>
> - attempted every question;
> - previewed your Quarto document;
> - committed and pushed all final changes to GitHub, ending with no pending or staged changes in the Source Control pane; and
> - submitted your rendered PDF to Gradescope.

## Grading and feedback

- This lab is worth 30 points:
  - 10 points for being in lab and turning in *something* – no partial credit for this part.
  - 20 points for:
    - answering the questions correctly – there is partial credit for this part.
    - following the workflow – there is partial credit for this part.
- The workflow points are for:
  - committing at least three times as you work through your lab,
  - having your final version of `.qmd` and `.pdf` files in your GitHub repository, and
  - overall organization.
- You’ll receive feedback on your lab on Gradescope within a week.

Good luck, and have fun with it!

## Footnotes

[^1]: Remember, haikus not novellas when writing code!
