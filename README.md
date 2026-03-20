🚀 E-Commerce Minimal Database

> A clean, scalable, and production-ready database design powering a Minimal API-based eCommerce system.




---

🔥 Overview

This repository contains the database layer for a modern eCommerce application built using a Minimal API architecture. The design focuses on:

📦 Structured product management

👤 User handling and authentication readiness

🧾 Order lifecycle tracking

🔗 Relational integrity with optimized schema


It is built to integrate seamlessly with layered architectures like:

Core

Persistence

Services

Web (Minimal API)



---

🧠 Database Philosophy

This project follows:

Normalization-first approach to avoid redundancy

Clear entity boundaries for maintainability

Scalability-ready schema design

Backend-driven consistency using constraints and relationships



---

🏗️ Schema Design

📁 Core Tables

👤 Users

Stores all user-related data.

Id (Primary Key)

FirstName

LastName

Email

PasswordHash

CreatedAt



---

🗂️ Categories

Used to group products logically.

CategoryId (Primary Key)

Name

Description



---

📦 Products

Represents items available for sale.

ProductId (Primary Key)

Name

Description

Price

StockQuantity

CategoryId (Foreign Key)



---

🧾 Orders

Tracks customer orders.

OrderId (Primary Key)

UserId (Foreign Key)

OrderDate

TotalAmount

Status



---

🧩 OrderItems

Handles many-to-many relationship between Orders and Products.

OrderItemId (Primary Key)

OrderId (Foreign Key)

ProductId (Foreign Key)

Quantity

UnitPrice



---

🔗 Relationships

One User → Many Orders

One Order → Many OrderItems

One Product → Many OrderItems

One Category → Many Products



---

⚙️ Getting Started

1️⃣ Clone the Repository

git clone https://github.com/D-pex/Ecomm-Project-Test-Minimal-database.git

2️⃣ Open in SQL Server / SSMS

Open .sql scripts

Execute in sequence

Ensure database context is selected


3️⃣ Configure Connection

Update your connection string in your backend project:

"ConnectionStrings": {
  "DefaultConnection": "Server=YOUR_SERVER;
