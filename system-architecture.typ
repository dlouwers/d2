#import "@preview/based:0.2.0": decode64

= System Architecture

This document outlines the architecture of our microservices-based system, illustrating the interactions between the frontend, API gateway, backend services, database, and message queue.

== Overview

The system follows a microservices architecture pattern with the following key components:

- *Frontend*: React-based single-page application
- *API Gateway*: Kong gateway for routing and API management
- *Microservices*: User Service and Order Service handling domain-specific logic
- *Database*: PostgreSQL for persistent data storage
- *Message Queue*: RabbitMQ for asynchronous communication between services

== Architecture Diagram

#d2(layout: "elk", theme: "0")[
  frontend: Frontend\n(React) {
    shape: rectangle
    style.fill: "#e3f2fd"
  }
  
  gateway: API Gateway\n(Kong) {
    shape: rectangle
    style.fill: "#fff3e0"
  }
  
  user_service: User Service {
    shape: rectangle
    style.fill: "#f3e5f5"
  }
  
  order_service: Order Service {
    shape: rectangle
    style.fill: "#f3e5f5"
  }
  
  database: PostgreSQL {
    shape: cylinder
    style.fill: "#e8f5e9"
  }
  
  message_queue: RabbitMQ {
    shape: queue
    style.fill: "#fce4ec"
  }
  
  frontend -> gateway: API Requests
  
  gateway -> user_service: Route /users/*
  gateway -> order_service: Route /orders/*
  
  user_service -> database: Read/Write Users
  order_service -> database: Read/Write Orders
  
  user_service -> message_queue: Publish Events
  order_service -> message_queue: Subscribe to Events
  order_service -> message_queue: Publish Events
]

== Component Details

=== Frontend (React)
The React frontend provides the user interface and communicates with backend services exclusively through the API Gateway. This ensures consistent routing, authentication, and rate limiting.

=== API Gateway (Kong)
Kong serves as the single entry point for all client requests, providing:
- Request routing to appropriate microservices
- Authentication and authorization
- Rate limiting and traffic control
- API versioning support

=== Microservices

==== User Service
Handles all user-related operations including:
- User registration and authentication
- Profile management
- User permissions and roles

==== Order Service
Manages order processing:
- Order creation and updates
- Order status tracking
- Integration with payment systems

=== Database (PostgreSQL)
PostgreSQL serves as the primary data store with separate schemas for each microservice to maintain data isolation while sharing infrastructure.

=== Message Queue (RabbitMQ)
RabbitMQ enables asynchronous communication between services:
- Event-driven architecture support
- Decoupling of service dependencies
- Reliable message delivery
- Support for eventual consistency patterns

== Communication Patterns

The architecture supports both synchronous (HTTP/REST via Kong) and asynchronous (message queue) communication patterns, allowing services to be loosely coupled while maintaining data consistency.
