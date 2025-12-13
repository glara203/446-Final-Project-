# 446-Final-Project

For my 446 Final Project, I used a data set from the Chicago Data Portal. I wanted to explore data sets that had to do with 
the Chicago Public Library (CPL).
I found a data set that listed all the events that CPL hosted from 12/8/2025 to 12/29/2026. This data set included location,
language, and audience information. I knew that I could use this to see if there were gaps in programming that CPL offered. 

https://data.cityofchicago.org/Events/Chicago-Public-Library-Events/vsdy-d8k7/about_data

I connected to the data via an API. I created an account for the Chicago Data Portal and created a API token so that I could 
bring in the entire data set.

Once I brought the data set into R, I explored it and saw that there were missing values in some of the variables. These missing 
values were due to events being hosted online so they didn't have location information. I dealt with those by marking them as NA or 
as "Virtual" which would allow me to bucket them if I wanted to compare in person vs virtual events. 

I was curious about the number of events held in different languages so I decided to graph that. I made a couple of different graphs 
and finally settled on the one which grouped English, Spanish, English/Spanish, and other languages into buckets. This created a bar
graph that was more legible and didn't have to ridiculous of changes between one bar and another.

The data had a location variable which was actually the longitudinal and latitudinal coordinated of the library where the event was 
held so I thought it would be interesting to create a map of Chicago with a gradient showing the number of events. I created a shiny 
app so that people could zoom in and change some of the heat map settings. 




