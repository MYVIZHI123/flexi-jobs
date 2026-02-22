# Deploy FlexiJobs to Vercel — Get Your Live Link

## Quick Start (3 steps)

### 1. Push to GitHub
- Create a new repo at https://github.com/new
- Upload all files from `prj_folder` (or use Git)
- Copy your repo URL (e.g. `https://github.com/yourname/flexijobs`)

### 2. Create Free Database
- Go to **https://neon.tech** → Sign up (free)
- Create project → Copy **connection string**

### 3. Deploy on Vercel
- **Double-click `Deploy to Vercel.url`** (or go to https://vercel.com/new)
- Sign in with GitHub
- Click **Import** next to your repository
- Before deploying, click **Environment Variables**:
  - `DATABASE_URL` = paste your Neon connection string
  - `JWT_SECRET` = type any random text (e.g. `secret123`)
- Click **Deploy**
- Wait ~2 minutes

---

## Your Link

After deployment, Vercel shows: **https://your-project-name.vercel.app**

That is your live website link. Open it in a browser.

---

## If You Need to Add the Database Later
1. Vercel Dashboard → Your Project → **Settings** → **Environment Variables**
2. Add `DATABASE_URL` and `JWT_SECRET`
3. **Deployments** → ⋮ menu → **Redeploy**
