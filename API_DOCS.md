# 📋 API Documentation

Complete API reference for Smart Electrician Management System

---

## Base URL
```
http://localhost:5000/api
```

## Authentication
Most endpoints require JWT token in header:
```
Authorization: Bearer <token>
```

---

## 🔐 Authentication Endpoints

### 1. Register User
```
POST /auth/register
```
**Headers:**
```json
Content-Type: application/json
```

**Request Body:**
```json
{
  "email": "user@email.com",
  "password": "securePassword123",
  "name": "John Doe",
  "phone": "+919876543210",
  "role": "customer",
  "state": "Maharashtra",
  "district": "Mumbai",
  "region": "Andheri"
}
```

**Response (200):**
```json
{
  "message": "User registered successfully"
}
```

**Error (400/500):**
```json
{
  "message": "Error message describing what went wrong"
}
```

---

### 2. Initiate Login
```
POST /auth/login
```
**Request Body:**
```json
{
  "email": "user@email.com",
  "password": "securePassword123"
}
```

**Response (200):**
```json
{
  "message": "OTP sent to your email and phone",
  "userId": 1
}
```

---

### 3. Verify OTP
```
POST /auth/verify-otp
```
**Request Body:**
```json
{
  "userId": 1,
  "otp": "123456"
}
```

**Response (200):**
```json
{
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": 1,
    "email": "user@email.com",
    "name": "John Doe",
    "role": "customer"
  }
}
```

---

## 📝 Complaint Endpoints

### 1. Create Complaint (With Image)
```
POST /complaints
```
**Headers:**
```
Authorization: Bearer <token>
Content-Type: multipart/form-data
```

**Request Body (Form Data):**
```
- title: "Broken switch in living room"
- description: "The switch is not working properly"
- issue: "switch"
- state: "Maharashtra"
- district: "Mumbai"
- region: "Andheri"
- latitude: 19.1136
- longitude: 72.8697
- beforePhoto: <file>
```

**Response (200):**
```json
{
  "message": "Complaint created successfully",
  "complaintId": 5
}
```

---

### 2. Get My Complaints
```
GET /complaints/my-complaints
```
**Headers:**
```
Authorization: Bearer <token>
```

**Response (200):**
```json
[
  {
    "id": 1,
    "customerId": 1,
    "electricianId": 2,
    "title": "Broken Switch",
    "description": "Switch not working",
    "issue": "switch",
    "status": "completed",
    "beforePhoto": "/uploads/photo1.jpg",
    "afterPhoto": "/uploads/photo2.jpg",
    "state": "Maharashtra",
    "district": "Mumbai",
    "region": "Andheri",
    "rating": 5,
    "review": "Great work!",
    "raiseDate": "2024-03-18T10:30:00Z",
    "closeDate": "2024-03-20T15:45:00Z"
  }
]
```

---

### 3. Get All Complaints (Admin Only)
```
GET /complaints
```
**Headers:**
```
Authorization: Bearer <admin-token>
```

**Response:** Same as my-complaints but returns all system complaints

---

### 4. Update Complaint
```
PUT /complaints/:id
```
**Headers:**
```
Authorization: Bearer <token>
Content-Type: multipart/form-data
```

**Request Body (Form Data):**
```
- status: "completed"
- rating: 5
- review: "Excellent work!"
- afterPhoto: <file>
```

**Response (200):**
```json
{
  "message": "Complaint updated successfully"
}
```

**Status Values:**
- `pending` - Initial state
- `assigned` - Assigned to electrician
- `in_progress` - Electrician working on it
- `completed` - Work finished
- `closed` - Final state

---

### 5. Delete Complaint (Admin Only)
```
DELETE /complaints/:id
```
**Headers:**
```
Authorization: Bearer <admin-token>
```

**Response (200):**
```json
{
  "message": "Complaint deleted successfully"
}
```

---

### 6. Assign Electrician (Admin Only)
```
PUT /complaints/:id/assign
```
**Headers:**
```
Authorization: Bearer <admin-token>
Content-Type: application/json
```

**Request Body:**
```json
{
  "electricianId": 2
}
```

**Response (200):**
```json
{
  "message": "Electrician assigned successfully"
}
```

---

## 📊 Statistics Endpoints

### Get User Statistics
```
GET /stats
```
**Headers:**
```
Authorization: Bearer <token>
```

**Response (200):**
```json
{
  "total": 5,
  "completed": 3,
  "pending": 1,
  "inProgress": 1,
  "avgRating": 4.5
}
```

---

## 🔔 Notification Endpoints

### 1. Get Notifications
```
GET /notifications
```
**Headers:**
```
Authorization: Bearer <token>
```

