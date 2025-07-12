getwd()
setwd(r"(E:\Documents\R Programming\Data\Linear Regression)")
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

