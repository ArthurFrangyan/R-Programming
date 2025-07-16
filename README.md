# Data Analysis using the R Programming Language

The analysis was performed using data from the **Concrete Compressive Strength.csv** file.
This file contains the physicochemical components of concrete mixtures and their corresponding compressive strength results. The data was randomly split into 70% training and 30% testing sets.
A multiple linear regression model was built using the `lm()` function, where the dependence of `Concrete_Strength` on all other variables was observed. The `summary()` function was applied to the model for evaluation.

Visual analysis was carried out using the `ggplot()` function to depict the linear relationship between individual columns (Cement, Water, Age_Day, Fly_Ash, etc.) and `Concrete_Strength`.

## Column Explanations

- **Cement** -- Amount of cement (kg), the main component for hardening.
- **Blast_Furnace_Slag** -- Blast furnace slag (kg), replaces cement and improves strength.
- **Fly_Ash** -- Fly ash (kg), improves the workability properties of concrete.
- **Water** -- Amount of water in the mixture (kg), ensures hydration.
- **Superplasticizer** -- Chemical admixture (kg), improves fluidity.
- **Coarse_Aggregate** -- Coarse aggregate (kg), provides strength and volume.
- **Fine_Aggregate** -- Fine aggregate (kg), fills the mixture.
- **Age_Day** -- Age of concrete in days, an important factor affecting strength.
- **Concrete_Strength** -- Target variable: concrete compressive strength (MPa).

![Cement vs Strength](Images/Cement_vs_Strength.png)
![Age vs Strength](Images/Age_vs_Strength.png)
![Blast Furnace Slag vs Strength](Images/Blast_Furnace_Slag_vs_Strength.png)
![Fly Ash vs Strength](Images/Fly_Ash_vs_Strength.png)
![Water vs Strength](Images/Water_vs_Strength.png)
![Superplasticizer vs Strength](Images/Superplasticizer_vs_Strength.png)
![Coarse Aggregate vs Strength](Images/Coarse_Aggregate_vs_Strength.png)
![Fine Aggregate vs Strength](Images/Fine_Aggregate_vs_Strength.png)

```R
> summary(model)

Call:
lm(formula = Concrete_Strength ~ ., data = train)

Residuals:
    Min      1Q  Median      3Q     Max 
-28.602  -6.255   0.849   6.903  35.076 

Coefficients:
                      Estimate Std. Error t value Pr(>|t|)    
(Intercept)         -36.767116  32.066709  -1.147  0.25194    
Cement                0.122146   0.010415  11.728  < 2e-16 ***
Blast_Furnance_Slag   0.104848   0.012430   8.435  < 2e-16 ***
Fly_Ash               0.088925   0.015409   5.771 1.18e-08 ***
Water                -0.121538   0.048495  -2.506  0.01242 *  
Superplasticizer      0.293729   0.112747   2.605  0.00937 ** 
Coarse_Aggregate      0.020004   0.011283   1.773  0.07667 .  
Fine_Aggregate        0.027961   0.012942   2.160  0.03107 *  
Age_Day               0.109181   0.006659  16.395  < 2e-16 ***
---
Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1

Residual standard error: 10.55 on 712 degrees of freedom
Multiple R-squared:  0.5854,	Adjusted R-squared:  0.5807 
F-statistic: 125.6 on 8 and 712 DF,  p-value: < 2.2e-16
```

Since the overall p-value of the model is very small (< 2.2e-16), the model is statistically significant. This means that at least some variables have a significant impact on `Concrete_Strength`.

The Adjusted R-squared value is 0.5807, which means that all variables included in the model together explain about 58% of the variance in concrete strength. This is a moderate explanatory power, which indicates that the model is practically applicable, but can be improved by simplifying the model or adding new variables.

The impact of all variables can be evaluated by their p-values:

- The p-values of the **Cement**, **Blast_Furnance_Slag**, **Fly_Ash**, and **Age_Day** variables are very small (below the significance level), meaning they have a strong and significant impact on concrete strength.
- The **Water** and **Superplasticizer** variables are also statistically significant, but their impact is weaker.
- The p-value of the **Coarse_Aggregate** variable (0.07667) is close to the borderline and can be considered weakly significant.
- Only the **(Intercept)** is not significant (p-value = 0.25), which is common in complex models.

The residual standard error is 10.55, and the residuals range from approximately -28.60 to +35.08, indicating some deviations in the predicted results, but the overall error is controllable.

**Conclusion:** The model shows that several material components (especially Cement, Slag, Fly Ash, Age) have a significant impact on concrete strength. The model is practically valuable, but the results can be improved through optimal variable selection or model refinement.

The model was applied to the test data to predict the values of `Concrete_Strength`. Predicted (Fitted) and Residual values were also calculated. Finally, a scatter plot was created to compare predicted and actual values, where residuals are represented by color and size.

![Predicted vs Actual](Images/Predicted_vs_Actual.png)

```R
getwd()
setwd(r"(E:\Documents\source\R Programming\Data\Linear Regression)")
getwd()

library(ggplot2)

data <- read.csv("Concrete Compressive Strength.csv")
str(data)

set.seed(227)
index <- sample(1:nrow(data), 0.7 * nrow(data))
train <- data[index, ]
test <- data[-index, ]

model <- lm(Concrete_Strength~., data=train)

summary(model)

ggplot(train, aes(x=Age_Day, y=Concrete_Strength)) +
  geom_point() +
  geom_smooth(method="lm", color="blue", se=FALSE) + 
  theme_minimal()+
  xlab("Age(Days)")
ggplot(train, aes(x=Cement, y=Concrete_Strength)) +
  geom_point() +
  geom_smooth(method="lm", color="blue", se=FALSE) + 
  theme_minimal()
ggplot(train, aes(x=Blast_Furnance_Slag, y=Concrete_Strength)) +
  geom_point() +
  geom_smooth(method="lm", color="blue", se=FALSE) + 
  theme_minimal()
ggplot(train, aes(x=Fly_Ash, y=Concrete_Strength)) +
  geom_point() +
  geom_smooth(method="lm", color="blue", se=FALSE) + 
  theme_minimal()
ggplot(train, aes(x=Water, y=Concrete_Strength)) +
  geom_point() +
  geom_smooth(method="lm", color="blue", se=FALSE) + 
  theme_minimal()
ggplot(train, aes(x=Superplasticizer, y=Concrete_Strength)) +
  geom_point() +
  geom_smooth(method="lm", color="blue", se=FALSE) + 
  theme_minimal()
ggplot(train, aes(x=Coarse_Aggregate, y=Concrete_Strength)) +
  geom_point() +
  geom_smooth(method="lm", color="blue", se=FALSE) + 
  theme_minimal()
ggplot(train, aes(x=Fine_Aggregate, y=Concrete_Strength)) +
  geom_point() +
  geom_smooth(method="lm", color="blue", se=FALSE) + 
  theme_minimal()

test$Predicted <- predict(model, newdata = test)
test$Fitted <- round(test$Predicted,2)
test$Residuals <- round(test$Concrete_Strength - test$Fitted, 2)

# Predicted(Fitted) vs Actual

ggplot(test, aes(x=Fitted, y=Concrete_Strength)) +
  geom_point(aes(color=abs(Residuals), size=abs(Residuals)), alpha = 0.4) +
  scale_color_continuous(low="green", high="red")+
  geom_abline(intercept=0, slope=1, color="blue") +
  xlab("Fitted")+
  ylab("Actual")+
  ggtitle("Predicted(Fitted) vs Actual")+
  coord_equal() +
  theme_classic()+
  theme(
    plot.title = element_text(hjust = 0.5)
  )
```
