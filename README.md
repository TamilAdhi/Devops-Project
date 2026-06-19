# Containerised Portfolio Site with Automated CI/CD

A simple personal portfolio webpage that is containerised with Docker and
automatically built, tested, and deployed using a Jenkins CI/CD pipeline
triggered by GitHub commits.

## What this project demonstrates

- Writing a **Dockerfile** to containerise a web application
- Building a **Jenkins pipeline** using a `Jenkinsfile` (Pipeline as Code)
- Setting up a **GitHub webhook** to trigger automated builds on every push
- Automating **deployment**: stopping the old container and starting the new one
- Running a basic **health check** after deployment to confirm the app is live

## Architecture

```
Developer pushes code to GitHub
            |
            v
   GitHub webhook fires
            |
            v
   Jenkins pipeline triggered
            |
   +--------+--------+--------+----------+
   |        |        |        |          |
 Checkout  Build   Stop Old  Deploy New  Verify
  code     image   container container  (curl check)
            |
            v
   Docker container running Nginx
   serving index.html on port 8080
```

## Tech stack

| Tool | Purpose |
|------|---------|
| Docker | Containerises the web application |
| Nginx (alpine) | Lightweight web server inside the container |
| Jenkins | CI/CD orchestration — automates build → test → deploy |
| GitHub | Source control + webhook trigger |
| Bash | Shell commands used inside pipeline stages |

## How it works, step by step

1. I push a code change to the `main` branch on GitHub.
2. A GitHub webhook notifies Jenkins that new code is available.
3. Jenkins checks out the latest code automatically.
4. Jenkins runs `docker build` to create a new image from the `Dockerfile`.
5. The old running container (if any) is stopped and removed.
6. A new container is started from the freshly built image, mapped to port 8080.
7. A `curl` health check confirms the site is responding before marking the
   pipeline successful.

## Files in this repo

- `index.html` — the static website being deployed
- `Dockerfile` — instructions to containerise the site using Nginx
- `Jenkinsfile` — the Jenkins pipeline definition (Pipeline as Code)
- `README.md` — this file

## Run it locally

```bash
# Build the Docker image
docker build -t tamiladi-portfolio .

# Run the container
docker run -d -p 8080:80 tamiladi-portfolio

# Visit in browser
http://localhost:8080
```

## What I learned

- How a Dockerfile translates into a running container, layer by layer
- How Jenkins pipelines are defined as code (`Jenkinsfile`) rather than
  clicked together manually in the UI
- How a webhook connects GitHub and Jenkins to fully automate deployment
- Why a health check step matters — catching a broken deployment immediately
  instead of finding out later

## Author

**Tamil Adi**
DevOps Engineer | AWS | CI/CD | Docker | Terraform | Linux
[LinkedIn](https://linkedin.com/in/tamil-adhi-b11291176)
