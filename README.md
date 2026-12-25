# 🏠 QuoteBridge

### A Local Home Services Marketplace

QuoteBridge is a Flutter-based application designed to connect customers with local home service providers through a simple and organized platform.

## 🎯 Problem Statement

Finding reliable local service providers for everyday household needs can be difficult. Customers often struggle to find suitable professionals and communicate their service requirements.

QuoteBridge aims to simplify this process by providing a platform where customers can submit service requests and service providers can view available requests.

## ✨ Key Features

- Separate Customer and Service Provider interfaces.
- Customer service request creation.
- Multiple service categories:
  - Electrician
  - Plumber
  - Carpenter
  - Painter
- Service request management through the backend.
- Provider dashboard to view customer requests.
- Cloud-deployed Serverpod backend.

## ⚙️ How It Works

1. Customers access the application.
2. Customers select a service category.
3. They provide their service requirements and address.
4. The request is sent to the Serverpod backend.
5. Service providers can view available requests through their dashboard.

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| Flutter | Frontend development |
| Dart | Programming language |
| Serverpod 4.2.0 | Backend framework |
| PostgreSQL | Database |
| Serverpod Cloud | Backend deployment |

## 🏗️ Project Structure

```text
ServerPod-Hackathon/
│
├── hello_serverpod_flutter/
│   └── Flutter application
│
├── hello_serverpod_server/
│   └── Serverpod backend
│
└── hello_serverpod_client/
    └── Generated Serverpod client
```

## 🔗 Backend Deployment

**Serverpod API:**

https://quotebridge-manthan.api.serverpod.space

Backend health-check endpoint:

https://quotebridge-manthan.api.serverpod.space/readyz

## 🚀 Future Improvements

- Complete authentication and user management.
- Provider quotations and customer approval.
- Booking confirmation.
- Improved user experience.
- Additional service categories.

## 👨‍💻 Project Information

**Project Name:** QuoteBridge

**Hackathon:** Flutter Hackathon 2.0

**Developer:** Manthan Kushwah

---

*QuoteBridge – Connecting Customers with Local Service Providers.*
