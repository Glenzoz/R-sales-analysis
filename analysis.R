library(tidyverse)

sales <- read.csv("sales_data.csv")

print(sales)

summary(sales)

product_sales <- sales %>%
  group_by(Product) %>%
  summarize(Total_Sales = sum(Sales))

print(product_sales)

plot1 <- ggplot(sales, aes(x = Month, y = Sales, fill = Product)) +
  geom_bar(stat = "identity", position = "dodge") +
  ggtitle("Sales by Month and Product")

ggsave("sales_chart.png", plot1)

print("Analysis complete. Chart saved as sales_chart.png")
