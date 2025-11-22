# Hospital Appointment Management System (HRYS)

A robust, API-only Hospital Appointment Management System built with Ruby on Rails 8. This system facilitates patient appointment booking, doctor availability management, and administrative reporting.

## 🚀 Features

- **API-Only Architecture**: Built for speed and scalability using Rails 8 API mode.
- **Authentication**: Secure JWT-based authentication for Users (Doctors and Patients) via `devise-jwt`.
- **Role-Based Access Control (RBAC)**:
  - **Patients**: Can book appointments.
  - **Doctors**: Can view their appointments.
  - **Admins**: Full access to all resources.
- **Appointment Management**:
  - Book appointments with availability checks.
  - Prevent overlapping bookings.
  - Status tracking (pending, confirmed, cancelled).
- **Availability System**: Doctors can define their working hours.
- **Pagination**: Efficient data loading for list endpoints using `pagy`.
- **JSON:API Serialization**: Standardized JSON responses using `jsonapi-serializer`.

## 🛠 Tech Stack

- **Framework**: Ruby on Rails 8.0+
- **Database**: PostgreSQL
- **Authentication**: Devise + Devise-JWT
- **Pagination**: Pagy
- **Testing**: RSpec, FactoryBot, Cucumber, Capybara

## 📦 Setup & Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd hospital-management-system
   ```

2. **Install Dependencies**
   ```bash
   bundle install
   ```

3. **Database Setup**
   ```bash
   rails db:create
   rails db:migrate
   rails db:seed # Populates DB with sample Doctors, Patients, and Appointments
   ```

4. **Environment Variables**
   Ensure you have a `DEVISE_JWT_SECRET_KEY` set in your environment or `.env` file for production. For development, a default is provided.

## 🏃‍♂️ Running the Application

Start the Rails server:
```bash
rails server
```
The API will be available at `http://localhost:3000/api/v1`.

## 🧪 Running Tests

**RSpec (Unit & Request Tests)**
```bash
bundle exec rspec
```

**Cucumber (BDD Scenarios)**
```bash
bundle exec cucumber
```

## 📚 API Documentation

### Authentication
- **Sign Up**: `POST /users`
- **Sign In**: `POST /users/sign_in` (Returns `Authorization` header with Bearer token)
- **Sign Out**: `DELETE /users/sign_out`

### Doctors
- **List Available**: `GET /api/v1/doctors?date=YYYY-MM-DD&specialty=Cardiology&page=1`
  - Supports pagination via `page` parameter.
  - Returns metadata in `meta` key.

### Appointments
- **Create**: `POST /api/v1/appointments` (Patients only)
  ```json
  {
    "appointment": {
      "doctor_id": 1,
      "patient_id": 1,
      "start_time": "2025-12-10T10:00:00Z",
      "notes": "Checkup"
    }
  }
  ```
- **Show**: `GET /api/v1/appointments/:id` (Owner/Admin only)

## 🤝 Contributing

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request
