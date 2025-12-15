#!/bin/bash

# Load environment variables from .env file if it exists
if [ -f ./.env ]; then
  source ./.env
fi

# No specific PATH adjustments needed for npm global installs as npm usually handles it.
