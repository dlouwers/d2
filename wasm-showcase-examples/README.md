# D2 WASM Plugin Showcase Examples

## Overview

This directory contains **real, production-quality D2 diagram examples** designed to showcase the capabilities of the D2 WASM plugin. All examples use authentic D2 syntax and demonstrate various diagram types you can create with D2.

## Examples Included

### 1. **Kubernetes Architecture Diagram** (`kubernetes-architecture-diagram.d2`)
- **Type**: System Architecture
- **Size**: 143 lines
- **Features Demonstrated**:
  - Complex hierarchical structures (Control Plane, Worker Nodes)
  - Nested containers and grouping
  - Multiple node types with icons
  - Pod and container relationships
  - Monitoring integration
  - ELK layout engine for hierarchical display

**Use Case**: Document Kubernetes cluster architecture, deployment guides, educational materials

---

### 2. **AWS Web App Architecture** (`aws-web-app.d2`)
- **Type**: Cloud Architecture
- **Size**: 190 lines
- **Features Demonstrated**:
  - Complex AWS infrastructure diagram
  - Multiple service types (compute, storage, database, monitoring)
  - AWS service icons integration
  - Load balancing and auto-scaling
  - Third-party API integrations
  - Multi-layer architecture (frontend, backend, database)
  - Right-to-left layout with ELK engine

**Use Case**: AWS infrastructure documentation, solution architecture reviews, infrastructure-as-code visualization

---

### 3. **ELK Architecture Diagram** (`elk-architecture-diagram.d2`)
- **Type**: Data Pipeline / Monitoring
- **Size**: 166 lines
- **Features Demonstrated**:
  - Multi-stage data processing pipeline
  - Beat agents (Filebeat, Metricbeat, Auditbeat)
  - Elasticsearch cluster with replication
  - Kibana dashboard integration
  - Multiple user roles and access patterns
  - Monitoring and alerting flows
  - Down-to-top layout for data flow

**Use Case**: Log analysis architecture, monitoring setup documentation, observability platform design

---

### 4. **How Emails Work** (`how-emails-work.d2`)
- **Type**: Protocol Flow / Educational
- **Size**: 162 lines
- **Features Demonstrated**:
  - Sequential process flow (left-to-right)
  - Email protocol stages (SMTP, DNS, routing, delivery)
  - Authentication and spam filtering
  - Bounce handling
  - Multiple communication protocols
  - Clear separation of concerns with color coding

**Use Case**: Educational content, technical interviews, protocol documentation, system design explanations

---

### 5. **UML Class Diagram** (`uml-class-diagram.d2`)
- **Type**: Object-Oriented Design
- **Size**: 149 lines
- **Features Demonstrated**:
  - Class inheritance hierarchies
  - Method and property declarations
  - Primary key annotations
  - Class relationships (inheritance, composition, association)
  - Legend and documentation
  - Code example integration
  - Complex multi-level inheritance

**Use Case**: Software architecture documentation, OOP design patterns, training materials, code visualization

---

## Key D2 Features Demonstrated Across Examples

### Layout Engines
- **ELK** (Enterprise Layout Knowledge): Used for hierarchical and complex diagrams
- **Dagre**: Default layout for standard flow diagrams

### Styling Techniques
- Color-coded containers for visual organization
- Stroke colors and dash patterns
- Border radius for modern appearance
- Font sizing and styling
- Icon integration from external sources

### Structural Elements
- **Shapes**: box, cylinder, ellipse, sql_table, image, text, page, person
- **Nesting**: Multi-level container hierarchies
- **Connections**: Labeled arrows, conditional relationships
- **Positioning**: `near` property for precise placement

### Advanced Features
- Markdown text blocks with embedded code
- Grid layouts for tables and matrices
- Icon libraries (Terrastruct essentials, AWS services)
- Custom dimensions for images
- Complex path references (dot notation)

---

## How to Use These Examples

