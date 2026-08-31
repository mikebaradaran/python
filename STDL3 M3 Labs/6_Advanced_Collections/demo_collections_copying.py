#! /bin/python
# Name:        demo_collections_copying.py
# Author:      QA2.0, Donald Cameron
# Revision:    v1.0
# Description: This program will demonstrate how to copy collections
# by memory reference, shallow copy and deep copy.
"""
    Copying 2_Collections.
"""
import sys
import pprint
import copy

# movies -----> data (1000)
#  films = movies   
# films-----------> data (2000)

def main():
    """ Copy 2_Collections """
    movies = { 'Donald': ['Dracula', 'Deliverance', 'Descendants'],
               'Mira': ['Matrix', 'Mad Max', 'Magnolia'],
               'Sarah': ['Seven', 'Scream', 'Saving Private Ryan']
    }

    # Comment each of the following on at a time!
    # films = movies # Copy by memory reference
    # films = movies.copy() # Shallow Copy, nested objects shared.
    films = copy.deepcopy(movies) # Deep copy to all levels.

    films['Mira'][1] = 'Magnificent Seven'
    films['Brian'] = ['Braveheart', 'Brave', 'Babe']

    pprint.pprint(movies)
    print("-" * 60)
    #pprint.pprint(films)
    return None

if __name__ == "__main__":
    main()
    sys.exit(0)