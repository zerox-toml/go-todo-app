# Go + Next.js Todo Application

A full-stack todo application with Go backend, Next.js frontend, and MongoDB database.

## 🏗️ Architecture

```
├── Backend (Go)
│   ├── RESTful API
│   ├── MongoDB integration
│   └── CORS support
│
├── Frontend (Next.js)
│   ├── TypeScript
│   ├── Tailwind CSS
│   └── Server-side rendering
│
└── Database (MongoDB)
    └── Document storage
```

## ✨ Features

- ✅ Create, read, update, and delete todos
- ✅ Mark todos as completed
- ✅ Beautiful, responsive UI
- ✅ Real-time updates
- ✅ RESTful API architecture
- ✅ Type-safe TypeScript frontend
- ✅ MongoDB for data persistence

## 📋 Prerequisites

- **Go** 1.25+ installed
- **Node.js** 18+ installed
- **MongoDB** running (locally or remote)

## 🚀 Quick Start

### 1. Start MongoDB

```bash
# If using Docker
docker run -d -p 27017:27017 --name mongodb mongo:latest

# Or use your local MongoDB installation
```

### 2. Start the Go Backend

```bash
# From project root
go run main.go
```

The backend will start on `http://localhost:8080`

**Environment Variables (optional):**
```bash
export MONGODB_URI="mongodb://localhost:27017"
```

### 3. Start the Next.js Frontend

```bash
cd frontend
npm install
npm run dev
```

The frontend will start on `http://localhost:3000`

### 4. Open Your Browser

Navigate to `http://localhost:3000` and start managing your todos!

## 📡 API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/todos` | Get all todos |
| POST | `/api/todos` | Create a new todo |
| PUT | `/api/todos/:id` | Update a todo |
| DELETE | `/api/todos/:id` | Delete a todo |
| GET | `/health` | Health check |

### Example API Requests

**Create a todo:**
```bash
curl -X POST http://localhost:8080/api/todos \
  -H "Content-Type: application/json" \
  -d '{"title":"Buy groceries","completed":false}'
```

**Get all todos:**
```bash
curl http://localhost:8080/api/todos
```

**Update a todo:**
```bash
curl -X PUT http://localhost:8080/api/todos/<ID> \
  -H "Content-Type: application/json" \
  -d '{"title":"Buy groceries","completed":true}'
```

**Delete a todo:**
```bash
curl -X DELETE http://localhost:8080/api/todos/<ID>
```

## 🗂️ Project Structure

```
go-todo-app/
├── main.go                 # Go backend server
├── go.mod                  # Go dependencies
├── go.sum                  # Go dependency checksums
├── frontend/               # Next.js frontend
│   ├── app/
│   │   ├── page.tsx       # Main todo page
│   │   ├── layout.tsx     # Root layout
│   │   └── globals.css    # Global styles
│   ├── package.json       # Node dependencies
│   └── .env.local         # Environment variables
└── README.md              # This file
```

## 🛠️ Tech Stack

### Backend
- **Go** - High-performance backend language
- **Chi** - Lightweight HTTP router
- **MongoDB Driver** - Official MongoDB Go driver
- **CORS Middleware** - Cross-origin resource sharing

### Frontend
- **Next.js 15** - React framework with SSR
- **TypeScript** - Type-safe JavaScript
- **Tailwind CSS** - Utility-first CSS framework
- **React Hooks** - Modern React state management

### Database
- **MongoDB** - NoSQL document database

## 🔧 Configuration

### Backend Configuration

Edit connection string in `main.go` or set environment variable:
```bash
export MONGODB_URI="mongodb://localhost:27017"
```

### Frontend Configuration

Edit `frontend/.env.local`:
```
NEXT_PUBLIC_API_URL=http://localhost:8080/api
```

## 📦 Building for Production

### Backend
```bash
go build -o todo-server main.go
./todo-server
```

### Frontend
```bash
cd frontend
npm run build
npm start
```

## 🐛 Troubleshooting

**Backend won't start:**
- Ensure MongoDB is running
- Check if port 8080 is available
- Verify Go dependencies: `go mod tidy`

**Frontend can't connect to backend:**
- Verify backend is running on port 8080
- Check `.env.local` has correct API URL
- Verify CORS is enabled in backend

**MongoDB connection issues:**
- Ensure MongoDB is running
- Check connection string format
- Verify network connectivity

## 📝 Development Tips

1. **Hot Reload**: Both Go (with tools like `air`) and Next.js support hot reload
2. **API Testing**: Use tools like Postman or curl to test API endpoints
3. **MongoDB GUI**: Use MongoDB Compass to view database contents
4. **Logging**: Check console for detailed error messages

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Open a Pull Request

## 📄 License

MIT License - feel free to use this project for learning and development!

## 🎯 Next Steps

- [ ] Add user authentication
- [ ] Implement todo categories/tags
- [ ] Add due dates and reminders
- [ ] Enable todo sharing
- [ ] Add search and filter functionality
- [ ] Implement pagination
- [ ] Add unit and integration tests

## 💡 Learning Resources

- [Go Documentation](https://golang.org/doc/)
- [Next.js Documentation](https://nextjs.org/docs)
- [MongoDB Documentation](https://docs.mongodb.com/)
- [Tailwind CSS](https://tailwindcss.com/docs)

---

**Happy Coding! 🚀**

