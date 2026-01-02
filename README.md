# 🚀 Docker Compose Setup: MongoDB + Mongo Express + Backend

This project uses Docker Compose to run a complete backend stack consisting of:

MongoDB (database)

Mongo Express (MongoDB web UI)

Custom Backend Application (Node.js / Express)

It is ideal for local development, learning Docker, and testing MongoDB-based applications.

## 📦 Services Overview

### 1️⃣ MongoDB (mongo)

Official MongoDB image

Runs on port 27017

Uses root authentication

### 2️⃣ Mongo Express (mongo-express)

Web-based MongoDB admin UI

Runs on port 8081

Connects to MongoDB using admin credentials

### 3️⃣ Backend (backend)

Custom backend application

Built using Dockerfile in the root directory

Exposed on port 5050 (mapped to 5051 on host)

## 📂 Project Structure

.
├── docker-compose.yml
├── Dockerfile
├── package.json
├── index.js / app.js
└── README.md


## ▶️ How to Run the Project

1️⃣ Start all services
docker compose up --build
2️⃣ Run in detached mode (optional)
docker compose up -d

## 🌐 Access URLs

Service	URL
Backend API	http://localhost:5051
Mongo Express UI	http://localhost:8081
MongoDB	mongodb://localhost:27017

## 🔐 MongoDB Credentials

Field	Value
Username	admin
Password	qwerty
Auth DB	admin
Database	mydb

## 🛠 Useful Commands

Stop containers
docker compose down
View logs
docker compose logs -f
Remove containers + volumes
docker compose down -v

## 🧠 Notes

MongoDB hostname inside Docker network is mongo, not localhost

Backend should use:

mongodb://admin:qwerty@mongo:27017/mydb?authSource=admin

depends_on ensures MongoDB starts before other services

## ✅ Use Cases

MERN stack backend development

Docker & Docker Compose practice

MongoDB authentication testing

API development with persistent database

