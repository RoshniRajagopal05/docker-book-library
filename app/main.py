from fastapi import FastAPI

app = FastAPI(title="Docker Book Library")


books = [
    {"id": 1, "title": "Atomic Habits", "author": "James Clear"},
    {"id": 2, "title": "The Alchemist", "author": "Paulo Coelho"},
]


@app.get("/")
def home():
    return {"message": "Book Library API - Docker Cache Experiment"}


@app.get("/books")
def get_books():
    return books


@app.get("/books/{book_id}")
def get_book(book_id: int):
    for book in books:
        if book["id"] == book_id:
            return book

    return {"message": "Book not found"}


@app.post("/books")
def add_book(book: dict):
    new_book = {
        "id": len(books) + 1,
        "title": book["title"],
        "author": book["author"]
    }

    books.append(new_book)
    return new_book


@app.delete("/books/{book_id}")
def delete_book(book_id: int):
    for book in books:
        if book["id"] == book_id:
            books.remove(book)
            return {"message": "Book deleted successfully"}

    return {"message": "Book not found"}