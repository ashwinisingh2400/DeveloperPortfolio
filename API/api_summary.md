# API Summary

## What is a REST API?

A REST API lets one program request data from another program over the internet. It often sends and receives data in JSON format. My commands used `curl` to request data from public APIs.

## HTTP Status Codes

- **200 OK:** The request worked, and the server returned the requested data.
- **404 Not Found:** The server could not find the requested page or resource.

## jq Filter

I used this filter:

`{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}`

It makes a smaller JSON object. `.name` reads the profile name, `.public_repos` reads the public repository count, `.followers` reads the follower count, and `.created_at` reads the account creation date.

## API se data kaise mange live

run in the shell

cd ~/DeveloperPortfolio
python3 API/fetch_github_profile.py
jq '{name, public_repos, followers}' API/github_profile.json
