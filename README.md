# Express Book Review Application

A Node.js/Express.js application for managing book reviews. This project implements RESTful API endpoints for book retrieval and review management with user authentication.

## Features

- **Book Retrieval**: Get all books, search by ISBN, author, or title using async/await with Axios
- **User Authentication**: Register and login functionality with JWT sessions
- **Review Management**: Authenticated users can add, modify, and delete book reviews
- **RESTful API**: Clean API design following REST principles

## Project Structure

```
expressBookReviews/
├── index.js                 # Main server file
├── router/
│   ├── general.js           # Public routes (book retrieval)
│   ├── auth_users.js        # Authenticated routes (login, reviews)
│   └── booksdb.js           # Book database
├── outputs/                 # API test results
└── package.json             # Dependencies
```

## Installation

```bash
npm install
```

## Running the Application

```bash
npm start
```

The server will start on `http://localhost:5000`

## API Endpoints

### Public Routes

- `GET /` - Get all books
- `GET /isbn/:isbn` - Get book by ISBN
- `GET /author/:author` - Get books by author
- `GET /title/:title` - Get books by title
- `GET /review/:isbn` - Get reviews for a book
- `POST /customer/register` - Register a new user

### Authenticated Routes

- `POST /customer/login` - Login user
- `PUT /customer/auth/review/:isbn?review=<review_text>` - Add/modify review
- `DELETE /customer/auth/review/:isbn` - Delete review

## Technologies Used

- **Express.js** - Web framework
- **Axios** - HTTP client for async operations
- **express-session** - Session management
- **jsonwebtoken** - JWT authentication

## Implementation Highlights

The `general.js` file implements all book retrieval operations using **async/await with Axios** and Promises as required by the assignment specifications.

## Testing

All API endpoints have been tested. Test outputs are available in the `outputs/` directory.

## Author

Created as part of IBM Developer Skills Network Express Book Review assignment.

## License

ISC
