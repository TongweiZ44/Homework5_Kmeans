library(shiny)
library(Kmean) # my package

function(input, output, session) {

  selectedData <- reactive({
    iris[, c(input$xcol, input$ycol)]
  })

  clusters <- reactive({
    # my function
    comp_km(data = selectedData(), centers = input$clusters)
  })

  output$plot1 <- renderPlot({
    # my function
    plot_km(data = selectedData(), km = clusters())
  })
}
