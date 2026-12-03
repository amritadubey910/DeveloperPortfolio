
import json
import urllib.request

username = "amritadubey910"

github_url = f"https://api.github.com/users/{username}"
posts_url = "https://jsonplaceholder.typicode.com/posts"

def fetch_data(url):
    request = urllib.request.Request(
        url,
        headers={"User-Agent": "DeveloperPortfolio"}
    )

    with urllib.request.urlopen(request) as response:
        return json.loads(response.read().decode("utf-8"))

# Fetch GitHub profile
github_data = fetch_data(github_url)

with open("API/github_profile_python.json", "w") as file:
    json.dump(github_data, file, indent=4)

# Fetch sample posts
posts_data = fetch_data(posts_url)

with open("API/sample_posts_python.json", "w") as file:
    json.dump(posts_data, file, indent=4)

print("GitHub Profile:")
print("Name:", github_data.get("name"))
print("Public Repositories:", github_data.get("public_repos"))
print("Followers:", github_data.get("followers"))

print("\nJSONPlaceholder Posts:", len(posts_data))
print("\nAPI data fetched and saved successfully!")
