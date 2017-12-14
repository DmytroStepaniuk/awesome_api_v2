#!/bin/bash -ex

mix edeliver build release --auto-version='git-revision+git-branch-unless-master' --verbose
mix edeliver upgrade production --verbose
# mix edeliver migrate production --verbose
mix edeliver restart production --verbose
mix edeliver version production
mix edeliver ping production
