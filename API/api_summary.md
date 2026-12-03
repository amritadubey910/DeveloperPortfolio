# API Interaction Summary

## 1. What is a REST API?

A REST API is a way for different software
applications to communicate over the internet.
It uses HTTP methods to request and exchange data
between clients and servers.

## 2. HTTP Status Codes

| Status Code | Meaning |
|---|---|
| 200 | OK. The request was successful. |
| 404 | Not Found. The requested resource does not exist. |

## 3. GitHub API

The GitHub REST API was used to fetch my public
GitHub profile information.

The following fields were extracted:

- name: Displays the GitHub user's name.
- repos: Displays the number of public repositories.
- followers: Displays the number of followers.
- joined: Displays the account creation date.

## 4. JSONPlaceholder API

The JSONPlaceholder API was used to fetch sample
posts in JSON format.

The jq length command was used to count
the number of posts.

## 5. jq Filter Explanation

Filter used:

{
  name:.name,
  repos:.public_repos,
  followers:.followers,
  joined:.created_at
}

This filter creates a new JSON object containing
only the four selected fields from the API response.
