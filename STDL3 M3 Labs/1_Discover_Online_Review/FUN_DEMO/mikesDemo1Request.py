import requests

# name = 'Mike'
# age = 99
# #details = name + " is " + str(age) + " years old"
# details = f"{name} is {age} years old"
# print(details)

base_url = r"http://api.openweathermap.org/data/2.5/weather?"
API_KEY= "396a2d3386e07f92777ed7fee73f7c67"
url = f"{base_url}q=london,uk,&appid={API_KEY}"
print(url)
data = requests.get(url)
data = data.json()
print(data)
print("-" * 70)
print(data["weather"])
print("-" * 70)

url="http://www.omdbapi.com/?apikey=ef5e4257&s=star"
data = requests.get(url)
data = data.json()
print(data)