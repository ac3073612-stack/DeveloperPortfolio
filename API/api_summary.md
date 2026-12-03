# API Interaction Summary

## 1. What is a REST API?

A REST API is a way for two applications to communicate over the internet using HTTP methods. It allows applications to request and exchange data in formats such as JSON.

## 2. HTTP Status Codes

- 200 OK: The request was successful and the server returned the requested data.
- 404 Not Found: The requested resource could not be found on the server.

## 3. jq Filter Used

Command:
cat github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'

- name: Extracts the GitHub user's name.
- repos: Extracts the number of public repositories.
- followers: Extracts the follower count.
- joined: Extracts the account creation date.
