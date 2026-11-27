# D2 Source Code Examples

## Overview
This document contains the raw D2 source code extracted from professional examples. These examples showcase various diagram types and use cases that demonstrate the power of D2 for creating complex visualizations.

---

## 1. Kubernetes Architecture Diagram

**Title:** Kubernetes Architecture Diagram
**Use Case:** Cloud infrastructure, container orchestration, system architecture

```d2
direction: down

vars: {
  d2-config: {
    layout-engine: elk
  }
}

Kubernetes Cluster: {
  shape: sql_table
  style: {
    fill: "#e8f4f8"
  }

  Control Plane: {
    shape: box
    style: {
      fill: "#fff4e6"
      stroke: "#ff9800"
    }

    API Server: {
      icon: https://icons.terrastruct.com/essentials/277-api.svg
    }
    Scheduler: {
      icon: https://icons.terrastruct.com/essentials/220-layers.svg
    }
    Controller Manager: {
      icon: https://icons.terrastruct.com/essentials/176-settings.svg
    }
    etcd: {
      icon: https://icons.terrastruct.com/essentials/117-database.svg
      shape: cylinder
    }

    API Server -> Scheduler: schedules pods
    API Server -> Controller Manager
    API Server -> etcd: reads/writes state
  }

  Worker Nodes: {
    Node 1: {
      shape: box
      style: {
        fill: "#e8f5e9"
        stroke: "#4caf50"
      }

      kubelet: Kubelet {
        icon: https://icons.terrastruct.com/essentials/181-cpu.svg
      }
      kube-proxy: Kube Proxy {
        icon: https://icons.terrastruct.com/essentials/279-network.svg
      }

      Pod A: {
        Container 1
        Container 2
      }
      Pod B: {
        Container 3
      }

      kubelet -> "Pod A"
      kubelet -> "Pod B"
      kube-proxy -> "Pod A"
      kube-proxy -> "Pod B"
    }

    Node 2: {
      shape: box
      style: {
        fill: "#e8f5e9"
        stroke: "#4caf50"
      }

      kubelet2: Kubelet {
        icon: https://icons.terrastruct.com/essentials/181-cpu.svg
      }
      kube-proxy2: Kube Proxy {
        icon: https://icons.terrastruct.com/essentials/279-network.svg
      }

      Pod C: {
        Container 4
        Container 5
      }

      kubelet2 -> "Pod C"
      kube-proxy2 -> "Pod C"
    }

    Node 3: {
      shape: box
      style: {
        fill: "#e8f5e9"
        stroke: "#4caf50"
      }

      kubelet3: Kubelet {
        icon: https://icons.terrastruct.com/essentials/181-cpu.svg
      }

      Pod D: {
        Container 6
      }

      kubelet3 -> "Pod D"
    }
  }

  Control Plane -> "Worker Nodes"
}

External Users: {
  Client
  LoadBalancer {
    shape: ellipse
    icon: https://icons.terrastruct.com/essentials/279-network.svg
  }

  Client -> LoadBalancer
}

LoadBalancer -> "Kubernetes Cluster.Worker Nodes.Pod A"
LoadBalancer -> "Kubernetes Cluster.Worker Nodes.Pod C"
LoadBalancer -> "Kubernetes Cluster.Worker Nodes.Pod D"

Monitoring: {
  Prometheus {
    icon: https://icons.terrastruct.com/essentials/220-layers.svg
    shape: cylinder
  }
  Grafana {
    icon: https://icons.terrastruct.com/essentials/200-monitor.svg
  }

  Prometheus -> Grafana: metrics
}

"Kubernetes Cluster.Control Plane.kubelet" -> "Monitoring.Prometheus"
"Kubernetes Cluster.Worker Nodes.Node 1.kubelet" -> "Monitoring.Prometheus"
"Kubernetes Cluster.Worker Nodes.Node 2.kubelet2" -> "Monitoring.Prometheus"
```

---

## 2. AWS Web App Architecture

**Title:** AWS Web App Architecture
**Use Case:** Cloud application architecture, AWS services, microservices

