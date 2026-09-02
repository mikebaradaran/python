import requests

url = r"https://tx100.onrender.com/customers"
data = requests.get(url)
data = data.json()

for i in range(10):
    print(str(i+1)+"-",data[i]["CustomerID"], data[i]["ContactName"])
   
