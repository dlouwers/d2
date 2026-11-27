#import "../lib.typ": d2

= D2 Plugin Tests

== Basic Connection

#d2[
  x -> y
]

== With Layout and Theme

#d2(layout: "elk", theme: 200)[
  direction: right
  
  Frontend -> Backend: API
  Backend -> Database: SQL
]

== Sketch Mode

#d2(sketch: true)[
  user: User {
    shape: person
  }
  
  app: Application {
    ui: "Web UI"
    api: "REST API"
    db: "PostgreSQL" {
      shape: cylinder
    }
  }
  
  user -> app.ui: Browse
  app.ui -> app.api: Fetch
  app.api -> app.db: Query
]

== Complex Architecture

#d2(layout: "elk", theme: 100)[
  direction: right
  
  clients: Clients {
    web: "Web Browser"
    mobile: "Mobile App"
    desktop: "Desktop App"
  }
  
  cdn: CDN {
    shape: cloud
  }
  
  loadbalancer: Load Balancer
  
  backend: Backend Services {
    auth: "Auth Service"
    api: "API Gateway"
    workers: "Workers" {
      shape: queue
    }
  }
  
  data: Data Layer {
    postgres: "PostgreSQL" {
      shape: cylinder
    }
    redis: "Redis" {
      shape: cylinder
    }
    s3: "S3" {
      shape: stored_data
    }
  }
  
  clients.web -> cdn: Static Assets
  clients.mobile -> cdn: Static Assets
  clients.desktop -> cdn: Static Assets
  
  cdn -> loadbalancer: API Requests
  clients.web -> loadbalancer: API Requests
  clients.mobile -> loadbalancer: API Requests
  clients.desktop -> loadbalancer: API Requests
  
  loadbalancer -> backend.auth: Authenticate
  loadbalancer -> backend.api: Route
  
  backend.api -> backend.workers: Queue Jobs
  backend.auth -> data.redis: Session Cache
  backend.api -> data.postgres: Read/Write
  backend.workers -> data.postgres: Process
  backend.api -> data.s3: Files
]

== UML Sequence Diagram

#d2(layout: "elk")[
  shape: sequence_diagram
  
  user: User
  app: Application
  db: Database
  
  user -> app: Request Data
  app -> db: Query
  db -> app: Results
  app -> user: Display
]