```d2
direction: right

vars: {
  d2-config: {
    layout-engine: elk
  }
}

AWS Web App: {
  shape: box
  style: {
    fill: "#fff3e0"
  }

  Users: {
    Web Browser {
      icon: https://icons.terrastruct.com/essentials/200-monitor.svg
    }
    Mobile App {
      icon: https://icons.terrastruct.com/essentials/244-smartphone.svg
    }
  }

  Internet: {
    shape: text
    style.font-size: 14
  }

  Web Browser -> Internet
  Mobile App -> Internet

  AWS Cloud: {
    shape: box
    style: {
      fill: "#e8f5e9"
      stroke: "#ff9800"
      stroke-dash: 3
    }

    CloudFront: {
      icon: https://icons.terrastruct.com/aws/Networking%20%26%20Content%20Delivery/CloudFront.svg
      shape: image
      width: 80
      height: 80
    }

    Route53: {
      icon: https://icons.terrastruct.com/aws/Networking%20%26%20Content%20Delivery/Route%2053.svg
      shape: image
      width: 80
      height: 80
    }

    ALB: {
      label: Application Load Balancer
      icon: https://icons.terrastruct.com/aws/Networking%20%26%20Content%20Delivery/Elastic%20Load%20Balancing.svg
      shape: image
      width: 80
      height: 80
    }

    ECS Cluster: {
      style: {
        fill: "#e3f2fd"
      }

      Task1: {
        label: ECS Task
        icon: https://icons.terrastruct.com/aws/Compute/Elastic%20Container%20Service.svg
        shape: image
        width: 60
        height: 60
      }

      Task2: {
        label: ECS Task
        icon: https://icons.terrastruct.com/aws/Compute/Elastic%20Container%20Service.svg
        shape: image
        width: 60
        height: 60
      }

      Task3: {
        label: ECS Task
        icon: https://icons.terrastruct.com/aws/Compute/Elastic%20Container%20Service.svg
        shape: image
        width: 60
        height: 60
      }

      AutoScaling: {
        label: Auto Scaling Group
        shape: box
        style: {
          fill: "#fce4ec"
        }
      }

      AutoScaling -> Task1
      AutoScaling -> Task2
      AutoScaling -> Task3
    }

    RDS Database: {
      label: RDS (PostgreSQL)
      icon: https://icons.terrastruct.com/aws/Database/Relational%20Database%20Service.svg
      shape: image
      width: 80
      height: 80
    }

    ElastiCache: {
      label: ElastiCache (Redis)
      icon: https://icons.terrastruct.com/aws/Database/ElastiCache.svg
      shape: image
      width: 80
      height: 80
    }

    S3: {
      label: S3 Bucket
      icon: https://icons.terrastruct.com/aws/Storage/Simple%20Storage%20Service.svg
      shape: image
      width: 80
      height: 80
    }

    CloudWatch: {
      label: CloudWatch Monitoring
      icon: https://icons.terrastruct.com/aws/Management%20%26%20Governance/CloudWatch.svg
      shape: image
      width: 80
      height: 80
    }

    SQS: {
      label: SQS Queue
      icon: https://icons.terrastruct.com/aws/Application%20Integration/Simple%20Queue%20Service.svg
      shape: image
      width: 80
      height: 80
    }

    Lambda: {
      label: Lambda Functions
      icon: https://icons.terrastruct.com/aws/Compute/Lambda.svg
      shape: image
      width: 80
      height: 80
    }

    Route53 -> CloudFront: DNS
    CloudFront -> ALB: requests
    ALB -> "ECS Cluster.Task1"
    ALB -> "ECS Cluster.Task2"
    ALB -> "ECS Cluster.Task3"

    "ECS Cluster.Task1" -> RDS Database: read/write
    "ECS Cluster.Task2" -> RDS Database
    "ECS Cluster.Task3" -> RDS Database

    "ECS Cluster" -> ElastiCache: cache layer

    "ECS Cluster" -> S3: store assets
    "ECS Cluster" -> SQS: async jobs

    SQS -> Lambda: trigger

    "ECS Cluster" -> CloudWatch: metrics
    Lambda -> CloudWatch: logs
  }

  Internet -> CloudFront
}

Third Party APIs: {
  stripe: Stripe Payments {
    icon: https://icons.terrastruct.com/essentials/279-network.svg
  }
  sendgrid: SendGrid Email {
    icon: https://icons.terrastruct.com/essentials/136-envelope.svg
  }
  analytics: Analytics Service {
    icon: https://icons.terrastruct.com/essentials/202-chart.svg
  }
}

"AWS Web App.AWS Cloud.ECS Cluster" -> Third Party APIs.stripe: payment processing
"AWS Web App.AWS Cloud.Lambda" -> Third Party APIs.sendgrid: send emails
"AWS Web App.AWS Cloud" -> Third Party APIs.analytics: tracking
```

---

