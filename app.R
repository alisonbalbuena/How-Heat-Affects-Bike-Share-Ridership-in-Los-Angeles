library(shiny)
library(tidyverse)

# daily rides and temperatures, made by prep.R
daily <- read_csv("data/daily_rides.csv")

ui <- fluidPage(
  titlePanel("How Heat Affects Bike Share Ridership in Los Angeles"),
  sidebarLayout(
    sidebarPanel(
      sliderInput("threshold",
                  "Count a day as hot if the high is at least (°F):",
                  min = floor(min(daily$temp_max)),
                  max = ceiling(max(daily$temp_max)),
                  value = 90),
      selectInput("day_type", "Days to include:",
                  choices = c("Weekdays", "Weekends and holidays")),
      p("Trips: LA Metro Bike Share, July to September 2025."),
      p("Temperatures: daily highs for downtown Los Angeles, from Open-Meteo.")
    ),
    mainPanel(
      h4(textOutput("headline")),
      plotOutput("scatter"),
      tableOutput("summary")
    )
  )
)

server <- function(input, output) {
  
  # keep the chosen day type and label each day hot or mild
  filtered <- reactive({
    daily |>
      filter(day_type == input$day_type) |>
      mutate(heat = if_else(temp_max >= input$threshold, "Hot day", "Mild day"))
  })
  
  # one-sentence result
  output$headline <- renderText({
    s <- filtered() |>
      group_by(heat) |>
      summarize(avg = mean(rides))
    if (nrow(s) < 2) {
      return("Move the slider: every day falls on one side of this temperature.")
    }
    hot <- s$avg[s$heat == "Hot day"]
    mild <- s$avg[s$heat == "Mild day"]
    pct <- round((hot - mild) / mild * 100)
    paste0("On hot days, average daily ridership was ", abs(pct), "% ",
           ifelse(pct < 0, "lower", "higher"), " than on mild days.")
  })
  
  # daily rides vs. temperature
  output$scatter <- renderPlot({
    ggplot(filtered(), aes(x = temp_max, y = rides, color = heat)) +
      geom_point(size = 3) +
      geom_vline(xintercept = input$threshold, linetype = "dashed") +
      scale_color_manual(values = c("Hot day" = "#D55E00", "Mild day" = "#0072B2")) +
      labs(x = "Daily high temperature (°F)", y = "Bike share rides that day",
           color = NULL) +
      theme_minimal(base_size = 14)
  })
  
  # averages for hot vs. mild days
  output$summary <- renderTable({
    filtered() |>
      group_by(heat) |>
      summarize(Days = n(), `Average daily rides` = round(mean(rides))) |>
      rename(` ` = heat)
  }, digits = 0)
}

shinyApp(ui = ui, server = server)