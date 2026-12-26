# 🏠 QuoteBridge

### Connecting Customers with Local Home Service Providers

\<p align="center">   \<strong>A Smart Platform for Finding and Connecting with Local Home Service Professionals\</strong> \</p>

QuoteBridge is a home services marketplace built using **Flutter and Serverpod**. It provides a platform where customers can submit household service requests and local service providers can view those requests and send quotations.

The goal of QuoteBridge is to simplify the process of finding and connecting with local service professionals.

---

## 🌐 Live Application

| Resource             | Link                                                                                                             |
| -------------------- | ---------------------------------------------------------------------------------------------------------------- |
| 🚀 Live Demo         | [https://sunny-sable-3c5558.netlify.app/](https://sunny-sable-3c5558.netlify.app/)                               |
| 💻 GitHub Repository | [https://github.com/26it1ma79-max/QuoteBridge](https://github.com/26it1ma79-max/QuoteBridge)                     |
| ⚙️ Serverpod API     | [https://quotebridge-manthan.api.serverpod.space](https://quotebridge-manthan.api.serverpod.space)               |
| 💚 API Health Check  | [https://quotebridge-manthan.api.serverpod.space/readyz](https://quotebridge-manthan.api.serverpod.space/readyz) |

---

## 🎯 Problem Statement

Finding reliable professionals for everyday household services can be challenging.

Customers often need to contact different service providers to explain their requirements and receive price estimates.

QuoteBridge aims to make this process easier by connecting customers and service providers through one platform.

## ✨ Features

### 👤 Customer Dashboard

- Dedicated customer interface.
- Browse popular home service categories.
- Select a required service.
- Submit service requests.
- Enter customer name, service description and address.
- View submitted service requests.

### 🛠️ Service Provider Dashboard

- Dedicated provider interface.
- View customer service requests.
- Filter requests by service category.
- View customer details and requirements.
- Send quotations to customers.
- Include provider name, price and message in quotations.

### 🔧 Available Service Categories

| Category    | Icon |
| ----------- | ---- |
| Electrician | ⚡    |
| Plumber     | 🔧   |
| Carpenter   | 🪚   |
| Painter     | 🎨   |

---

## 🔄 How QuoteBridge Works

1. Open the QuoteBridge application.
2. Select the Customer or Service Provider role.
3. Customers choose a service category.
4. Customers enter their details and submit a service request.
5. The request is sent to the Serverpod backend.
6. Service providers view available customer requests.
7. Providers can send quotations with pricing and messages.

---

## 🛠️ Technology Stack

| Technology       | Usage                            |
| ---------------- | -------------------------------- |
| Flutter          | Frontend application             |
| Dart             | Application programming language |
| Serverpod 4.2.0  | Backend framework                |
| PostgreSQL       | Database                         |
| Serverpod Client | Frontend-backend communication   |
| Serverpod Cloud  | Backend deployment               |
| Netlify          | Web application hosting          |

---

## 🏗️ Project Architecture

QuoteBridge uses a client-server architecture.

```text
             CUSTOMER / PROVIDER
                     |
                     |
              Flutter Web App
                     |
                     |
              Serverpod Client
                     |
                     |
              Serverpod Backend
                     |
             ------------------
             |                |
       Service Request    Quotation
          Endpoint         Endpoint
             |                |
             ------------------
                     |
                  Database
```

The Flutter application communicates with the Serverpod backend through its generated client and endpoints.

---

## 📁 Project Structure

```text
QuoteBridge/
│
├── hello_serverpod_flutter/
│   ├── lib/
│   │   ├── screens/
│   │   ├── main.dart
│   │   └── client.dart
│   └── web/
│
├── hello_serverpod_server/
│   └── lib/
│       └── src/
│
├── hello_serverpod_client/
│
└── README.md
```

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Serverpod CLI
- Git
- Code editor such as Visual Studio Code

### 1. Clone the Repository

```bash
git clone https://github.com/26it1ma79-max/QuoteBridge.git
```

### 2. Navigate to the Flutter Application

```bash
cd QuoteBridge/hello_serverpod_flutter
```

### 3. Install Dependencies

```bash
flutter pub get
```

### 4. Run the Application

```bash
flutter run -d chrome
```

**Note:** To run the complete application locally, configure the Serverpod backend and the corresponding client connection settings.

---

## ☁️ Deployment

### Frontend Deployment

The Flutter web application is hosted on Netlify.

**Live URL:**
[https://sunny-sable-3c5558.netlify.app/](https://sunny-sable-3c5558.netlify.app/)

### Backend Deployment

The backend is deployed using Serverpod Cloud.

**API Base URL:**
[https://quotebridge-manthan.api.serverpod.space](https://quotebridge-manthan.api.serverpod.space)

**Health Check Endpoint:**
[https://quotebridge-manthan.api.serverpod.space/readyz](https://quotebridge-manthan.api.serverpod.space/readyz)

---

## 🔮 Future Improvements

- Complete authentication and user management.
- Customer-side quotation viewing and comparison.
- Service booking and confirmation.
- Provider profiles and ratings.
- Additional service categories.
- Improved notifications and user experience.

---

## 👨‍💻 Project Information

| Detail       | Information                                                |
| ------------ | ---------------------------------------------------------- |
| Project Name | QuoteBridge                                                |
| Developer    | Manthan Kushwah                                            |
| College      | Madhav Institute of Technology and Science (MITS), Gwalior |
| Department   | Information Technology                                     |
| Project Type | Home Services Marketplace                                  |
| Frontend     | Flutter                                                    |
| Backend      | Serverpod                                                  |

---

## ❤️ Acknowledgements

Thanks to the hackathon organizers and the open-source communities behind Flutter and Serverpod for providing the tools and opportunity to build this project.

---

\<p align="center">
&#x20; \<strong>QuoteBridge – Making Local Home Services Easier!\</strong>
\</p>