## 3. ELK Architecture Diagram

**Title:** ELK (Elasticsearch, Logstash, Kibana) Architecture
**Use Case:** Log management, data analysis, monitoring infrastructure

```d2
direction: down

vars: {
  d2-config: {
    layout-engine: elk
  }
}

ELK Architecture Diagram: {
  shape: box
  style: {
    fill: "#f5f5f5"
  }

  Data Sources: {
    Web Server Logs {
      icon: https://icons.terrastruct.com/essentials/220-layers.svg
    }
    Application Logs {
      icon: https://icons.terrastruct.com/essentials/220-layers.svg
    }
    System Metrics {
      icon: https://icons.terrastruct.com/essentials/181-cpu.svg
    }
    Security Events {
      icon: https://icons.terrastruct.com/essentials/278-shield.svg
    }
  }

  Web Server Logs -> Filebeat: collect
  Application Logs -> Filebeat: collect
  System Metrics -> Metricbeat: collect
  Security Events -> Auditbeat: collect

  Beats Layer: {
    style: {
      fill: "#ffe0b2"
    }

    Filebeat {
      icon: https://icons.terrastruct.com/essentials/220-layers.svg
    }
    Metricbeat {
      icon: https://icons.terrastruct.com/essentials/181-cpu.svg
    }
    Auditbeat {
      icon: https://icons.terrastruct.com/essentials/278-shield.svg
    }

    Filebeat -> Logstash: forward logs
    Metricbeat -> Logstash: forward metrics
    Auditbeat -> Logstash: forward events
  }

  Logstash: {
    shape: cylinder
    icon: https://icons.terrastruct.com/essentials/220-layers.svg
    style: {
      fill: "#e1bee7"
    }

    Filter 1: Parse JSON {
      shape: box
    }
    Filter 2: Extract Fields {
      shape: box
    }
    Filter 3: Enrich Data {
      shape: box
    }

    "Logstash.Filter 1" -> "Logstash.Filter 2"
    "Logstash.Filter 2" -> "Logstash.Filter 3"
  }

  Elasticsearch: {
    shape: cylinder
    style: {
      fill: "#c8e6c9"
      stroke: "#4caf50"
    }

    Node 1 {
      icon: https://icons.terrastruct.com/essentials/181-cpu.svg
    }
    Node 2 {
      icon: https://icons.terrastruct.com/essentials/181-cpu.svg
    }
    Node 3 {
      icon: https://icons.terrastruct.com/essentials/181-cpu.svg
    }

    Indexing Layer {
      shape: text
      style.font-size: 12
      near: top-center
    }

    Node 1 -> Node 2: replicate
    Node 2 -> Node 3: replicate
  }

  Logstash -> Elasticsearch: index data

  Kibana: {
    shape: box
    style: {
      fill: "#f0f4c3"
      stroke: "#ff9800"
    }

    Dashboards {
      icon: https://icons.terrastruct.com/essentials/200-monitor.svg
    }
    Visualizations {
      icon: https://icons.terrastruct.com/essentials/202-chart.svg
    }
    Logs Explorer {
      icon: https://icons.terrastruct.com/essentials/220-layers.svg
    }
    Alerts {
      icon: https://icons.terrastruct.com/essentials/122-bell.svg
    }

    Dashboards -> Elasticsearch: query
    Visualizations -> Elasticsearch: query
    Logs Explorer -> Elasticsearch: query
    Alerts -> Elasticsearch: query
  }

  Users: {
    DevOps Team {
      icon: https://icons.terrastruct.com/essentials/207-chat.svg
    }
    Security Team {
      icon: https://icons.terrastruct.com/essentials/278-shield.svg
    }
    Application Team {
      icon: https://icons.terrastruct.com/essentials/181-cpu.svg
    }
  }

  DevOps Team -> "Kibana.Dashboards"
  Security Team -> "Kibana.Alerts"
  Application Team -> "Kibana.Logs Explorer"

  Monitoring: {
    style: {
      fill: "#ffebee"
    }

    CPU Usage {
      icon: https://icons.terrastruct.com/essentials/181-cpu.svg
    }
    Disk Space {
      icon: https://icons.terrastruct.com/essentials/116-folder.svg
    }
    Memory Usage {
      icon: https://icons.terrastruct.com/essentials/181-cpu.svg
    }

    "CPU Usage" -> Kibana: alert on threshold
    "Disk Space" -> Kibana: alert on threshold
    "Memory Usage" -> Kibana: alert on threshold
  }
}
```

