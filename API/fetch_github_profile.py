import json
from urllib.request import Request, urlopen

url = "https://api.github.com/users/ashwinisingh2400"
request = Request(url, headers={"User-Agent": "DeveloperPortfolio"})

with urlopen(request, timeout=15) as response:
    profile = json.load(response)

with open("API/github_profile.json", "w", encoding="utf-8") as file:
    json.dump(profile, file, indent=2)

print("GitHub profile fetched and saved.")
print("Name:", profile.get("name"))
print("Public repositories:", profile.get("public_repos"))
print("Followers:", profile.get("followers"))
