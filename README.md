# Team Task Manager MERN

This project is now structured as a MERN application:

- `frontend/`: React frontend built with Vite
- `backend/`: Express API with Mongoose models
- `MongoDB`: persistence for users, projects, memberships, and tasks

Backend architecture:

- `config/`: database connection
- `controllers/`: business logic
- `middleware/`: auth, role checks, error handling
- `models/`: Mongoose schemas
- `routes/`: route modules
- `utils/`: async wrapper and JWT helpers

## Features

- Signup and login with signed HTTP-only session cookies
- Admin and Member roles
- Project creation and team membership management
- Task creation, assignment, priority, due dates, and status tracking
- Member view limited to assigned work
- Dashboard with total, in-progress, done, and overdue task counts
- React dashboard UI with admin workspace, projects, tasks, and authentication

## Local setup

1. Copy `backend/.env.example` to `backend/.env`
2. Copy `frontend/.env.example` to `frontend/.env`
3. Set `MONGODB_URI` and any other values you need
4. Install dependencies

```bash
npm install
npm run install:frontend
```

You can also install inside each folder directly:

```bash
cd backend
npm install

cd ../frontend
npm install
```

5. Start the API

```bash
npm run backend:dev
```

Or from inside the backend folder:

```bash
cd backend
npm run dev
```

6. In another terminal, start the React app

```bash
npm run frontend
```

Or from inside the frontend folder:

```bash
cd frontend
npm run dev
```

Frontend: `http://localhost:5173`
Backend API: `http://localhost:8000`

## Environment variables

Backend env in `backend/.env`

```env
PORT=8000
MONGODB_URI=mongodb://127.0.0.1:27017/team-task-manager
JWT_SECRET=replace-with-a-long-random-secret
COOKIE_SECURE=0
CLIENT_ORIGIN=http://localhost:5173
```

If `mongodb+srv://...` throws a DNS/SRV error like `querySrv ECONNREFUSED`, use either:

```env
MONGODB_URI=mongodb://127.0.0.1:27017/team-task-manager
```

or a standard non-SRV Atlas connection string copied from MongoDB Atlas.

Frontend env in `frontend/.env`

```env
VITE_API_BASE_URL=http://localhost:8000
```

## Build for production

```bash
npm run build
npm start
```

`npm run build` builds the React app into `frontend/dist`, and the Express server serves that build in production.

## API routes

| Method | Route | Access | Purpose |
| --- | --- | --- | --- |
| POST | `/api/signup` | Public | Create account |
| POST | `/api/login` | Public | Log in |
| POST | `/api/logout` | User | Log out |
| GET | `/api/me` | Public | Current session |
| GET | `/api/users` | User | List users |
| GET | `/api/projects` | User | List visible projects |
| POST | `/api/projects` | Admin | Create project |
| POST | `/api/project-members` | Admin | Add or update project member |
| GET | `/api/tasks` | User | List visible tasks |
| POST | `/api/tasks` | Admin | Create task |
| PATCH | `/api/tasks/:id` | Admin or assignee | Update task |
| DELETE | `/api/tasks/:id` | Admin | Delete task |
| GET | `/api/dashboard` | User | Dashboard metrics |

## Deployment notes

- Set `MONGODB_URI` in Render before deploying
- Keep `COOKIE_SECURE=1` in HTTPS environments
- `CLIENT_ORIGIN` should match your deployed frontend origin if you split client and server domains

# Ethara_AI