---

## 4. How Emails Work

**Title:** Email Protocol Flow Diagram
**Use Case:** Educational, protocol explanation, data flow

```d2
direction: right

vars: {
  d2-config: {
    layout-engine: elk
  }
}

How Emails Work: {
  shape: box
  style: {
    fill: "#f5f5f5"
  }

  Sender: {
    style: {
      fill: "#e3f2fd"
    }

    user: User {
      icon: https://icons.terrastruct.com/essentials/243-user.svg
    }
    email_client: Email Client {
      icon: https://icons.terrastruct.com/essentials/136-envelope.svg
    }

    user -> email_client: compose email
  }

  SMTP: {
    style: {
      fill: "#fff3e0"
      stroke: "#ff9800"
    }

    smtp_server: Sender's SMTP Server {
      icon: https://icons.terrastruct.com/essentials/001-server.svg
      shape: cylinder
    }
    smtp_process: Validate & Queue {
      shape: box
    }

    email_client -> smtp_server: SMTP protocol (port 587)
    smtp_server -> smtp_process: process
  }

  DNS: {
    style: {
      fill: "#f3e5f5"
    }

    mx_lookup: MX Record Lookup {
      icon: https://icons.terrastruct.com/essentials/279-network.svg
    }
    find_server: Find Recipient's Mail Server {
      shape: box
    }

    smtp_process -> mx_lookup: query DNS
    mx_lookup -> find_server
  }

  Internet Routing: {
    style: {
      fill: "#e8f5e9"
    }

    route: Email Route Over Internet {
      shape: box
      icon: https://icons.terrastruct.com/essentials/279-network.svg
    }
    hops: Multiple Hops {
      shape: text
      style.font-size: 12
    }

    find_server -> route: determine route
    route -> hops
  }

  Recipient SMTP: {
    style: {
      fill: "#fce4ec"
    }

    recv_smtp: Recipient's SMTP Server {
      icon: https://icons.terrastruct.com/essentials/001-server.svg
      shape: cylinder
    }
    spam_check: Spam Filter & Virus Scan {
      shape: box
      icon: https://icons.terrastruct.com/essentials/278-shield.svg
    }
    auth_check: Authentication Check {
      shape: box
      icon: https://icons.terrastruct.com/essentials/278-shield.svg
    }

    route -> recv_smtp: SMTP delivery
    recv_smtp -> spam_check
    spam_check -> auth_check: if passed
  }

  Delivery: {
    style: {
      fill: "#e0f2f1"
    }

    mailbox: Recipient's Mailbox {
      icon: https://icons.terrastruct.com/essentials/117-database.svg
      shape: cylinder
    }
    imap_pop: IMAP/POP3 Access {
      shape: box
    }

    auth_check -> mailbox: store email
    mailbox -> imap_pop
  }

  Recipient Reading: {
    style: {
      fill: "#e3f2fd"
    }

    recipient: Recipient User {
      icon: https://icons.terrastruct.com/essentials/243-user.svg
    }
    recv_client: Email Client {
      icon: https://icons.terrastruct.com/essentials/136-envelope.svg
    }

    imap_pop -> recv_client: IMAP/POP3 protocol
    recv_client -> recipient: display email
  }

  Bounce Handling: {
    style: {
      fill: "#ffebee"
    }

    bounce: Bounced Email {
      shape: box
      icon: https://icons.terrastruct.com/essentials/279-network.svg
    }
    bounce_server: Returns to Sender {
      shape: box
    }

    auth_check -> bounce: if failed
    bounce -> bounce_server
    bounce_server -> email_client: delivery failure notification
  }

  Timeline: {
    shape: text
    style.font-size: 10
    near: bottom-center
    label: "Typical email delivery: 5 seconds - 5 minutes"
  }
}
```

---

## 5. UML Class Diagram

**Title:** UML Class Diagram Example
**Use Case:** Object-oriented programming, class relationships, software design

