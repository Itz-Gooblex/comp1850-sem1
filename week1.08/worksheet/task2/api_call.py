
import httpx

base_url = "https://dummyjson.com/"

content = "posts/5"

query = ""

url = base_url + content + query  # API request

response = httpx.get(url)   # API call

print(response.status_code)   # HTTP response

content = response.json()   # JSON data

print(content)
