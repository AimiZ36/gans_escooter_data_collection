# Gans: collecting data for an e-scooter company
 
This was my first data engineering project. The case: Gans is a startup that runs e-scooter sharing in big cities, and it wants to predict where scooters will be needed. This project is to collect and store the necessary data before a model is built. 
 
I collect three kinds of data for five cities (Berlin, Hamburg, Munich, Amsterdam and New York City) and store them in a MySQL database called `gans`:
 
- City information scraped from Wikipedia: country, coordinates and population
- A 5-day weather forecast for each city, every 3 hours from the OpenWeather API
- Airports within 50 km of each city and tomorrow's arrivals info from the AeroDataBox API (through RapidAPI)
 
Tools: Python (pandas, requests, Beautiful Soup, SQLAlchemy, PyMySQL), MySQL and MySQL Workbench.
 
## Files
 
- `01_cities_webscraping.ipynb` scrapes the city pages and fills the `city`, `geo` and `population` tables
- `02_weather_api.ipynb` reads the coordinates from the database, gets the forecast for each city, and fills the `weather` table
- `03_flights_api.ipynb` finds the airports near each city, then gets tomorrow's arrivals and fills the `airports` and `flights` tables
- `gans_schema.sql` creates all six tables
- `gans_schema.pdf` is a diagram of the database
 
## What's needed to run
 
You need a local MySQL server and your own API keys for OpenWeather and RapidAPI (AeroDataBox) - both free.
 
1. Create the database in MySQL Workbench with `CREATE DATABASE gans;`, then run `gans_schema.sql`.
2. Create a file called `keys.py` next to the notebooks:
 
```python
mysql_password = "your MySQL password"
openweather_key = "your OpenWeather key"
rapidapi_key = "your RapidAPI key"
```
 
3. Run the notebooks in order (01, 02, 03) as some tables are built on data pulled from previously built ones.
 
`keys.py` is in `.gitignore`, so my own keys aren't in this repo.
 
## Choices I made
 
- City data only needs to be scraped once in a while because populations are not updated frequently. On the other hand, weather and flights are requested daily every day.
- Weather is appended instead of replaced. Each run has a `retrieval_time` so the table keeps a history of forecasts.
- I only collect arrivals because we only need to know when tourists are landing in a city and may need a scooter. It also cuts the number of API calls in half.
- I left out four small New York and Amsterdam airports (Teterboro, Caldwell, Morristown and Lelystad) because they have almost no  passenger traffic and would have used up API calls.
- All times are stored without a time zone. Forecast and retrieval times are in UTC. Flight arrival times are the airport's local time.
 
## What's not done yet
 
Everything still runs manually from the notebooks. To actually run it daily, the functions and the database would have to be moved to a cloud service with a schedule.
 
## A note
 
This is the first project of this kind I've built and I was learning Python and SQL as I went. You'll definitely find code that isn't standard, I left some exploration cells to keep track of my own thinking, and there are many decisions I'd make differently once I learn more. Feedback is very welcome, so please be kind about the mistakes.
 
