# assignmentB3-SUHAILA-NG

# Breakfast Cereal Nutrition Explorer

This R Shiny app, called **Breakfast Cereal Nutrition Explorer**, lets users explore and compare the nutritional content of 65 breakfast cereals sold in the US. It uses the `UScereal` data set from the MASS package, and all values are per 1 cup serving. Users can filter cereals by manufacturer and maximum sugar content, then compare any two nutrients.

There are three main features of this app:

- **FEATURE 1:** A scatterplot comparing two nutrients (e.g., sugar vs. fibre), coloured by manufacturer. It updates when the user selects manufacturers, adjusts the maximum sugar slider, or chooses which nutrients go on the x- and y-axes.
- **FEATURE 2:** An interactive table (built with the DT package) of the cereals that match the user's filters. It updates with the same manufacturer and sugar inputs and shows a message stating how many cereals were found.
- **FEATURE 3:** A checkbox that sorts the table by calories (lowest first), and a download button that saves the filtered table as a CSV file.

You can test out the app for yourself at [https://suhailang.shinyapps.io/cereal_app/](https://suhailang.shinyapps.io/cereal_app/)

Please see list of commands and reflection on generative AI at reflection.md! :-)
