# FlexiJobs - Student Connect

A full-stack gig discovery and local part-time jobs platform connecting students with local employers.

## Features

- **Home Page** – Hero with headline "Easy way to connect students with local part-time jobs"
- **Authentication** – Register (Student/Employer), Login, simulated Google login
- **Student Dashboard** – Browse jobs, apply with one click, email confirmation
- **Employer Dashboard** – Post jobs, view applicants, manage application status
- **Application Tracking** – Employers see student details (username, email, status)

## Tech Stack

- **Frontend**: React, Vite, Tailwind CSS, React Router, React Hot Toast
- **Backend**: Node.js, Express
- **Database**: SQLite (better-sqlite3)
- **Email**: Nodemailer (Ethereal test account in dev, SMTP in production)

## Quick Start

```bash
# Install all dependencies
npm run install:all

# Start both server and client
npm run dev
```

- **Frontend**: http://localhost:5173
- **Backend API**: http://localhost:5000

## Email Configuration

By default, the app uses [Ethereal](https://ethereal.email) (test SMTP). Emails are sent successfully but viewable in Ethereal's inbox. For production:

Create `server/.env`:

```
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USER=your-email@gmail.com
SMTP_PASS=your-app-password
JWT_SECRET=your-secret-key
```

## Project Structure

```
├── client/          # React frontend
│   ├── src/
│   │   ├── components/
│   │   ├── context/
│   │   └── pages/
│   └── ...
├── server/          # Express backend
│   ├── routes/
│   ├── middleware/
│   └── utils/
└── package.json
```

## Pages

| Page | Route | Access |
|------|-------|--------|
| Home | / | Public |
| Register | /register | Public |
| Login | /login | Public |
| Student Dashboard | /dashboard/student | Students |
| Employer Dashboard | /dashboard/employer | Employers |
| Post Job | /post-job | Employers |
| Applicants | /jobs/:id/applicants | Employers |
