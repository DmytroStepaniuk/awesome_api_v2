#!/bin/bash -ex

mix edeliver build upgrade --auto-version=git-revision --verbose
mix edeliver upgrade production --verbose
# mix edeliver migrate production --verbose
mix edeliver restart production --verbose
mix edeliver version production
mix edeliver ping production
