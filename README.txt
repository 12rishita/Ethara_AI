Team Task Manager MERN

Project structure

- frontend/: React frontend built with Vite
- backend/: Express API with Mongoose models
- MongoDB: persistence for users, projects, memberships, and tasks

Backend architecture

- config/: database connection
- controllers/: business logic
- middleware/: auth, role checks, error handling
- models/: Mongoose schemas
- routes/: route modules
- utils/: async wrapper and JWT helpers

Features

- Signup and login with JWT-based authentication
- Persistent frontend authentication using localStorage token storage
- Automatic Authorization header handling for protected API requests
- Admin and Member roles
- Project creation and team membership management
- Task creation, assignment, priority, due dates, and status tracking
- Member view limited to assigned work
- Dashboard with total, in-progress, done, and overdue task counts
- React dashboard UI with admin workspace, projects, tasks, and authentication

Local setup

1. Install dependencies

   npm install
   npm run install:frontend

   Or install inside each folder:

   cd backend
   npm install

   cd ../frontend
   npm install

2. Create backend environment file: backend/.env

   PORT=8000
   MONGODB_URI=mongodb://127.0.0.1:27017/team-task-manager
   JWT_SECRET=replace-with-a-long-random-secret
   COOKIE_SECURE=0
   CLIENT_ORIGIN=http://localhost:5173

3. Create frontend environment file: frontend/.env

   VITE_API_URL=http://localhost:8000

   You can also use:

   VITE_API_BASE_URL=http://localhost:8000

4. Start the backend

   npm run backend:dev

   Or from inside backend:

   cd backend
   npm run dev

5. Start the frontend in another terminal

   npm run frontend

   Or from inside frontend:

   cd frontend
   npm run dev

Default local URLs

- Frontend: http://localhost:5173
- Backend API: http://localhost:8000

Build for production

   npm run build
   npm start

The frontend build is generated in frontend/dist.

API routes

- POST /api/signup : Create account
- POST /api/login : Log in
- POST /api/logout : Log out
- GET /api/me : Current user session
- GET /api/users : List users
- GET /api/projects : List visible projects
- POST /api/projects : Create project
- POST /api/project-members : Add or update project member
- GET /api/tasks : List visible tasks
- POST /api/tasks : Create task
- PATCH /api/tasks/:id : Update task
- DELETE /api/tasks/:id : Delete task
- GET /api/dashboard : Dashboard metrics

Deployment notes

- Set MONGODB_URI on the backend host before deploying
- Set CLIENT_ORIGIN to the exact deployed frontend URL
- Set VITE_API_URL on Vercel to the deployed backend URL
- If frontend and backend are on different domains, CORS must allow the exact frontend origin
- For Vercel SPA routing, vercel.json rewrites all routes to index.html

Authentication behavior

- On login or signup, the frontend stores the JWT in localStorage under the key: token
- The frontend sends Authorization: Bearer <token> on protected requests
- Protected routes check localStorage so auth persists across refreshes
- Logout clears the stored token
