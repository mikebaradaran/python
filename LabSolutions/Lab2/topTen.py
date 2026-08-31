#! /bin/python
# Name:        topTen.py
# Author:      QA2.0, Donald Cameron
# Revision:    v1.0
# Description: Display top movies.
"""
    Top movies and Rankings.
"""
import sys

def main():
    movies = []

    fh_in = open(r"C:\QA\Python L3\Resources\top250_movies.txt", mode="rt")
    movies = fh_in.readlines() # Read movies into list.
    fh_in.close()

    print(movies[0:10]) # Print first 10 movies.


if __name__ == "__main__":
    main()
    sys.exit(0)
