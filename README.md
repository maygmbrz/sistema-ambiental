# sistema-ambiental
# Environmental Conservation Management System (Sistema Ambiental)

A web-based environmental management system developed to register, monitor, and communicate details regarding conservation units. This project was created as an academic activity for the Systems Analysis and Development degree at **Universidade do Vale do Itajaí (UNIVALI)**.

**Video Walkthrough**
Watch a complete demonstration of the application running locally and its main features on YouTube: https://youtu.be/ldZsUH-IgtE

*(Note: Both the application interface and the video walkthrough narration are in Portuguese.)*

## Tech Stack & Architecture
* **Backend:** Python (`app.py`)
* **Database:** SQL (Relational database modeling and queries)
* **Frontend:** HTML5, CSS3, and JavaScript
* **Architecture:** MVC-inspired structure separating dynamic templates (`templates/`) from static assets (`static/`).

## Project Structure
```text
├── app.py                 # Main application logic and routes
├── dados.sql              # Database schema and initial data
├── templates/             # HTML templates (index, comunicar, detalhes)
└── static/                # Static files
    ├── images/            # System images and icons
    ├── style.css          # Custom styling
    └── script.js          # Frontend interactivity
