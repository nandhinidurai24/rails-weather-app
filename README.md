# Weather Forecast App

## Overview
Production-ready Rails app that fetches weather forecast by address.

## Architecture
- Service Objects
- Presenter Pattern
- Caching Layer (Redis)
- RSpec Tests

## Setup Instructions
bundle install
rails db:create db:migrate
rails server

## ENV Variables
OPENWEATHER_API_KEY=your_key

## Running Tests
bundle exec rspec

## Design Decisions
Explain decomposition and design patterns here.

## Scalability Considerations
Explain caching, distributed system readiness.
