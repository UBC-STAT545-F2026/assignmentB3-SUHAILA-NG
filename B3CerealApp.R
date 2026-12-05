# Breakfast Cereal Nutrition Explorer
# STAT 545 Assignment B3
# Data: MASS::UScereal (65 US breakfast cereals, nutrition per 1 cup serving)

library(shiny)
library(ggplot2)
library(dplyr)
library(DT)

# ---- Prepare the data ------------------------------------------------------

mfr_names <- c(
  G = "General Mills",
  K = "Kellogg's",
  N = "Nabisco",
  P = "Post",
  Q = "Quaker Oats",
  R = "Ralston Purina"
)

cereal <- MASS::UScereal
cereal$name <- rownames(cereal)
cereal$manufacturer <- unname(mfr_names[as.character(cereal$mfr)])

cereal <- cereal %>%
  select(name, manufacturer, calories, protein, fat, sodium,
         fibre, carbo, sugars, potassium) %>%
  mutate(across(calories:potassium, ~ round(.x, 1)))
rownames(cereal) <- NULL

# Choices for the axis dropdowns (label shown = value used in the data)
nutrients <- c(
  "Calories"          = "calories",
  "Protein (g)"       = "protein",
  "Fat (g)"           = "fat",
  "Sodium (mg)"       = "sodium",
  "Fibre (g)"         = "fibre",
  "Carbohydrates (g)" = "carbo",
  "Sugars (g)"        = "sugars",
  "Potassium (mg)"    = "potassium"
)

sugar_min <- floor(min(cereal$sugars))
sugar_max <- ceiling(max(cereal$sugars))

# ---- User interface ---------------------------------------------------------

ui <- fluidPage(

  titlePanel("Breakfast Cereal Nutrition Explorer"),

  p("This app lets you explore the nutrition of 65 breakfast cereals sold in the
    US, using the UScereal data set from the MASS package. All values are per
    1 cup serving."),
  p(strong("How to use it:"), "choose the manufacturers you are interested in,
    set the most sugar you would accept per cup, and pick which two nutrients
    to compare on the plot. The plot and table update automatically. Tick the
    box to sort the table by calories, or download the filtered table as a
    CSV file."),
  hr(),

  sidebarLayout(
    sidebarPanel(
      checkboxGroupInput(
        "mfrInput", "Manufacturer:",
        choices  = unname(mfr_names),
        selected = unname(mfr_names)
      ),
      sliderInput(
        "sugarInput", "Maximum sugar per cup (g):",
        min = sugar_min, max = sugar_max, value = sugar_max
      ),
      selectInput("xInput", "Nutrient on x-axis:",
                  choices = nutrients, selected = "sugars"),
      selectInput("yInput", "Nutrient on y-axis:",
                  choices = nutrients, selected = "fibre"),
      checkboxInput("sortInput", "Sort table by calories (lowest first)",
                    value = FALSE),
      downloadButton("downloadData", "Download table as CSV")
    ),

    mainPanel(
      plotOutput("nutrientPlot"),
      br(),
      h4(textOutput("resultCount")),
      DT::dataTableOutput("cerealTable")
    )
  )
)

# ---- Server -----------------------------------------------------------------

server <- function(input, output) {

  # Cereals that match the current filters
  filtered <- reactive({
    data <- cereal %>%
      filter(manufacturer %in% input$mfrInput,
             sugars <= input$sugarInput)
    if (input$sortInput) {
      data <- arrange(data, calories)
    }
    data
  })

  output$nutrientPlot <- renderPlot({
    validate(need(nrow(filtered()) > 0,
                  "No cereals match your filters. Try selecting more manufacturers or raising the sugar limit."))

    x_label <- names(nutrients)[nutrients == input$xInput]
    y_label <- names(nutrients)[nutrients == input$yInput]

    ggplot(filtered(),
           aes(x = .data[[input$xInput]], y = .data[[input$yInput]],
               colour = manufacturer)) +
      geom_point(size = 3, alpha = 0.8) +
      labs(x = x_label, y = y_label, colour = "Manufacturer",
           title = paste(y_label, "vs.", x_label, "(per cup)")) +
      theme_minimal(base_size = 14)
  })

  output$resultCount <- renderText({
    n <- nrow(filtered())
    paste("We found", n, ifelse(n == 1, "cereal", "cereals"), "for you.")
  })

  output$cerealTable <- DT::renderDataTable({
    DT::datatable(
      filtered(),
      rownames = FALSE,
      colnames = c("Cereal", "Manufacturer", "Calories", "Protein (g)",
                   "Fat (g)", "Sodium (mg)", "Fibre (g)", "Carbs (g)",
                   "Sugars (g)", "Potassium (mg)"),
      options = list(pageLength = 10)
    )
  })

  output$downloadData <- downloadHandler(
    filename = function() {
      "cereal_nutrition_filtered.csv"
    },
    content = function(file) {
      write.csv(filtered(), file, row.names = FALSE)
    }
  )
}

shinyApp(ui = ui, server = server)