**Response (200):**
```json
[
  {
    "id": 1,
    "userId": 1,
    "complaintId": 5,
    "type": "complaint_created",
    "message": "Your complaint has been registered successfully",
    "isRead": false,
    "createdAt": "2024-03-18T10:30:00Z"
  }
]
```

---

### 2. Mark Notification as Read
```
PUT /notifications/:id/read
```
**Headers:**
```
Authorization: Bearer <token>
```

**Response (200):**
```json
{
  "message": "Notification marked as read"
}
```

---

## 👤 User Endpoints

### Get User Profile
```
GET /users/:id
```

**Response (200):**
```json
{
  "id": 1,
  "email": "user@email.com",
  "name": "John Doe",
  "phone": "+919876543210",
  "role": "customer",
  "state": "Maharashtra",
  "district": "Mumbai",
  "region": "Andheri"
}
```

---

## 🔐 Status Codes

| Code | Meaning |
|------|---------|
| 200 | Success |
| 201 | Created |
| 400 | Bad Request |
| 401 | Unauthorized |
| 403 | Forbidden |
| 404 | Not Found |
| 500 | Server Error |

---

## ⚠️ Common Errors

### Missing Token
```json
{
  "message": "No token provided"
}
```

### Invalid Token
```json
{
  "message": "Invalid token"
}
```

### Unauthorized Action
```json
{
  "message": "Unauthorized"
}
```

### Not Found
```json
{
  "message": "Complaint not found"
}
```

---

## 🧪 Testing API with Postman

### 1. Register
- Method: POST
- URL: `http://localhost:5000/api/auth/register`
- Body (raw JSON):
```json
{
  "email": "test@test.com",
  "password": "pass123",
  "name": "Test User",
  "phone": "+919876543210",
  "role": "customer",
  "state": "Maharashtra",
  "district": "Mumbai",
  "region": "Andheri"
}
```

### 2. Login
- Method: POST
- URL: `http://localhost:5000/api/auth/login`
- Body (raw JSON):
```json
{
  "email": "test@test.com",
  "password": "pass123"
}
```
- Copy the userId from response

### 3. Verify OTP
- Method: POST
- URL: `http://localhost:5000/api/auth/verify-otp`
- Body (raw JSON):
```json
{
  "userId": 1,
  "otp": "123456"
}
```
- Copy the token from response

### 4. Create Complaint
- Method: POST
- URL: `http://localhost:5000/api/complaints`
- Headers: Add `Authorization: Bearer <token>`
- Body (form-data):
  - title: "Test Complaint"
  - description: "Test description"
  - issue: "switch"
  - state: "Maharashtra"
  - district: "Mumbai"
  - region: "Andheri"
  - beforePhoto: (select image file)

---

## 📱 Frontend Integration Example

```javascript
// Register
const registerResponse = await fetch('http://localhost:5000/api/auth/register', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({
    email: 'user@email.com',
    password: 'password123',
    name: 'John Doe',
    phone: '+919876543210',
    role: 'customer',
    state: 'Maharashtra',
    district: 'Mumbai',
    region: 'Andheri'
  })
});

// Login
const loginResponse = await fetch('http://localhost:5000/api/auth/login', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({
    email: 'user@email.com',
    password: 'password123'
  })
});

// Verify OTP
const otpResponse = await fetch('http://localhost:5000/api/auth/verify-otp', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({
    userId: 1,
    otp: '123456'
  })
});
const token = otpResponse.data.token;

// Create Complaint
const formData = new FormData();
formData.append('title', 'Broken Switch');
formData.append('description', 'Living room switch broken');
formData.append('issue', 'switch');
formData.append('state', 'Maharashtra');
formData.append('district', 'Mumbai');
formData.append('region', 'Andheri');
formData.append('beforePhoto', fileInput.files[0]);

const complaintResponse = await fetch('http://localhost:5000/api/complaints', {
  method: 'POST',
  headers: {
    'Authorization': `Bearer ${token}`
  },
  body: formData
});

// Get My Complaints
const myComplaints = await fetch('http://localhost:5000/api/complaints/my-complaints', {
  headers: {
    'Authorization': `Bearer ${token}`
  }
});
```

---

## 🚀 Advanced Features

### Pagination (Future Enhancement)
```
GET /complaints?page=1&limit=10
```

### Sorting
```
GET /complaints?sortBy=raiseDate&order=desc
```

### Filtering
```
GET /complaints?status=completed&priority=high
```

### Search
```
GET /complaints?search=broken
```

---

**API Documentation Complete!** ✅

For more details, refer to `SETUP_GUIDE.md`