## Overview
Blog application built with Sinatra, GraphQL, and Vue.js

## Local Setup
- With ruby installed:
`gem installed bundler`
- Install dependencies:
`cd <app-directory> && bundle install`
- Database setup: 
`bundle exec rake db:create db:migrate`

## Run locally
- Run server:
`cd <app-directory>`
`bundle exec puma -p 4567`
- Run frontend:
`cd <app-directory>/frontend`
`npm run dev`
