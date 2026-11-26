-- name: GetBook :one
SELECT * FROM books
where id = $1;

-- name: ListBooksByAuthor :many
SELECT * FROM books
WHERE author_id = $1
ORDER BY published_at DESC NULLS LAST;

-- name: CreateBook :one
INSERT INTO books (author_id, title, isbn, published_at)
VALUES ($1, $2, $3, now())
RETURNING *;

-- name: DeleteBook :exec
DELETE FROM books
WHERE id = $1;

-- name: ListBooks :many
SELECT * FROM books;

-- name: ListBooksWithAuthor :many
SELECT b.id, b.title, b.isbn, b.published_at, a.id AS author_id, a.name AS author_name
FROM books b
JOIN authors a ON a.id = b.author_id
ORDER BY b.title;

-- name: UpdateBooksPublishedNow :batchexec
UPDATE books
SET published_at = now()
WHERE id = $1;

-- name: CountBooksPerAuthor :many
SELECT a.id, a.name, COUNT(b.id) AS count
FROM authors a
LEFT JOIN books b ON b.author_id = a.id
GROUP BY a.id, a.name
ORDER BY count DESC;
