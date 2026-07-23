library(shiny)

data_file <- file.path("data", "iris.csv")
if (!file.exists(data_file)) source("download_data.R")
iris_data <- read.csv(data_file)

numeric_vars <- names(iris_data)[sapply(iris_data, is.numeric)]

color_choices <- c(
  "Steel Blue" = "steelblue",
  "Tomato" = "tomato",
  "Forest Green" = "forestgreen",
  "Purple" = "purple",
  "Black" = "black"
)

ui <- fluidPage(
  titlePanel("Iris Data Visualizer"),
  sidebarLayout(
    sidebarPanel(
      selectInput("x_var", "X-axis variable", choices = numeric_vars, selected = numeric_vars[1]),
      selectInput("y_var", "Y-axis variable", choices = numeric_vars, selected = numeric_vars[3]),
      selectInput("point_color", "Plot color", choices = color_choices, selected = "steelblue"),
      textOutput("correlation")
    ),
    mainPanel(
      plotOutput("scatterplot")
    )
  )
)

server <- function(input, output) {
  output$scatterplot <- renderPlot({
    plot(
      iris_data[[input$x_var]], iris_data[[input$y_var]],
      col = input$point_color,
      pch = 19,
      xlab = input$x_var,
      ylab = input$y_var,
      main = paste(input$y_var, "vs", input$x_var)
    )
  })

  output$correlation <- renderText({
    correlation <- cor(iris_data[[input$x_var]], iris_data[[input$y_var]])
    paste0("Correlation: ", round(correlation, 3))
  })
}

shinyApp(ui = ui, server = server)
