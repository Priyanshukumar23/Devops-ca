<div align="center">

# 🚀 PrepHub — AI-Powered Microservices Platform & CI/CD Pipeline

**An enterprise-grade, AI-driven technical preparation and career platform built on a containerized Microservices Architecture utilizing Docker, Maven, GitHub Actions, and the MERN Stack.**

[![CI/CD Pipeline](https://img.shields.io/badge/CI%2FCD-GitHub%20Actions-2088FF?style=for-the-badge&logo=githubactions&logoColor=white)](./.github/workflows/ci.yml)
[![Docker Compose](https://img.shields.io/badge/Docker%20Compose-Multi--Container-2496ED?style=for-the-badge&logo=docker&logoColor=white)](./docker-compose.yml)
[![Microservices Architecture](https://img.shields.io/badge/Architecture-Microservices-6DB33F?style=for-the-badge&logo=spring&logoColor=white)](#-microservices-architecture--containerization)
[![AI Powered](https://img.shields.io/badge/AI%20Powered-Google%20Gemini-8E75B2?style=for-the-badge&logo=google&logoColor=white)](https://ai.google.dev/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](https://opensource.org/licenses/MIT)

<br />

[![Tech Stack Banner](https://skillicons.dev/icons?i=react,vite,nodejs,express,mongodb,java,maven,docker,githubactions,git,nginx&perline=12)](skillicons.dev)

</div>

---

## 📖 Table of Contents

- [🌟 Project Overview](#-project-overview)
- [🖼️ System Architecture & Visual Diagrams](#-system-architecture--visual-diagrams)
- [✨ Key Features](#-key-features)
- [🏗️ Microservices Architecture & Containerization](#-microservices-architecture--containerization)
- [🔄 CI/CD Automation & DevOps Pipeline](#-cicd-automation--devops-pipeline)
- [🛠️ Comprehensive Tech Stack & Tooling](#-comprehensive-tech-stack--tooling)
- [🚀 Installation & Quick Start](#-installation--quick-start)
  - [Option 1: Quick Start with Docker Compose (Recommended)](#option-1-quick-start-with-docker-compose-recommended)
  - [Option 2: Local Manual Development Setup](#option-2-local-manual-development-setup)
- [📁 Project Structure](#-project-structure)
- [🤝 Contributing](#-contributing)
- [📄 License](#-license)

---

## 🌟 Project Overview

**PrepHub** bridges the gap between modern software engineering and cloud-native DevOps operations. At its core, PrepHub is a comprehensive, AI-powered career platform designed to help developers and students practice coding with real-time AI feedback, prepare for technical interviews, build ATS-friendly resumes, network with peers, and apply for jobs all in one unified ecosystem.

To ensure high availability, scalability, and automated deployments, PrepHub is engineered as a **multi-container microservices application** orchestrated by **Docker Compose**, automated with **GitHub Actions CI/CD workflows**, and integrated with **Maven** build lifecycles.

---

## 🖼️ System Architecture & Visual Diagrams

### 1. PrepHub Microservices & Docker Network Architecture

The application runs as isolated, decoupled containers across a dedicated Docker bridge network (`prephub-network`). Each microservice scales and operates independently:

<div align="center">
  <img src="./images/architecture.svg" alt="PrepHub Microservices Architecture" width="100%" />
</div>

<br />

```mermaid
graph LR
    User([👤 Client / Browser]) -->|HTTP :80| Frontend[🖥️ prephub-frontend<br/>React + Vite + Nginx]
    
    subgraph Docker Bridge Network [prephub-network]
        Frontend -->|REST API :3000| Backend[⚙️ prephub-backend<br/>Node.js + Express API]
        Backend -->|MONGO_URI :27017| DB[(🍃 prephub-mongodb<br/>Official MongoDB Engine)]
        Backend -.->|HTTP :8082| MavenSvc[📦 prephub-pdf-service<br/>Java 11 + Maven Module]
    end
    
    Backend <==>|HTTPS AI API| Gemini([✨ Google Gemini Cloud AI])
    
    classDef container fill:#1e293b,stroke:#38bdf8,stroke-width:2px,color:#fff;
    classDef cloud fill:#581c87,stroke:#c084fc,stroke-width:2px,color:#fff;
    class Frontend,Backend,DB,MavenSvc container;
    class Gemini cloud;
```

---

### 2. Automated CI/CD & DevOps Pipeline Flow

Every code commit goes through a comprehensive, multi-stage automated workflow driven by GitHub Actions and validated across CI environments:

<div align="center">
  <img src="./images/cicd_pipeline.svg" alt="PrepHub CI/CD Pipeline Flow" width="100%" />
</div>

<br />

```mermaid
sequenceDiagram
    autonumber
    actor Dev as 👨‍💻 Developer
    participant Git as 🐙 GitHub Repository
    participant CI as ⚡ GitHub Actions CI
    participant Docker as 🐳 Docker Engine
    participant App as 🚀 Production Containers

    Dev->>Git: Push changes / Open Pull Request
    Git->>CI: Trigger Automated CI Workflow
    Note over CI: Stage 1: Checkout Code
    CI->>CI: Stage 2: Build & Test Node Backend (npm install)
    CI->>CI: Stage 3: Build & Test React Frontend (npm run build)
    CI->>CI: Stage 4: Build Java PDF Module (mvn clean package)
    CI->>Docker: Stage 5: Build Multi-Stage Docker Images (docker compose build)
    Docker-->>CI: Images Compiled Successfully
    CI->>App: Stage 6: Deploy Microservices (docker compose up -d)
    App-->>Dev: 🎉 All 4 Containers Running and Healthy!
```

---

## ✨ Key Features

### 🐳 Enterprise DevOps & Microservices CI/CD
- **Multi-Container Orchestration**: Clean separation of concerns with dedicated containers for Frontend, Backend, Database, and Java Maven modules.
- **Automated CI/CD Pipelines**: End-to-end continuous integration and delivery via GitHub Actions (`.github/workflows/ci.yml`).
- **Zero-Downtime Multi-Stage Builds**: Optimized production builds using Nginx for React asset serving and lightweight Java runtime containers.
- **Persistent Data Storage**: Docker volume mapping (`mongo-data:/data/db`) preserves database state across rebuilds and container restarts.

### 🧠 AI-Powered Coding Practice
- **Real-time Evaluation**: Write code in our integrated web editor and get immediate feedback powered by the **Google Gemini AI API (`@google/generative-ai`)**.
- **Smart Analytics**: AI checks for syntax errors, logical bugs, and suggests time/space complexity optimizations (`O(N)` vs `O(N^2)`).
- **Ideal Solutions**: Get optimal solutions and step-by-step logical explanations generated by AI when stuck.

### 👔 Interactive Interview Prep
- **Dynamic Questions**: AI generates role-specific technical interview questions based on your target position and difficulty preference.
- **Answer Evaluation**: Submit your responses and receive actionable feedback alongside ideal reference answers from our AI interviewer.

### 📄 ATS-Friendly Resume Builder
- **Dynamic Templates**: Create structured, professional resumes tailored for modern Applicant Tracking Systems (ATS).
- **Real-time Preview**: See your resume take shape dynamically as you type.
- **Document Management**: Upload and manage CV files seamlessly handled via `multer` and our PDF service.

### 🏢 Job Portal & ATS Tracking
- **Job Listings**: Explore curated job openings posted by verified recruiters and system administrators.
- **One-Click Apply**: Submit your profile and generated resume directly to active opportunities.
- **Status Tracking**: Live application status updates (`Pending`, `Accepted`, `Rejected`).
- **Admin Dashboard**: Dedicated portal for recruiters to review applicants, download CVs, and transition pipeline stages.

### 🌐 ConnectHub (Social Networking)
- **Professional Feed**: Share articles, technical milestones, and career achievements.
- **Interactive Engagement**: Like, comment, and engage with posts across the developer community.
- **Network Expansion**: Connect with peers and explore verified developer profiles.

### 🔐 User Management & Role-Based Security
- **Authentication & Authorization**: Secure login and registration flows with encrypted credentials.
- **Role Differentiation**: Distinct privileges between standard `Developers` and `Admins/Recruiters`.
- **Profile Customization**: Comprehensive management of bio, educational background, and professional roles.

---

## 🏗️ Microservices Architecture & Containerization

PrepHub is decomposed into **four specialized microservices** running inside Docker containers defined in `docker-compose.yml`:

| Microservice Container | Host / Container Port | Technology Stack | Role & Responsibility in Ecosystem |
| :--- | :---: | :--- | :--- |
| **`prephub-frontend`** | `80 : 80` | **React.js, Vite, Nginx** | Presentation layer serving single-page application UI using optimized multi-stage static build. |
| **`prephub-backend`** | `3000 : 3000` | **Node.js, Express.js** | Core API gateway handling REST routes, MongoDB transactions, file uploads, and Gemini AI queries. |
| **`prephub-mongodb`** | `27017 : 27017` | **Official MongoDB Image** | Persistent document database utilizing Docker volume (`mongo-data`) for data reliability. |
| **`prephub-pdf-service`**| `8082 : 8080` | **Java 11, Maven** | Standalone microservice demonstrating build automation and document processing lifecycles. |

### Docker Compose Highlights (`docker-compose.yml`)
- **Bridge Network**: All containers reside within the isolated `prephub-network`, enabling internal DNS discovery (e.g., `mongodb://db:27017/prephub`).
- **Order of Operations**: `depends_on` rules ensure the `db` container initializes fully before the `backend` server starts, preventing connection drops.
- **Security & Secrets**: `.dockerignore` files prevent local `.env` secrets from leaking into built container layers.

---

## 🔄 CI/CD Automation & DevOps Pipeline

PrepHub implements a complete, industrial-grade continuous integration and continuous delivery methodology powered by GitHub Actions:

### GitHub Actions CI/CD Pipeline (`.github/workflows/ci.yml`)
Our automated pipeline runs checks and build simulations on every pull request and commit targeting `main`:
1. **`Checkout Stage`**: Fetches the latest revision from the version control repository.
2. **`Build & Test Backend`**: Sets up Node.js 18 and executes `npm install` inside the `server/` module to validate dependencies and ensure API checks pass.
3. **`Build & Test Frontend`**: Installs frontend dependencies and compiles production-ready bundles (`npm run build`) via Vite.
4. **`Build Maven Service`**: Sets up JDK 11 and invokes the Maven compiler (`mvn -B package`) to generate executable JAR artifacts.
5. **`Build Docker Images`**: Executes `docker compose build` across all microservices, verifying Dockerfile layers and dependency caching.
6. **`Deploy Containers`**: Deploys the multi-container stack (`docker compose up -d`) with health monitoring.

---

## 🛠️ Comprehensive Tech Stack & Tooling

| Category | Badges & Technologies | Description & Purpose |
| :--- | :--- | :--- |
| **DevOps & CI/CD** | [![Docker](https://img.shields.io/badge/Docker-2496ED?style=flat&logo=docker&logoColor=white)](https://docker.com) [![GitHub Actions](https://img.shields.io/badge/GitHub%20Actions-2088FF?style=flat&logo=githubactions&logoColor=white)](https://github.com/features/actions) | Multi-container orchestration, automated CI/CD pipelines, and cloud workflows. |
| **IaC & Automation** | [![Terraform](https://img.shields.io/badge/Terraform-844FBA?style=flat&logo=terraform&logoColor=white)](https://terraform.io) [![Ansible](https://img.shields.io/badge/Ansible-EE0000?style=flat&logo=ansible&logoColor=white)](https://ansible.com) | Declarative local container infrastructure provisioning and automated post-deployment health audits. |
| **Observability & Monitoring** | [![Nagios](https://img.shields.io/badge/Nagios-000000?style=flat&logo=nagios&logoColor=white)](https://nagios.org) | Containerized real-time health checks, service probing, and alerts for all microservices. |
| **Build Tools** | [![Maven](https://img.shields.io/badge/Apache%20Maven-C71A36?style=flat&logo=apachemaven&logoColor=white)](https://maven.apache.org/) [![Vite](https://img.shields.io/badge/Vite-646CFF?style=flat&logo=vite&logoColor=white)](https://vitejs.dev/) [![npm](https://img.shields.io/badge/npm-CB3837?style=flat&logo=npm&logoColor=white)](https://npmjs.com) | Java lifecycle packaging (`pom.xml`), blazing-fast React bundling, and Node dependency management. |
| **Frontend UI** | [![React](https://img.shields.io/badge/React-20232A?style=flat&logo=react&logoColor=61DAFB)](https://reactjs.org/) [![Tailwind CSS](https://img.shields.io/badge/Tailwind_CSS-38B2AC?style=flat&logo=tailwind-css&logoColor=white)](https://tailwindcss.com) [![Nginx](https://img.shields.io/badge/Nginx-009639?style=flat&logo=nginx&logoColor=white)](https://nginx.org/) | Responsive web interfaces, glassmorphic design tokens, and high-performance reverse proxying. |
| **Backend API** | [![Node.js](https://img.shields.io/badge/Node.js-339933?style=flat&logo=nodedotjs&logoColor=white)](https://nodejs.org/) [![Express.js](https://img.shields.io/badge/Express.js-000000?style=flat&logo=express&logoColor=white)](https://expressjs.com/) [![Java](https://img.shields.io/badge/Java%2011-ED8B00?style=flat&logo=openjdk&logoColor=white)](https://java.com) | RESTful API backend handling authentication, business logic, file processing, and microservice APIs. |
| **Database & Storage** | [![MongoDB](https://img.shields.io/badge/MongoDB-4EA94B?style=flat&logo=mongodb&logoColor=white)](https://mongodb.com) [![Mongoose](https://img.shields.io/badge/Mongoose-880000?style=flat&logo=mongoose&logoColor=white)](https://mongoosejs.com/) [![Multer](https://img.shields.io/badge/Multer-FF6C37?style=flat&logo=files&logoColor=white)](https://github.com/expressjs/multer) | Document-oriented database with persistent Docker volumes (`mongo-data`) and multipart file uploads. |
| **Artificial Intelligence**| [![Google Gemini AI](https://img.shields.io/badge/Google%20Gemini-8E75B2?style=flat&logo=google&logoColor=white)](https://ai.google.dev/) | Cloud AI API powering real-time code reviews, complexity checks, and dynamic interview simulations. |

---

## 🚀 Installation & Quick Start

### Prerequisites
Ensure you have the following installed on your host system:
- **Docker & Docker Compose** (v2.0+) — *Required for microservice deployment*
- **Node.js** (v16+) & **npm** — *For local development without Docker*
- **Java JDK 11+** & **Apache Maven** — *For building the Java microservice locally*
- **Google Gemini API Key** — *Required for AI evaluation features*

### Option 1: Infrastructure as Code with Terraform & Nagios (Recommended)

This provisions the complete containerized stack (Frontend, Backend, MongoDB, PDF Service, and Nagios Observability) declaratively using **Terraform**:

#### 1. Stop any previously running Compose containers
```bash
docker compose down
```

#### 2. Provision Infrastructure with Terraform
```bash
cd terraform
terraform init
terraform apply -auto-approve
```

#### 3. Access Live Endpoints
- **Frontend App**: `http://localhost:80`
- **Backend API**: `http://localhost:3000`
- **PDF Maven Service**: `http://localhost:8082`
- **Nagios Observability Dashboard**: `http://localhost:8085/nagios`
  - **Username**: `nagiosadmin`
  - **Password**: `nagiosadmin`

---

### Option 2: Automated Health Audit with Ansible

Once the infrastructure is up, run the Ansible post-deployment verification suite to test all endpoints and service health:

**Via Docker (Zero-Install on Windows):**
```bash
docker run --rm --network host -v ${PWD}:/work -w /work/ansible cytopia/ansible ansible-playbook playbook.yml
```

**Via WSL2 / Linux:**
```bash
cd ansible
ansible-playbook playbook.yml
```

---

### Option 3: Quick Start with Docker Compose

This single command builds and launches the core microservices automatically (`Frontend`, `Backend`, `MongoDB`, and `PDF Maven Service`):

#### 1. Launch Microservices via Docker Compose
```bash
docker compose up --build -d
```

Verify that all containers are healthy:
```bash
docker ps
```
You should see all 4 services active (`prephub-frontend` on port `80`, `prephub-backend` on port `3000`, `prephub-mongodb` on port `27017`, and `prephub-pdf-service` on port `8082`).

---

### Option 4: Local Manual Development Setup

If you prefer running components directly without containerization:

#### 1. Install Dependencies
```bash
# Install Backend Dependencies
npm install

# Install Frontend Dependencies
cd client
npm install
cd ..

# Build Maven Service
cd pdf-maven-service
mvn clean package
cd ..
```

#### 2. Start Servers in Separate Terminals

**Terminal 1 (Backend API Server):**
```bash
node server.js
```

**Terminal 2 (React Frontend Dev Server):**
```bash
cd client
npm run dev
```

**Terminal 3 (Java Maven Service — Optional):**
```bash
cd pdf-maven-service
java -jar target/demo-maven-service-1.0-SNAPSHOT.jar
```

- **Frontend App**: Open `http://localhost:5173` (Vite) or `http://localhost:80` (Docker)
- **Backend API**: Running on `http://localhost:3000`
- **PDF Maven Service**: Running on `http://localhost:8082`

---

## 📁 Project Structure

```
PrepHub/
├── .github/
│   └── workflows/          # GitHub Actions CI Automation workflows
├── ansible/                # Ansible Playbooks & Post-Deployment Audit
│   ├── ansible.cfg         # Ansible configuration settings
│   ├── inventory.ini       # Local service endpoints inventory
│   └── playbook.yml        # Service validation and health check suite
├── client/                 # React Frontend Microservice (Vite + Nginx)
│   ├── public/             # Static UI assets & CSS files
│   ├── src/
│   │   ├── components/     # Reusable React components
│   │   ├── pages/          # Dashboard, Solve, Network, Resume Maker, etc.
│   │   ├── data/           # Mock data and system constants
│   │   ├── App.jsx         # Main application routing
│   │   └── main.jsx        # React entry point
│   ├── Dockerfile          # Multi-stage Docker build for Nginx/React
│   └── package.json        # Frontend dependencies
├── images/                 # Architectural SVG & Pipeline diagrams
│   ├── architecture.svg    # Microservices & Docker bridge network diagram
│   └── cicd_pipeline.svg   # GitHub Actions DevOps pipeline flow
├── nagios/                 # Nagios Core Observability & Monitoring
│   ├── conf.d/             # Microservice host and port check definitions
│   └── Dockerfile          # Custom Nagios image registering prephub checks
├── pdf-maven-service/      # Java 11 Maven Microservice
│   ├── src/                # Java source files and unit tests
│   ├── Dockerfile          # Standalone container setup for Java runtime
│   └── pom.xml             # Maven Project Object Model & dependencies
├── server/                 # Express Backend Microservice (API & AI Gateway)
│   ├── Dockerfile          # Node.js backend container definition
│   └── package.json        # Backend dependencies
├── terraform/              # Terraform Infrastructure as Code (IaC)
│   ├── main.tf             # Docker provider, container and network definitions
│   ├── outputs.tf          # Live service endpoints & URLs
│   └── variables.tf        # Configurable ports and parameters
├── uploads/                # Persistent directory for uploaded CVs and documents
├── .env                    # Environment variables & API Keys
├── .gitignore              # Git exclusions (.env, node_modules, target, .terraform)
├── docker-compose.yml      # Multi-container Microservice orchestration
├── Project_Report.md       # Comprehensive system architecture & DevOps documentation
├── README.md               # Project documentation (this file)
└── server.js               # Express API entry point & routes
```

---

## 🤝 Contributing

Contributions, bug reports, and architectural proposals are warmly welcomed!

1. **Fork** the project repository.
2. Create your feature branch (`git checkout -b feature/AmazingFeature`).
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`).
4. Ensure all builds pass locally (`docker compose build` & `mvn test`).
5. Push to the branch (`git push origin feature/AmazingFeature`).
6. Open a **Pull Request** for review.

---

## 📄 License

This project is open-source and licensed under the **MIT License**.

<div align="center">
  <br />
  <b>Happy Coding, Building, and Automated Deploying! 🚀🐳⚡</b>
</div>