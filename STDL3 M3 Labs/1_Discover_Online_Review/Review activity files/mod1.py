""" Displays greeting local and global messages. """
message = "What...is your favourite colour?"

def say_hello(greeting="welcome", recipient="brave knights"):
    """ Display a given greeting to a recipients """
    # global message # Try executing with and without this line commented.
    # An assignment to message forces Python to create a new local object.
    message = str(greeting) + " " + str(recipient)
    print(message)
    # return None
    return message
def main():
  """ Main function - say hello to our friends """
  say_hello()
  print(f"function return is {say_hello()}")
  print(message)
  return None

if __name__ == "__main__":
  main()