### 1. **In the D2 Playground**
Visit [play.d2lang.com](https://play.d2lang.com) and copy-paste any `.d2` file content to see it rendered instantly.

### 2. **With D2 CLI**
```bash
# Install D2
curl -fsSL https://d2lang.com/install.sh | sh -s --

# Render a diagram
d2 kubernetes-architecture-diagram.d2 output.svg

# Watch for live updates
d2 --watch kubernetes-architecture-diagram.d2 output.svg
```

### 3. **With WASM Plugin**
```javascript
// Using the D2 WASM plugin
import * as d2 from '@terrastruct/d2-wasm';

const source = `
  // Your D2 code here
`;

const svg = await d2.compile(source);
document.body.innerHTML = svg;
```

### 4. **In Documentation**
- Copy examples into your documentation files
- Customize for your specific use case
- Use as templates for new diagrams

---

## Customization Guide

### Change Colors
```d2
MyElement: {
  style: {
    fill: "#your-color"
    stroke: "#your-stroke-color"
  }
}
```

### Add Your Icons
Replace icon URLs with your own SVG icons:
```d2
MyService: {
  icon: https://your-domain.com/icons/service.svg
  shape: image
  width: 80
  height: 80
}
```

### Modify Layout Direction
```d2
vars: {
  d2-config: {
    layout-engine: elk
  }
}

direction: down    # or: right, up, left
```

### Update Labels
Simply change text in connection definitions:
```d2
Service1 -> Service2: your custom label
```

---

## Real-World Applications

### DevOps & Infrastructure
- Kubernetes cluster documentation
- AWS/Azure/GCP architecture diagrams
- Container orchestration flows
- Infrastructure monitoring setup

### Education & Training
- Protocol explanations (Email, HTTP, DNS)
- System design interview preparation
- Computer science concepts
- Architecture patterns

### Software Development
- System architecture documentation
- UML and class diagrams
- Microservices diagrams
- Data flow visualization

### Observability
- Monitoring architecture
- Log aggregation pipelines
- Alerting system design
- Distributed tracing

---

## D2 Syntax Highlights

### Basic Connection
```d2
A -> B: label
```

### Nested Structure
```d2
Container: {
  A
  B
  A -> B
}
```

### Styled Element
```d2
Element: {
  icon: https://example.com/icon.svg
  shape: cylinder
  style: {
    fill: "#e8f5e9"
    stroke: "#4caf50"
  }
}
```

### Complex Path
```d2
Container1.SubContainer.Element -> Container2.Element: label
```

---

## Resources

- **Official D2 Docs**: https://d2lang.com
- **D2 Playground**: https://play.d2lang.com
- **Icon Library**: https://icons.terrastruct.com
- **AWS Icons**: Available through Terrastruct icon CDN
- **GitHub Repository**: https://github.com/terrastruct/d2

---

## Example Statistics

| Example | Lines | Use Case | Layout |
|---------|-------|----------|--------|
| Kubernetes Architecture | 143 | Cloud Infrastructure | ELK (down) |
| AWS Web App | 190 | Cloud Services | ELK (right) |
| ELK Architecture | 166 | Data Pipeline | ELK (down) |
| How Emails Work | 162 | Protocol Flow | ELK (right) |
| UML Class Diagram | 149 | OOP Design | ELK (down) |
| **Total** | **810** | **5 different types** | **Various** |

---

## Tips for Best Results

1. **Layout Selection**: Use ELK for complex hierarchies, Dagre for simple flows
2. **Color Coding**: Be consistent (blue=services, green=storage, orange=external)
3. **Nesting**: Group related elements together
4. **Labels**: Keep them concise and descriptive
5. **Icons**: Use them to enhance understanding, not overwhelm
6. **Testing**: Use the playground before integrating

---

## Feedback & Contributions

These examples are designed to showcase D2's capabilities for the WASM plugin. To suggest improvements or new examples, please contribute to the D2 project!

---

Generated: March 4, 2026
D2 Version: Latest (compatible with WASM plugin)
