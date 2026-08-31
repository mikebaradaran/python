message = "What...is your favourite colour?"

#---------------------------------------------
def say_hello():
    global message 
    message = "Changed in the function"

#---------------------------------------------

say_hello()
print(message)