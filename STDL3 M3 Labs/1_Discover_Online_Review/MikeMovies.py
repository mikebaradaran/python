import request
import json

url="http://www.omdbapi.com/?apikey=ef5e4257&s=star"
data = requests.get(url)
data = data.json()
print(data)

# pretty_json = json.dumps(data['Search'], indent=4)
# print(pretty_json)