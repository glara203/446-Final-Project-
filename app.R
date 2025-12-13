library(shiny)
library(sf)
library(dplyr)
library(leaflet)
library(leaflet.extras)




# ----------------------------
# UI
# ----------------------------
ui <- fluidPage(
  titlePanel("Chicago Library Events – Heat Map"),
  
  sidebarLayout(
    sidebarPanel(
      sliderInput(
        "radius",
        "Heatmap Radius",
        min = 5, max = 40, value = 18
      ),
      sliderInput(
        "blur",
        "Heatmap Blur",
        min = 5, max = 50, value = 25
      ),
      sliderInput(
        "max_intensity",
        "Intensity Scaling",
        min = 0.01, max = 0.2, value = 0.05, step = 0.01
      )
    ),
    
    mainPanel(
      leafletOutput("map", height = "700px")
    )
  )
)

# ----------------------------
# SERVER
# ----------------------------
server <- function(input, output, session) {
  
  # Prepare sf data once
  events_sf <- reactive({
    
    sf::sf_use_s2(FALSE)
    
    lib_events %>%
      filter(!is.na(location)) %>%
      filter(grepl("^POINT", location)) %>%
      st_as_sf(wkt = "location", crs = 4326)
  })
  
  output$map <- renderLeaflet({
    
    coords <- st_coordinates(events_sf())
    
    leaflet() %>%
      addProviderTiles("CartoDB.Positron") %>%
      addHeatmap(
        lng = coords[,1],
        lat = coords[,2],
        radius = input$radius,
        blur = input$blur,
        max = input$max_intensity
      )
  })
}

# ----------------------------
# RUN APP
# ----------------------------
shinyApp(ui, server)
