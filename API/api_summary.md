API Interaction Summary

1. What is a REST API?

A REST API (Representational State Transfer Application Programming Interface) allows different software applications to communicate with each other over HTTP. It enables clients to request data from servers and receive responses in formats such as JSON.

2. HTTP Status Codes

Status Code & their meaning

200 : OK – The request was successful.

404 : Not Found – The requested resource could not be found.

3. jq Filter Used

Command:

cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'

Explanation:

cat: Reads the JSON file.

jq: Processes and extracts JSON data.

.name: Extracts the GitHub user's name.

.public_repos: Extracts the number of public repositories.

.followers: Extracts the number of followers.

.created_at: Extracts the account creation date.

4. APIs Used

GitHub REST API – Fetches public GitHub profile information.

JSONPlaceholder API – Provides sample post data for testing API requests
