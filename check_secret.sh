#!/usr/bin/env bash

echo "checking secret..."
grep -Erin 'KEY|TOKEN|AUTH|API' zshrc zshenv