```d2
direction: down

vars: {
  d2-config: {
    layout-engine: elk
  }
}

UML Class Diagram: {
  shape: box
  style: {
    fill: "#f5f5f5"
  }

  classes: {
    Animal: {
      shape: sql_table
      id: int [primary_key]
      name: string
      age: int
      weight: float
      makeSound(): void
      move(): void
      eat(food): void
    }

    Dog: {
      shape: sql_table
      breed: string
      isTrained: boolean
      bark(): void
      fetch(object): void
    }

    Cat: {
      shape: sql_table
      indoorOutdoor: string
      meow(): void
      scratch(): void
    }

    Bird: {
      shape: sql_table
      wingspan: float
      canFly: boolean
      chirp(): void
      fly(): void
    }

    Mammal: {
      shape: sql_table
      furColor: string
      numberOfLegs: int
      nurse(): void
    }

    WildCat: {
      shape: sql_table
      territorySize: float
      isNocturnal: boolean
      hunt(): void
    }
  }

  Relationships: {
    shape: text
    near: top-center
    style.font-size: 14
  }

  "classes.Animal" -> "classes.Dog": inherits (is-a)
  "classes.Animal" -> "classes.Cat": inherits (is-a)
  "classes.Animal" -> "classes.Bird": inherits (is-a)
  "classes.Animal" -> "classes.Mammal": inherits (is-a)

  "classes.Dog" -> "classes.Mammal": is also a
  "classes.Cat" -> "classes.Mammal": is also a

  "classes.Cat" -> "classes.WildCat": specializes
  "classes.WildCat" -> "classes.Mammal": is also a

  Legend: {
    shape: text
    near: bottom-left
    style.font-size: 11
    label: |md
      # Legend
      - Arrow: inheritance relationship
      - Shape: sql_table represents a class
      - Fields: attributes and methods
    |
  }

  Composition Example: {
    shape: box
    style: {
      fill: "#fff3e0"
    }
    near: bottom-right

    Person: {
      shape: sql_table
      name: string
      pets: Pet[] [composition]
      adopt(pet): void
    }

    Pet: {
      shape: sql_table
      name: string
      owner: Person [association]
      type: string
    }

    "Person" -> "Pet": owns 1 or more
  }
}

Code Example: {
  shape: box
  style: {
    fill: "#e3f2fd"
  }
  near: top-right
  width: 350

  label: |md
    ```typescript
    // Class definition
    abstract class Animal {
      abstract makeSound(): void;
    }

    class Dog extends Animal {
      breed: string;
      makeSound(): void {
        this.bark();
      }
    }

    class Cat extends Animal {
      indoorOutdoor: string;
      makeSound(): void {
        this.meow();
      }
    }
    ```
  |
}
```

---

## Key D2 Features Demonstrated

### 1. **Layout Engines**
- `elk`: Enterprise Layout Knowledge - suitable for hierarchical and complex diagrams
- `dagre`: Default layout engine (not explicitly set in these examples)

### 2. **Styling**
- Colors: `fill`, `stroke`
- Stroke styles: `stroke-dash`
- Border radius: `border-radius`
- Font: `font`, `font-size`

### 3. **Shapes**
- `box`: Rectangle container
- `cylinder`: Database or storage
- `ellipse`: Circular shapes
- `sql_table`: Table with structured content
- `image`: Display external images/icons
- `text`: Text labels
- `page`: Document shape
- `person`: Human figure
- `stored_data`: Multiple stacked items

### 4. **Connections**
- Simple arrows: `->` or `<-`
- Labels on connections: `-> label`
- Conditional connections: `: if condition`

### 5. **Nesting & Composition**
- Nested containers create hierarchy
- Dot notation for accessing nested elements
- Compound nodes containing multiple sub-elements

### 6. **Icons & Media**
- External SVG icons from `icons.terrastruct.com`
- AWS service icons
- Image shapes with custom dimensions

### 7. **Advanced Features**
- `near`: Positioning (top-center, center-right, etc.)
- Multi-line text with markdown: `|md ... |`
- Grid layouts: `grid-rows`, `grid-columns`
- Classes for styling: `class: blockname`
- Primary keys and field annotations: `[primary_key]`

---

## Best Practices for D2 Diagrams

1. **Use appropriate layout engines**: ELK for complex hierarchies, Dagre for standard flows
2. **Color coding**: Use consistent colors to represent types (blue=services, green=storage, orange=external)
3. **Icon usage**: Leverage standard icons for clarity and visual appeal
4. **Nesting**: Use nested containers to show containment and grouping
5. **Labels**: Keep connection labels concise and descriptive
6. **Styling**: Use `style` blocks for consistent appearance
7. **Positioning**: Use `near` property to control element placement

---

## Use Cases for These Examples

- **Kubernetes**: Container orchestration documentation, deployment guides
- **AWS**: Infrastructure as Code documentation, architecture review docs
- **ELK**: Log analysis setup, monitoring architecture documentation
- **Email**: Educational content, system design interviews
- **UML**: Software architecture documentation, training materials

