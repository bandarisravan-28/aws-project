# Django Blog — AWS CI/CD

A beginner-friendly Django blog website for learning deployment on Ubuntu EC2 with Nginx, Gunicorn, AWS CodeDeploy, CodeBuild and CodePipeline.

## Website features
- Responsive Bootstrap homepage
- List published blog posts
- Read an individual post
- Create and manage posts through Django Admin
- SQLite database for this learning project

## 1. Run locally (Ubuntu / WSL / macOS)

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
python manage.py migrate
python manage.py createsuperuser
python manage.py runserver
```

Open:
- Website: http://127.0.0.1:8000/
- Admin: http://127.0.0.1:8000/admin/

Sign in to Django Admin and add a few Blog Posts to see them on the homepage.

## 2. Push to GitHub

Create or use the repository `aws-django-blog-cicd`, extract this ZIP, then upload the contents of this folder to the repository root.

## 3. AWS deployment files included

- `buildspec.yml` — CodeBuild install and validation steps
- `appspec.yml` — CodeDeploy deployment instructions
- `deploy/` — EC2 deployment lifecycle scripts

High-level AWS setup:
1. Launch Ubuntu EC2 and attach an IAM instance profile with the permissions required by CodeDeploy.
2. Install the AWS CodeDeploy agent on EC2 and register the instance with a CodeDeploy deployment group.
3. Create a CodeDeploy application using the EC2/On-Premises compute platform and create its deployment group.
4. Create a CodeBuild project connected to this GitHub repository. Use `buildspec.yml`.
5. Create a CodePipeline with GitHub as Source, CodeBuild as Build, and CodeDeploy as Deploy.
6. Configure the EC2 security group to allow HTTP (80) and restricted SSH (22). Do not expose Django's development server port 8000 publicly.

## Important learning-project notes

- The deployment script uses SQLite. SQLite is suitable for a small demo, not a production multi-instance website.
- The demo config currently uses `DJANGO_ALLOWED_HOSTS=*` in the systemd service. For a real deployment, replace `*` with your EC2 DNS name or domain.
- Set a strong `DJANGO_SECRET_KEY` outside source control before production use. Do not commit secrets.
- Add HTTPS, backups, monitoring, and a production database before using this for real users.
