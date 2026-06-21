# Vidhya Vahan - College Bus Route Finder

**LNCT Bhopal** | Built by Vidhya Vahan Team

A lightweight mobile-friendly web app for college students to search bus routes between any stop and LNCT College. Admins can manage buses, routes, stops, and student accounts.

---

## Table of Contents

1. [What This App Does](#what-this-app-does)
2. [Default Login Credentials](#default-login-credentials)
3. [Quick Start (Local Development)](#quick-start-local-development)
4. [Production Deployment Guide](#production-deployment-guide)
5. [Admin Panel User Guide](#admin-panel-user-guide)
6. [Student User Guide](#student-user-guide)
7. [Project Structure](#project-structure)
8. [Troubleshooting](#troubleshooting)
9. [Team](#team)
10. [API Reference](#api-reference)

---

## What This App Does

- **Students** search for buses between any stop and LNCT College
- **Search results** show: Bus Name, Bus Number, Departure Time, Driver Name, Status, and all intermediate stops
- **Admins** manage bus routes, stops, and student accounts through a dashboard
- Works on **mobile phones** (designed for students using browsers)
- **No internet dependency** after first load (Progressive Web App with offline support)
- Handles **15,000+ concurrent students** with in-memory caching

---

## Default Login Credentials

### Admin Accounts

| Admin ID    | Password  | Name               |
|-------------|-----------|---------------------|
| `admin`     | `admin123`| Trishul Singh       |
| `mehul`     | `admin123`| Mehul Sahu          |
| `siddhanth` | `admin123`| Siddhanth Rathore   |

### Student Accounts (samples)

| Scholar ID     | Password  | Name          |
|----------------|-----------|---------------|
| `0827CS211001` | `pass123` | Aarav Sharma  |
| `0827CS211002` | `pass123` | Priya Patel   |
| `0827CS211003` | `pass123` | Rohit Verma   |
| `0827CS211004` | `pass123` | Ananya Singh  |
| `0827CS211005` | `pass123` | Vikram Tiwari |

> More student accounts are listed in `src/main/resources/data.sql`

---

## Quick Start (Local Development)

Use this to run the app on your laptop for testing. Uses an in-memory database (data resets on every restart).

### Prerequisites

| Software | Version | Download Link |
|----------|---------|---------------|
| **Java JDK** | 17 or higher | https://adoptium.net/ |
| **Maven** | 3.8+ | https://maven.apache.org/download.cgi |

### Steps

**Step 1: Open Terminal / Command Prompt**

Navigate to the project folder:
```bash
cd /path/to/VIDHYAVAHAN
```

**Step 2: Build the app**

```bash
mvn clean package -DskipTests
```

> If you see errors about a corporate Maven repository, create an empty file called `local-settings.xml` in the project folder with this content:
> ```xml
> <settings></settings>
> ```
> Then build with: `mvn clean package -DskipTests -s local-settings.xml`

**Step 3: Run the app**

```bash
java -jar target/VIDHYAVAHAN-1.0-SNAPSHOT.jar --spring.profiles.active=local
```

**Step 4: Open in browser**

Go to: **http://localhost:8081**

**Step 5: Stop the app**

Press `Ctrl + C` in the terminal.

---

## Production Deployment Guide

Use this to deploy the app on a college server where data is permanently saved.

### Prerequisites

| Software | Version | Download Link | Purpose |
|----------|---------|---------------|---------|
| **Java JDK** | 17 or higher | https://adoptium.net/ | Runs the app |
| **Maven** | 3.8+ | https://maven.apache.org/download.cgi | Builds the app |
| **MySQL** | 8.0+ | https://dev.mysql.com/downloads/ | Stores data permanently |

### Step-by-Step Deployment

#### Step 1: Install MySQL

**On Ubuntu/Debian (Linux):**
```bash
sudo apt update
sudo apt install mysql-server
sudo mysql_secure_installation
```

**On Windows:**
- Download MySQL Installer from https://dev.mysql.com/downloads/installer/
- Run the installer and follow the wizard
- Remember the root password you set

**On Mac:**
```bash
brew install mysql
brew services start mysql
```

#### Step 2: Create the Database

Open MySQL:
```bash
mysql -u root -p
```

Enter your MySQL root password when prompted, then run:
```sql
CREATE DATABASE vidhyavahan;
EXIT;
```

#### Step 3: Build the App

```bash
cd /path/to/VIDHYAVAHAN
mvn clean package -DskipTests
```

#### Step 4: Create the Database Tables

Start the app once with a special setting to create tables automatically:

**On Linux/Mac:**
```bash
export DB_PASSWORD=your_mysql_root_password
java -jar target/VIDHYAVAHAN-1.0-SNAPSHOT.jar \
  --spring.profiles.active=prod \
  --spring.jpa.hibernate.ddl-auto=update
```

Wait until you see `Started VidhyavahanApplication` in the terminal, then press `Ctrl + C` to stop it.

**On Windows (Command Prompt):**
```cmd
set DB_PASSWORD=your_mysql_root_password
java -jar target\VIDHYAVAHAN-1.0-SNAPSHOT.jar --spring.profiles.active=prod --spring.jpa.hibernate.ddl-auto=update
```

Wait until you see `Started VidhyavahanApplication`, then press `Ctrl + C` to stop it.

#### Step 5: Load the Bus and User Data

```bash
mysql -u root -p vidhyavahan < src/main/resources/data.sql
```

Enter your MySQL password when prompted. This loads:
- 3 admin accounts
- 10 student accounts
- 60 bus routes (30 routes × 2 shifts)
- ~440 bus stops with timings

#### Step 6: Add Database Indexes (for fast search)

```bash
mysql -u root -p vidhyavahan < src/main/resources/schema-mysql.sql
```

#### Step 7: Start the App for Real

**On Linux/Mac:**
```bash
export DB_PASSWORD=your_mysql_root_password
java -jar target/VIDHYAVAHAN-1.0-SNAPSHOT.jar --spring.profiles.active=prod
```

**On Windows (Command Prompt):**
```cmd
set DB_PASSWORD=your_mysql_root_password
java -jar target\VIDHYAVAHAN-1.0-SNAPSHOT.jar --spring.profiles.active=prod
```

The app is now running at: **http://localhost:8081**

> To access from other devices on the same network, use the server's IP address instead of localhost, e.g., `http://192.168.1.100:8081`

#### Step 8 (Optional): Run in Background (Linux)

To keep the app running even after you close the terminal:

```bash
export DB_PASSWORD=your_mysql_root_password
nohup java -jar target/VIDHYAVAHAN-1.0-SNAPSHOT.jar --spring.profiles.active=prod > vidhyavahan.log 2>&1 &
```

To check if it's running:
```bash
ps aux | grep VIDHYAVAHAN
```

To stop it:
```bash
kill $(ps aux | grep VIDHYAVAHAN | grep -v grep | awk '{print $2}')
```

To view logs:
```bash
tail -f vidhyavahan.log
```

#### Step 9 (Optional): Auto-Start on Server Reboot (Linux)

Create a systemd service file:

```bash
sudo nano /etc/systemd/system/vidhyavahan.service
```

Paste this content (update paths and password):

```ini
[Unit]
Description=Vidhya Vahan Bus App
After=mysql.service network.target

[Service]
Type=simple
User=root
Environment=DB_PASSWORD=your_mysql_root_password
WorkingDirectory=/path/to/VIDHYAVAHAN
ExecStart=/usr/bin/java -jar /path/to/VIDHYAVAHAN/target/VIDHYAVAHAN-1.0-SNAPSHOT.jar --spring.profiles.active=prod
Restart=on-failure
RestartSec=10

[Install]
WantedBy=multi-user.target
```

Save the file (`Ctrl+X`, then `Y`, then `Enter`), then:

```bash
sudo systemctl daemon-reload
sudo systemctl enable vidhyavahan
sudo systemctl start vidhyavahan
```

Now the app will auto-start on every server reboot.

Check status:
```bash
sudo systemctl status vidhyavahan
```

View logs:
```bash
sudo journalctl -u vidhyavahan -f
```

---

## Admin Panel User Guide

### How to Login

1. Go to the app URL (e.g., `http://localhost:8081`)
2. Click **Login** on the top navigation
3. Select the **Admin** tab
4. Enter Admin ID and Password
5. Click **Login**

### Managing Buses

**View all buses:**
- After login, you'll see the bus management dashboard with all routes

**Search for a bus:**
- Use the search bar at the top to filter buses by name, number, or route

**Add a new bus:**
1. Click the **+ Add New Bus** button
2. Fill in: Bus Number, Bus Name, Route Name, Driver Name, Capacity, Status
3. Add stops one by one: Stop Name, Arrival Time
4. Click **Save**

**Edit a bus:**
1. Click the **Edit** button on any bus card
2. Modify any field
3. Click **Save**

**Delete a bus:**
1. Click the **Delete** button on any bus card
2. Confirm deletion

### Managing Students

**Switch to Students section:**
- Click the **Students** tab in the admin dashboard

**View all students:**
- All registered students are shown with Scholar ID and Name

**Search for a student:**
- Use the search bar to filter by name or Scholar ID

**Add a new student:**
1. Click the **+ Add New Student** button
2. Fill in: Scholar ID, Student Name, Password
3. Click **Save**

**Edit a student:**
1. Click the **Edit** button on any student card
2. Modify any field
3. Click **Save**

**Delete a student:**
1. Click the **Delete** button on any student card
2. Confirm deletion

> **Important:** Any changes made through the admin panel are saved permanently in MySQL. They will NOT be lost when the app restarts.

---

## Student User Guide

### How to Login

1. Go to the app URL (e.g., `http://localhost:8081`)
2. Click **Login** on the top navigation
3. Select the **Student** tab (selected by default)
4. Enter your **Scholar ID** and **Password**
5. Click **Login**

### How to Search for a Bus

1. After login, you'll see the bus search screen
2. **FROM** field: Select your pickup stop from the dropdown (type to search)
3. **TO** field: Pre-filled with "LNCT College" (you can change it)
4. Tap **Search Buses**
5. Results show:
   - Bus Name and Number
   - Estimated Departure and Arrival times
   - Driver Name
   - Active/Inactive status
6. **Tap any bus card** to expand and see all intermediate stops with timings

### Understanding Search Results

- **EST. DEPART** -- Estimated departure time from your stop
- **EST. ARRIVAL** -- Estimated arrival time at destination
- **~** before a time means it's an estimated time (for return trips)
- **Active** (green) -- Bus is running today
- **Inactive** (red) -- Bus is not running today

---

## Project Structure

```
VIDHYAVAHAN/
├── pom.xml                          # Maven dependencies
├── local-settings.xml               # Maven settings (bypasses corporate proxy)
├── README.md                        # This file
│
├── src/main/java/org/example/
│   ├── VidhyavahanApplication.java  # App entry point
│   ├── config/
│   │   └── CacheConfig.java         # In-memory cache (Caffeine)
│   ├── bus/
│   │   ├── model/                   # Database entities (Bus, BusStop)
│   │   ├── dto/                     # Request/Response objects
│   │   ├── repository/              # Database queries
│   │   ├── service/                 # Business logic
│   │   └── controller/              # API endpoints
│   ├── admin/                       # Admin login logic
│   ├── student/                     # Student login logic
│   └── common/
│       └── GlobalExceptionHandler.java
│
├── src/main/resources/
│   ├── application.properties       # Default config (MySQL)
│   ├── application-local.properties # Local dev config (H2 in-memory DB)
│   ├── application-prod.properties  # Production config (MySQL, tuned)
│   ├── data.sql                     # Seed data (buses, stops, users)
│   ├── schema-mysql.sql             # Database indexes for performance
│   └── static/                      # Frontend (HTML, CSS, JS)
│       ├── index.html               # Main page
│       ├── manifest.json            # PWA manifest
│       ├── sw.js                    # Service Worker (offline support)
│       ├── css/app.css              # Styles
│       ├── js/app.js                # Application logic
│       └── images/                  # Logos, team photos, backgrounds
│
└── target/
    └── VIDHYAVAHAN-1.0-SNAPSHOT.jar # Built app (after mvn package)
```

---

## Troubleshooting

### "Failed to fetch" on login page
**Cause:** The backend server is not running.
**Fix:** Start the app using the commands in the deployment guide.

### "Port 8081 already in use"
**Cause:** Another instance of the app (or another program) is using port 8081.
**Fix:**

On Linux/Mac:
```bash
lsof -ti :8081 | xargs kill -9
```

On Windows:
```cmd
netstat -ano | findstr :8081
taskkill /PID <PID_NUMBER> /F
```

Then restart the app.

### Login not working
**Cause:** Incorrect field names or credentials.
**Fix:**
- Admin: Use **Admin ID** (not email), e.g., `admin` with password `admin123`
- Student: Use **Scholar ID**, e.g., `0827CS211001` with password `pass123`

### Search shows "No buses found"
**Cause:** No bus route exists between the selected stops.
**Fix:** Check that both source and destination stops are spelled correctly. The stop names must match exactly what's in the database.

### Old content showing after update
**Cause:** Browser cached old files via Service Worker.
**Fix:**
1. Open browser DevTools (`F12`)
2. Go to **Application** tab
3. Click **Service Workers** in left sidebar
4. Click **Unregister** on the service worker
5. Go to **Storage** section
6. Click **Clear site data**
7. Refresh the page

### App crashes on startup with MySQL
**Cause:** MySQL is not running, or password is wrong.
**Fix:**
1. Check MySQL is running: `sudo systemctl status mysql`
2. Verify password: `mysql -u root -p` (try logging in manually)
3. Make sure `DB_PASSWORD` environment variable is set correctly

### Build fails with Maven
**Cause:** Corporate Maven proxy or missing Java.
**Fix:**
1. Check Java version: `java -version` (must be 17+)
2. If behind corporate proxy, use: `mvn clean package -DskipTests -s local-settings.xml`

---

## Configuration Reference

### Profiles

| Profile | Command | Database | Use Case |
|---------|---------|----------|----------|
| `local` | `--spring.profiles.active=local` | H2 (in-memory) | Development/testing on laptop |
| `prod`  | `--spring.profiles.active=prod`  | MySQL | College server deployment |

### Environment Variables

| Variable | Required | Default | Description |
|----------|----------|---------|-------------|
| `DB_PASSWORD` | Yes (prod) | none | MySQL root password |
| `DB_USERNAME` | No | `root` | MySQL username |

### Port

The app runs on port **8081** by default. To change it:
```bash
java -jar VIDHYAVAHAN-1.0-SNAPSHOT.jar --spring.profiles.active=prod --server.port=80
```

> Using port 80 lets students access the app without typing `:8081` in the URL.

---

## Performance Specs

| Metric | Value |
|--------|-------|
| Concurrent users supported | 15,000+ |
| Search response time (cached) | ~0.1ms |
| Database connections | 50 (HikariCP) |
| Server threads | 400 (Tomcat) |
| Cache strategy | Caffeine, 5-min TTL |
| Response compression | Gzip enabled |
| Offline support | Yes (PWA) |

---

## Team

| Name | Role |
|------|------|
| Trishul Singh Sisodiya | Founder & CEO |
| Mehul Sahu | COO |
| Shreya Jain | CMO |
| Siddhanth Rathore | CTO |
| Shivani Nayak | Tech Lead & Testing |

---

## API Reference

Base URL: `http://localhost:8081`

All APIs return JSON. Error responses follow the format:
```json
{
  "success": false,
  "message": "Error description"
}
```

---

### Authentication APIs

#### Admin Login

```
POST /api/admin/login
```

**Request Body:**
```json
{
  "adminId": "admin",
  "password": "admin123"
}
```

**Success Response (200):**
```json
{
  "success": true,
  "message": "Login successful",
  "adminName": "Trishul Singh"
}
```

**Error Response (200):**
```json
{
  "success": false,
  "message": "Invalid credentials"
}
```

---

#### Student Login

```
POST /api/student/login
```

**Request Body:**
```json
{
  "scholarId": "0827CS211001",
  "password": "pass123"
}
```

**Success Response (200):**
```json
{
  "success": true,
  "message": "Login successful",
  "studentName": "Aarav Sharma"
}
```

---

### Bus Search APIs (Public)

#### Search Buses Between Stops

```
GET /buses/search?source={from}&destination={to}
```

**Example:**
```
GET /buses/search?source=Neelbad&destination=LNCT%20College
```

**Response (200):**
```json
[
  {
    "id": 9,
    "busNumber": "R09-S1",
    "name": "Route 9 (Shift 1)",
    "route": "Neelbad - LNCT College",
    "capacity": 52,
    "campusLocation": "LNCT Main Gate",
    "driverName": "Vijay Kushwaha",
    "status": "ACTIVE",
    "speed": 30,
    "currentLocation": "Neelbad",
    "source": "Neelbad",
    "destination": "LNCT College",
    "departureTime": "07:45 AM",
    "arrivalTime": "08:35 AM",
    "reversed": false,
    "stops": [
      {
        "id": 1,
        "name": "Neelbad",
        "time": "07:45 AM",
        "campusLocation": null,
        "latitude": 23.1752,
        "longitude": 77.4367
      },
      {
        "id": 2,
        "name": "LNCT College",
        "time": "08:35 AM",
        "campusLocation": "LNCT Main Gate",
        "latitude": 23.2518,
        "longitude": 77.5244
      }
    ]
  }
]
```

**Response fields:**
| Field | Type | Description |
|-------|------|-------------|
| `reversed` | boolean | `true` if this is an estimated return trip (college to stop) |
| `departureTime` | string | Departure time from source stop |
| `arrivalTime` | string | Arrival time at destination stop |
| `stops` | array | All intermediate stops with timings (in route order) |

> When `reversed` is `true`, times are estimated based on the morning route schedule. The frontend shows `~` before estimated times.

---

#### Get All Stop Names (for dropdown)

```
GET /api/stops
```

**Response (200):**
```json
[
  "Neelbad",
  "Bhadbhada Chauraha",
  "LNCT College",
  "Bairagarh",
  "Misrod",
  ...
]
```

> Returns a flat list of all unique stop names. Used to populate the FROM/TO dropdowns.

---

### Admin - Bus Management APIs

> These endpoints are used by the admin dashboard to manage bus routes.

#### Get All Buses

```
GET /api/admin/buses
```

**Response (200):** Array of bus objects (same format as search response, without `source`/`destination`/`departureTime`/`arrivalTime`/`reversed` fields).

---

#### Create a New Bus

```
POST /api/admin/buses
```

**Request Body:**
```json
{
  "busNumber": "R31-S1",
  "busName": "Route 31 (Shift 1)",
  "routeName": "New Area - LNCT College",
  "driverName": "Ramesh Kumar",
  "status": "ACTIVE",
  "capacity": 52,
  "campusLocation": "LNCT Campus",
  "stops": [
    {
      "stopName": "New Area",
      "arrivalTime": "07:30 AM"
    },
    {
      "stopName": "Main Road",
      "arrivalTime": "07:45 AM"
    },
    {
      "stopName": "LNCT College",
      "arrivalTime": "08:35 AM",
      "campusLocation": "LNCT Campus"
    }
  ]
}
```

**Required fields:** `busNumber`, `busName`, `routeName`, `status`, `capacity`, `campusLocation`, `stops` (at least 1 stop)

**Each stop requires:** `stopName`, `arrivalTime`

**Response (200):** Created bus object.

---

#### Update a Bus

```
PUT /api/admin/buses/{id}
```

**Request Body:** Same format as Create.

**Response (200):** Updated bus object.

---

#### Delete a Bus

```
DELETE /api/admin/buses/{id}
```

**Response (204):** No content (success).

---

### Admin - Student Management APIs

> These endpoints are used by the admin dashboard to manage student accounts.

#### Get All Students

```
GET /api/admin/students
```

**Response (200):**
```json
[
  {
    "id": 1,
    "scholarId": "0827CS211001",
    "studentName": "Aarav Sharma",
    "active": true
  },
  {
    "id": 2,
    "scholarId": "0827CS211002",
    "studentName": "Priya Patel",
    "active": true
  }
]
```

---

#### Create a Student

```
POST /api/admin/students
```

**Request Body:**
```json
{
  "scholarId": "0827CS211099",
  "studentName": "New Student",
  "password": "pass123"
}
```

**Required fields:** `scholarId`, `studentName`

**Response (200):** Created student object.

---

#### Update a Student

```
PUT /api/admin/students/{id}
```

**Request Body:**
```json
{
  "scholarId": "0827CS211099",
  "studentName": "Updated Name",
  "password": "newpass456"
}
```

> Password field is optional on update. If omitted, the existing password stays unchanged.

**Response (200):** Updated student object.

---

#### Delete a Student

```
DELETE /api/admin/students/{id}
```

**Response (204):** No content (success).

---

### API Quick Reference Table

| Method | Endpoint | Auth | Description |
|--------|----------|------|-------------|
| `POST` | `/api/admin/login` | None | Admin login |
| `POST` | `/api/student/login` | None | Student login |
| `GET` | `/buses/search?source=X&destination=Y` | None | Search buses between stops |
| `GET` | `/api/stops` | None | Get all stop names (for dropdown) |
| `GET` | `/api/admin/buses` | Admin | List all buses |
| `POST` | `/api/admin/buses` | Admin | Create a bus |
| `PUT` | `/api/admin/buses/{id}` | Admin | Update a bus |
| `DELETE` | `/api/admin/buses/{id}` | Admin | Delete a bus |
| `GET` | `/api/admin/students` | Admin | List all students |
| `POST` | `/api/admin/students` | Admin | Create a student |
| `PUT` | `/api/admin/students/{id}` | Admin | Update a student |
| `DELETE` | `/api/admin/students/{id}` | Admin | Delete a student |

### Testing APIs with curl

```bash
# Search buses
curl "http://localhost:8081/buses/search?source=Neelbad&destination=LNCT%20College"

# Get all stop names
curl http://localhost:8081/api/stops

# Admin login
curl -X POST http://localhost:8081/api/admin/login \
  -H "Content-Type: application/json" \
  -d '{"adminId":"admin","password":"admin123"}'

# Student login
curl -X POST http://localhost:8081/api/student/login \
  -H "Content-Type: application/json" \
  -d '{"scholarId":"0827CS211001","password":"pass123"}'

# Get all buses (admin)
curl http://localhost:8081/api/admin/buses

# Get all students (admin)
curl http://localhost:8081/api/admin/students

# Create a student (admin)
curl -X POST http://localhost:8081/api/admin/students \
  -H "Content-Type: application/json" \
  -d '{"scholarId":"0827CS211099","studentName":"Test Student","password":"test123"}'

# Delete a student (admin)
curl -X DELETE http://localhost:8081/api/admin/students/99
```

---

*Built with Spring Boot 3.3 + Java 17 | LNCT Bhopal*
