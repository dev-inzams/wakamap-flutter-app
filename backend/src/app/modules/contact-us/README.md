# Contact Us Module API Documentation

## Overview
The Contact Us module provides CRUD functionality for managing contact us form submissions. Users can submit contact forms, and admins can view, manage, and delete these submissions.

## API Endpoints

### 1. Submit Contact Us Form (Public)
- **Endpoint:** `POST /api/contact-us/submit`
- **Access:** Public (no authentication required)
- **Body:**
```json
{
  "name": "Sabbir Ahmmed",
  "email": "sabbir@gmail.com",
  "subject": "This is test ticket",
  "phone": "01725151578",
  "message": "dfdfg",
  "timestamp": "2025-08-08T17:18:23.292Z"
}
```
- **Response:**
```json
{
  "statusCode": 200,
  "success": true,
  "message": "Contact us form submitted successfully",
  "data": {
    "_id": "...",
    "name": "Sabbir Ahmmed",
    "email": "sabbir@gmail.com",
    "subject": "This is test ticket",
    "phone": "01725151578",
    "message": "dfdfg",
    "timestamp": "2025-08-08T17:18:23.292Z",
    "createdAt": "2025-08-08T17:18:23.292Z",
    "updatedAt": "2025-08-08T17:18:23.292Z"
  }
}
```

### 2. Get Contact Us List (Admin/Employee)
- **Endpoint:** `GET /api/contact-us/list`
- **Access:** Admin, Employee
- **Query Parameters:**
  - `page` (optional): Page number (default: 1)
  - `size` (optional): Items per page (default: 20)
  - `search` (optional): Search in name, email, subject, phone, or message
- **Example:** `GET /api/contact-us/list?page=1&size=10&search=sabbir`
- **Response:**
```json
{
  "statusCode": 200,
  "success": true,
  "message": "Contact us data retrieved successfully!",
  "data": {
    "docs": [...],
    "totalDocs": 50,
    "limit": 20,
    "page": 1,
    "totalPages": 3,
    "hasNextPage": true,
    "hasPrevPage": false,
    "nextPage": 2,
    "prevPage": null,
    "pagingCounter": 1
  }
}
```

### 3. View Contact Us Details (Admin/Employee)
- **Endpoint:** `GET /api/contact-us/view`
- **Access:** Admin, Employee
- **Query Parameters:**
  - `_id` (required): Contact us record ID
- **Example:** `GET /api/contact-us/view?_id=64f5e8b8c4567890abcdef12`
- **Response:**
```json
{
  "statusCode": 200,
  "success": true,
  "message": "Contact us details retrieved successfully!",
  "data": {
    "_id": "64f5e8b8c4567890abcdef12",
    "name": "Sabbir Ahmmed",
    "email": "sabbir@gmail.com",
    "subject": "This is test ticket",
    "phone": "01725151578",
    "message": "dfdfg",
    "timestamp": "2025-08-08T17:18:23.292Z",
    "createdAt": "2025-08-08T17:18:23.292Z",
    "updatedAt": "2025-08-08T17:18:23.292Z"
  }
}
```

### 4. Delete Contact Us Record (Admin/Employee)
- **Endpoint:** `DELETE /api/contact-us/delete`
- **Access:** Admin, Employee
- **Query Parameters:**
  - `_id` (required): Contact us record ID to delete
- **Example:** `DELETE /api/contact-us/delete?_id=64f5e8b8c4567890abcdef12`
- **Response:**
```json
{
  "statusCode": 200,
  "success": true,
  "message": "Contact us record deleted successfully!",
  "data": null
}
```

## Features
- ✅ Input validation with Zod (for form submission)
- ✅ Pagination support for admin list view
- ✅ Search functionality across all text fields
- ✅ Authentication for admin operations
- ✅ Automatic timestamp handling
- ✅ Proper error handling and responses
- ✅ MongoDB integration with Mongoose
- ✅ TypeScript support with proper types
- ✅ Basic parameter validation in service layer

## Database Schema
```typescript
{
  name: String (required),
  email: String (required),
  subject: String (required),
  phone: String (required),
  message: String (required),
  timestamp: Date (default: Date.now),
  createdAt: Date (auto-generated),
  updatedAt: Date (auto-generated)
}
```

## Authentication
- **Submit endpoint:** No authentication required (public)
- **Admin endpoints:** Requires authentication as 'admin' or 'employee'
