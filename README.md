# Project 17: Weather CLI (API)

A command-line weather client in Mojo that performs HTTP requests to wttr.in, parses the returned JSON dataset, and prints current regional weather updates.

## Key Features
- **Live HTTP Queries:** Performs API request routing using Python `urllib` module via interop.
- **Robust JSON Parsing:** Recursively extracts fields from complex dictionary and list trees.
- **Fail-safe Network Handling:** Traps execution errors to avoid program crashes when offline or when invalid locations are passed.

## Usage
Run the application inside the pixi environment:
```bash
pixi run mojo level_2/17_weather_cli/main.mojo
```
