I used generative AI to help me build the interactive table with the DT package and to debug problems when deploying to shinyapps.io. Deployment is where it helped most. My first attempts failed with a confusing "not a valid Quarto input document" error, and later a "static content" error. With AI's help, I learned that deployApp() expects a folder containing a file named exactly app.R. I also found out my app.R was nearly empty because I hadn't saved the code before moving the file, which I discovered by checking its size with file.size(). Working through these errors taught me more about how Shiny apps are structured and deployed than the lecture alone did, especially the difference between running an app locally and deploying it. On the other hand, getting working code quickly meant I sometimes copied it without fully understanding each line, so I had to go back afterward to understand parts like reactive() and downloadHandler(). Overall, AI was most useful for explaining error messages. I learned the most when I asked it why something failed rather than just asking it to fix the problem.

Example commands: 

- A few rounds of asking what errors mean and why my code lines weren't working in relation to help with deployment errors ("not a valid Quarto input document", "static content", "appDir does not exist")
- Asked what was wrong about my folder structure set up which made my deployment invalid (turns out I accidentally had the app.R file inside a folder also named app.R)

## Reflection

I consent to the use of this anonymized reflection outside of this assignment
