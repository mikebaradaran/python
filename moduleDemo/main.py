import myModule

def main():
    print("Hello World in main.py")
    print("__name__ in main.py is " + __name__)
    myModule.greeting("Bob")
    print(myModule.student['name'])
    print(myModule.addNums(1,2))

if __name__ == "__main__":
    main()

    

