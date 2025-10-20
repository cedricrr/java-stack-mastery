# Roadmap Detalhado - Java Stack Mastery

## 📅 Timeline Geral: 32-37 semanas (8-9 meses)

**Data de Início:** A definir  
**Data Prevista de Conclusão:** A definir

---

## 📚 Índice

- [Fase 1: Fundamentos Java Moderno](#fase-1-fundamentos-java-moderno-4-6-semanas)
- [Fase 2: Spring Framework](#fase-2-spring-framework-6-8-semanas)
- [Fase 3: Docker](#fase-3-docker-3-4-semanas)
- [Fase 4: Quarkus](#fase-4-quarkus-4-5-semanas)
- [Fase 5: Kubernetes](#fase-5-kubernetes-6-8-semanas)
- [Fase 6: Integração](#fase-6-integração-4-6-semanas)
- [Milestones](#-milestones)
- [Atualização Semanal](#-atualização-semanal)

---

## Fase 1: Fundamentos Java Moderno (4-6 semanas)

**Objetivo:** Criar base sólida em Java moderno e ferramentas essenciais

### Semana 1-2: Java 21 Features

**Objetivos:**
- [ ] Records - Classes de dados imutáveis
- [ ] Pattern Matching for switch
- [ ] Sealed Classes e Interfaces
- [ ] Text Blocks
- [ ] Virtual Threads (Project Loom)

**Projeto Prático:**
```
projects/phase-1-fundamentals/java-21-features/
├── src/main/java/
│   ├── records/          # Exemplos de Records
│   ├── patterns/         # Pattern Matching
│   ├── sealed/           # Sealed Classes
│   └── threads/          # Virtual Threads
└── README.md
```

**Entregáveis:**
- [ ] Aplicação CLI demonstrando todas as features
- [ ] Comparativo de performance (Virtual Threads vs Platform Threads)
- [ ] Documentação: `docs/01-fundamentos/java-21-features.md`

**Recursos:**
- [JEP 395: Records](https://openjdk.org/jeps/395)
- [JEP 441: Pattern Matching for switch](https://openjdk.org/jeps/441)
- [JEP 444: Virtual Threads](https://openjdk.org/jeps/444)

---

### Semana 3-4: Git Avançado

**Objetivos:**
- [ ] GitFlow vs Trunk-based Development
- [ ] Conventional Commits
- [ ] Git Hooks (pre-commit, commit-msg)
- [ ] Rebase vs Merge strategies
- [ ] Git Worktrees

**Entregáveis:**
- [ ] Configuração de Git Hooks no projeto
- [ ] Template de mensagens de commit
- [ ] Documentação: `docs/01-fundamentos/git-advanced.md`
- [ ] Cheat sheet: `resources/cheatsheets/git-cheatsheet.md`

**Prática:**
```bash
# Configurar hooks
.git/hooks/
├── pre-commit           # Linting, testes
├── commit-msg           # Validar conventional commits
└── pre-push            # Executar build
```

---

### Semana 5-6: Build Tools (Maven & Gradle)

**Objetivos:**
- [ ] Maven multi-módulos
- [ ] Gradle Kotlin DSL
- [ ] Profiles e propriedades
- [ ] BOM (Bill of Materials)
- [ ] Plugins customizados

**Projeto Prático:**
```
projects/phase-1-fundamentals/build-tools/
├── maven-multimodule/
│   ├── parent/
│   ├── core/
│   ├── api/
│   └── web/
└── gradle-kotlin-dsl/
    ├── buildSrc/
    └── modules/
```

**Entregáveis:**
- [ ] Projeto multi-módulo funcional
- [ ] Comparativo Maven vs Gradle (build time, features)
- [ ] Documentação: `docs/01-fundamentos/maven-gradle.md`

**Checkpoint Fase 1:**
- [ ] Todos os projetos commitados
- [ ] Documentação completa
- [ ] Code review interno
- [ ] Apresentação de 15min sobre learnings

---

## Fase 2: Spring Framework (6-8 semanas)

**Objetivo:** Dominar o ecossistema Spring completo

### Semana 7-8: Spring Core & Boot

**Objetivos:**
- [ ] Injeção de Dependências (Constructor, Setter, Field)
- [ ] Bean Scopes (Singleton, Prototype, Request, Session)
- [ ] Spring Boot Auto-configuration
- [ ] Application Properties (YAML vs Properties)
- [ ] Spring Profiles

**Projeto:** Sistema de Cadastro Básico
```
projects/phase-2-spring/spring-boot-basics/
├── src/main/java/
│   ├── config/          # Configurações
│   ├── controller/      # REST Controllers
│   ├── service/         # Lógica de negócio
│   └── model/           # Entidades
├── src/test/java/       # Testes
└── application.yml
```

**Entregáveis:**
- [ ] API REST CRUD completa
- [ ] Testes unitários (80%+ cobertura)
- [ ] Documentação Swagger/OpenAPI
- [ ] Documentação: `docs/02-spring/spring-core.md`

**Endpoints da API:**
```
POST   /api/users         # Criar usuário
GET    /api/users         # Listar usuários
GET    /api/users/{id}    # Buscar por ID
PUT    /api/users/{id}    # Atualizar
DELETE /api/users/{id}    # Deletar
```

---

### Semana 9-10: Spring Data JPA

**Objetivos:**
- [ ] Repositories (CrudRepository, JpaRepository)
- [ ] Query Methods (findBy, countBy, deleteBy)
- [ ] @Query e JPQL
- [ ] Specifications para queries dinâmicas
- [ ] Paginação e Ordenação
- [ ] Auditing (@CreatedDate, @LastModifiedDate)

**Projeto:** Estender sistema com persistência
```
spring-boot-data-jpa/
├── entity/
│   ├── User.java
│   ├── Product.java
│   └── Order.java
├── repository/
│   ├── UserRepository.java
│   ├── ProductRepository.java
│   └── specification/
├── migration/
│   └── V1__initial_schema.sql
└── docker-compose.yml    # PostgreSQL
```

**Entregáveis:**
- [ ] CRUD com PostgreSQL
- [ ] Migrations com Flyway/Liquibase
- [ ] Testes com Testcontainers
- [ ] Documentação: `docs/02-spring/spring-data-jpa.md`

**Schema do Banco:**
```sql
users (id, name, email, created_at, updated_at)
products (id, name, price, stock)
orders (id, user_id, total, status)
order_items (id, order_id, product_id, quantity, price)
```

---

### Semana 11-12: Spring Security + JWT

**Objetivos:**
- [ ] Authentication vs Authorization
- [ ] Spring Security Architecture
- [ ] JWT Token (Access + Refresh)
- [ ] Method Security (@PreAuthorize, @Secured)
- [ ] CORS Configuration
- [ ] Security Context

**Projeto:** Sistema com autenticação completa
```
spring-security-jwt/
├── security/
│   ├── config/
│   │   ├── SecurityConfig.java
│   │   └── JwtConfig.java
│   ├── jwt/
│   │   ├── JwtTokenProvider.java
│   │   └── JwtAuthenticationFilter.java
│   ├── service/
│   │   └── UserDetailsServiceImpl.java
│   └── dto/
│       ├── LoginRequest.java
│       └── JwtResponse.java
└── controller/
    └── AuthController.java
```

**Entregáveis:**
- [ ] Login/Logout funcional
- [ ] Refresh Token implementation
- [ ] Role-based access control (USER, ADMIN)
- [ ] Password encryption (BCrypt)
- [ ] Documentação: `docs/02-spring/spring-security.md`

**Fluxo de Autenticação:**
```
1. POST /auth/login → JWT Access Token (15min) + Refresh Token (7 days)
2. Requisições com Authorization: Bearer <token>
3. POST /auth/refresh → Novo Access Token
4. POST /auth/logout → Invalidar tokens
```

---

### Semana 13-14: Spring Cloud Basics

**Objetivos:**
- [ ] Config Server (configuração centralizada)
- [ ] Service Discovery com Eureka
- [ ] API Gateway com Spring Cloud Gateway
- [ ] Circuit Breaker com Resilience4j
- [ ] Load Balancing

**Projeto:** Arquitetura de Microservices
```
spring-microservices/
├── config-server/
│   └── application.yml
├── eureka-server/
│   └── application.yml
├── api-gateway/
│   ├── routes/
│   └── filters/
├── user-service/
│   ├── controller/
│   └── application.yml
├── product-service/
│   ├── controller/
│   └── application.yml
└── docker-compose.yml
```

**Entregáveis:**
- [ ] 2-3 microservices comunicando
- [ ] Service Discovery funcionando
- [ ] API Gateway roteando requisições
- [ ] Circuit Breaker em ação
- [ ] Documentação: `docs/02-spring/spring-cloud.md`

**Arquitetura:**
```
Client → API Gateway → [User Service, Product Service]
                ↓
         Eureka Server
                ↓
         Config Server
```

**Checkpoint Fase 2:**
- [ ] Aplicação Spring completa funcional
- [ ] Arquitetura de microservices implementada
- [ ] Todos os projetos testados
- [ ] Documentação técnica completa

---

## Fase 3: Docker (3-4 semanas)

**Objetivo:** Dominar containerização e otimização de imagens

### Semana 15-16: Docker Fundamentals

**Objetivos:**
- [ ] Dockerfile multi-stage para Java
- [ ] Layer caching e otimizações
- [ ] .dockerignore
- [ ] Health checks
- [ ] Distroless e Alpine images

**Projeto:**
```
projects/phase-3-docker/dockerfiles/
├── spring-boot.Dockerfile
├── spring-native.Dockerfile
├── quarkus-jvm.Dockerfile
├── quarkus-native.Dockerfile
└── best-practices.md
```

**Exemplo Dockerfile Otimizado:**
```dockerfile
# Stage 1: Build
FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /app
COPY pom.xml .
RUN mvn dependency:go-offline
COPY src ./src
RUN mvn clean package -DskipTests

# Stage 2: Runtime
FROM eclipse-temurin:21-jre-alpine
WORKDIR /app
COPY --from=build /app/target/*.jar app.jar
EXPOSE 8080
HEALTHCHECK CMD curl -f http://localhost:8080/actuator/health || exit 1
ENTRYPOINT ["java", "-jar", "app.jar"]
```

**Entregáveis:**
- [ ] Dockerfiles otimizados para Spring e Quarkus
- [ ] Comparativo de tamanho de imagens
- [ ] Build time benchmarks
- [ ] Documentação: `docs/03-docker/dockerfile-optimization.md`

---

### Semana 17-18: Docker Compose

**Objetivos:**
- [ ] Multi-container applications
- [ ] Networks e comunicação entre serviços
- [ ] Volumes para persistência
- [ ] Environment variables
- [ ] Profiles (dev, prod)

**Projeto:** Stack completa
```
projects/phase-3-docker/docker-compose/
├── docker-compose.yml
├── docker-compose.dev.yml
├── docker-compose.prod.yml
├── .env.example
└── nginx/
    └── nginx.conf
```

**docker-compose.yml exemplo:**
```yaml
version: '3.8'
services:
  postgres:
    image: postgres:16-alpine
    environment:
      POSTGRES_DB: myapp
      POSTGRES_USER: user
      POSTGRES_PASSWORD: pass
    volumes:
      - postgres_data:/var/lib/postgresql/data
    ports:
      - "5432:5432"
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U user"]
      interval: 10s
      timeout: 5s
      retries: 5
  
  redis:
    image: redis:7-alpine
    ports:
      - "6379:6379"
  
  app:
    build: .
    ports:
      - "8080:8080"
    depends_on:
      postgres:
        condition: service_healthy
      redis:
        condition: service_started
    environment:
      SPRING_DATASOURCE_URL: jdbc:postgresql://postgres:5432/myapp

volumes:
  postgres_data:
```

**Entregáveis:**
- [ ] Stack completa com banco, cache e app
- [ ] Profiles para diferentes ambientes
- [ ] Scripts de inicialização
- [ ] Documentação: `docs/03-docker/docker-compose.md`

**Checkpoint Fase 3:**
- [ ] Aplicação Spring totalmente containerizada
- [ ] Docker Compose funcional
- [ ] Imagens otimizadas

---

## Fase 4: Quarkus (4-5 semanas)

**Objetivo:** Dominar framework cloud-native

### Semana 19-20: Quarkus Basics

**Objetivos:**
- [ ] CDI (Contexts and Dependency Injection)
- [ ] Configuration (application.properties)
- [ ] REST Client
- [ ] Panache ORM (Active Record pattern)
- [ ] Dev Mode e Live Reload

**Projeto:** Recriar API do Spring em Quarkus
```
projects/phase-4-quarkus/quarkus-api/
├── src/main/java/
│   ├── resource/        # JAX-RS Resources
│   ├── service/
│   ├── entity/          # Panache Entities
│   └── dto/
├── src/test/java/
└── application.properties
```

**Entregáveis:**
- [ ] API REST equivalente à do Spring
- [ ] Testes com RestAssured
- [ ] Comparativo de complexidade de código
- [ ] Documentação: `docs/04-quarkus/quarkus-basics.md`

---

### Semana 21-22: Quarkus Native

**Objetivos:**
- [ ] GraalVM Native Image
- [ ] Build nativo
- [ ] Reflection configuration
- [ ] Otimizações de memória
- [ ] Comparativo JVM vs Native

**Projeto:**
```
quarkus-native/
├── src/
├── pom.xml              # Profile nativo
├── Dockerfile.native
└── benchmark/
    └── results.md
```

**Comandos:**
```bash
# Build nativo
./mvnw package -Pnative

# Build nativo com container
./mvnw package -Pnative -Dquarkus.native.container-build=true

# Executar
./target/*-runner
```

**Entregáveis:**
- [ ] Build nativo funcional
- [ ] Benchmarks detalhados (startup, memory, throughput)
- [ ] Análise de trade-offs
- [ ] Documentação: `docs/04-quarkus/native-build.md`

**Benchmarks Esperados:**
```
JVM Mode:
- Startup: 1-2s
- Memory: 150-250MB
- First Response: 200ms

Native Mode:
- Startup: 0.05s
- Memory: 50-100MB
- First Response: 50ms
```

---

### Semana 23: Quarkus Reactive

**Objetivos:**
- [ ] Mutiny (reactive programming)
- [ ] Reactive REST endpoints
- [ ] Reactive Database (Hibernate Reactive)
- [ ] Kafka integration
- [ ] Reactive Messaging

**Projeto:**
```
quarkus-reactive/
├── src/main/java/
│   ├── resource/
│   │   └── ReactiveResource.java
│   ├── service/
│   │   └── ReactiveService.java
│   └── messaging/
│       ├── Producer.java
│       └── Consumer.java
└── docker-compose.yml   # Kafka
```

**Entregáveis:**
- [ ] API reativa funcional
- [ ] Integração com Kafka
- [ ] Comparativo blocking vs non-blocking
- [ ] Documentação: `docs/04-quarkus/reactive.md`

**Checkpoint Fase 4:**
- [ ] Proficiência em Quarkus
- [ ] Build nativo dominado
- [ ] Comparativo completo Spring vs Quarkus
- [ ] Documentação: `docs/comparisons/spring-vs-quarkus.md`

---

## Fase 5: Kubernetes (6-8 semanas)

**Objetivo:** Orquestração e deployment em produção

### Semana 24-26: K8s Fundamentals

**Objetivos:**
- [ ] Arquitetura Kubernetes
- [ ] Pods, ReplicaSets, Deployments
- [ ] Services (ClusterIP, NodePort, LoadBalancer)
- [ ] ConfigMaps e Secrets
- [ ] Namespaces
- [ ] Labels e Selectors

**Projeto:**
```
projects/phase-5-kubernetes/manifests/
├── namespace.yaml
├── configmap.yaml
├── secret.yaml
├── deployment.yaml
├── service.yaml
└── ingress.yaml
```

**deployment.yaml exemplo:**
```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: spring-app
  namespace: production
spec:
  replicas: 3
  selector:
    matchLabels:
      app: spring-app
  template:
    metadata:
      labels:
        app: spring-app
    spec:
      containers:
      - name: app
        image: myregistry/spring-app:1.0.0
        ports:
        - containerPort: 8080
        env:
        - name: SPRING_PROFILES_ACTIVE
          value: prod
        envFrom:
        - configMapRef:
            name: app-config
        - secretRef:
            name: app-secrets
        resources:
          requests:
            memory: "256Mi"
            cpu: "500m"
          limits:
            memory: "512Mi"
            cpu: "1000m"
        livenessProbe:
          httpGet:
            path: /actuator/health/liveness
            port: 8080
          initialDelaySeconds: 30
        readinessProbe:
          httpGet:
            path: /actuator/health/readiness
            port: 8080
          initialDelaySeconds: 10
```

**Entregáveis:**
- [ ] Aplicação Spring rodando em Minikube/Kind
- [ ] Aplicação Quarkus rodando em K8s
- [ ] Manifests versionados
- [ ] Documentação: `docs/05-kubernetes/fundamentals.md`

---

### Semana 27-28: K8s Advanced

**Objetivos:**
- [ ] Ingress Controllers (NGINX)
- [ ] Persistent Volumes (PV/PVC)
- [ ] StatefulSets
- [ ] DaemonSets
- [ ] Jobs e CronJobs
- [ ] Horizontal Pod Autoscaler (HPA)
- [ ] Network Policies
- [ ] RBAC (Role-Based Access Control)

**Projeto:**
```
k8s-advanced/
├── storage/
│   ├── pv.yaml
│   └── pvc.yaml
├── statefulset/
│   └── postgres-statefulset.yaml
├── hpa/
│   └── app-hpa.yaml
├── security/
│   ├── rbac.yaml
│   └── network-policy.yaml
└── jobs/
    └── db-migration-job.yaml
```

**Entregáveis:**
- [ ] Auto-scaling configurado
- [ ] Storage persistente
- [ ] Security policies implementadas
- [ ] Documentação: `docs/05-kubernetes/advanced.md`

---

### Semana 29-30: Helm Charts

**Objetivos:**
- [ ] Chart structure
- [ ] Templates e Values
- [ ] Helpers e Named Templates
- [ ] Hooks (pre-install, post-upgrade)
- [ ] Dependencies
- [ ] Chart Testing

**Projeto:**
```
helm-charts/
├── spring-app/
│   ├── Chart.yaml
│   ├── values.yaml
│   ├── values-dev.yaml
│   ├── values-prod.yaml
│   └── templates/
│       ├── deployment.yaml
│       ├── service.yaml
│       ├── ingress.yaml
│       ├── configmap.yaml
│       ├── secret.yaml
│       └── _helpers.tpl
└── quarkus-app/
    └── ...
```

**values.yaml exemplo:**
```yaml
replicaCount: 3

image:
  repository: myregistry/spring-app
  tag: "1.0.0"
  pullPolicy: IfNotPresent

service:
  type: ClusterIP
  port: 8080

ingress:
  enabled: true
  className: nginx
  hosts:
    - host: app.example.com
      paths:
        - path: /
          pathType: Prefix

resources:
  requests:
    memory: "256Mi"
    cpu: "500m"
  limits:
    memory: "512Mi"
    cpu: "1000m"

autoscaling:
  enabled: true
  minReplicas: 2
  maxReplicas: 10
  targetCPUUtilizationPercentage: 80
```

**Entregáveis:**
- [ ] Helm chart completo para Spring app
- [ ] Helm chart completo para Quarkus app
- [ ] Multi-environment support
- [ ] Documentação: `docs/05-kubernetes/helm.md`

**Comandos Helm:**
```bash
# Install
helm install myapp ./spring-app -f values-prod.yaml

# Upgrade
helm upgrade myapp ./spring-app

# Rollback
helm rollback myapp

# Uninstall
helm uninstall myapp
```

---

### Semana 31: Observability

**Objetivos:**
- [ ] Prometheus para métricas
- [ ] Grafana para visualização
- [ ] Loki para logs
- [ ] Jaeger para distributed tracing
- [ ] Alertmanager

**Projeto:**
```
observability/
├── prometheus/
│   ├── prometheus.yaml
│   └── alert-rules.yaml
├── grafana/
│   ├── dashboards/
│   │   ├── spring-dashboard.json
│   │   └── quarkus-dashboard.json
│   └── datasources.yaml
├── loki/
│   └── loki-config.yaml
└── jaeger/
    └── jaeger-deployment.yaml
```

**Stack de Observabilidade:**
```yaml
# Prometheus + Grafana + Loki + Jaeger
services:
  - Prometheus: Coleta métricas
  - Grafana: Dashboards
  - Loki: Agregação de logs
  - Promtail: Coleta logs
  - Jaeger: Tracing distribuído
```

**Entregáveis:**
- [ ] Stack de observabilidade completa
- [ ] Dashboards customizados
- [ ] Alerts configurados
- [ ] Documentação: `docs/05-kubernetes/observability.md`

**Checkpoint Fase 5:**
- [ ] Aplicações rodando em Kubernetes
- [ ] Helm charts funcionais
- [ ] Observabilidade completa

---

## Fase 6: Integração (4-6 semanas)

**Objetivo:** CI/CD e projeto final integrado

### Semana 32-34: CI/CD Pipeline

**Objetivos:**
- [ ] GitHub Actions para CI
- [ ] Build automatizado
- [ ] Testes automatizados
- [ ] Security scanning (Trivy, Snyk)
- [ ] Docker image build e push
- [ ] Deploy automatizado em K8s
- [ ] GitOps com ArgoCD (opcional)

**Projeto:**
```
.github/workflows/
├── spring-ci.yml
├── quarkus-ci.yml
├── docker-build.yml
├── k8s-deploy.yml
└── security-scan.yml
```

**spring-ci.yml exemplo:**
```yaml
name: Spring Boot CI/CD

on:
  push:
    branches: [ main, develop ]
    paths:
      - 'projects/phase-2-spring/**'
  pull_request:
    branches: [ main ]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      
      - name: Set up JDK 21
        uses: actions/setup-java@v4
        with:
          java-version: '21'
          distribution: 'temurin'
          cache: maven
      
      - name: Build with Maven
        run: ./mvnw clean verify
      
      - name: Run tests
        run: ./mvnw test
      
      - name: Code coverage
        run: ./mvnw jacoco:report
      
      - name: SonarCloud Scan
        uses: SonarSource/sonarcloud-github-action@master
        env:
          GITHUB_TOKEN: ${{ secrets.GITHUB_TOKEN }}
          SONAR_TOKEN: ${{ secrets.SONAR_TOKEN }}
  
  docker:
    needs: build
    runs-on: ubuntu-latest
    steps:
      - name: Build Docker image
        run: docker build -t myapp:${{ github.sha }} .
      
      - name: Security scan
        uses: aquasecurity/trivy-action@master
        with:
          image-ref: myapp:${{ github.sha }}
      
      - name: Push to registry
        run: |
          echo ${{ secrets.DOCKER_PASSWORD }} | docker login -u ${{ secrets.DOCKER_USERNAME }} --password-stdin
          docker push myapp:${{ github.sha }}
  
  deploy:
    needs: docker
    runs-on: ubuntu-latest
    if: github.ref == 'refs/heads/main'
    steps:
      - name: Deploy to Kubernetes
        run: |
          kubectl set image deployment/myapp myapp=myapp:${{ github.sha }}
```

**Entregáveis:**
- [ ] Pipeline CI/CD completo
- [ ] Deploy automatizado
- [ ] Security scanning integrado
- [ ] Documentação: `docs/06-integration/cicd.md`

---

### Semana 35-37: Projeto Final - E-commerce Microservices

**Objetivo:** Sistema completo usando toda a stack

**Arquitetura:**
```
ecommerce-full-stack/
├── backend/
│   ├── spring-services/
│   │   ├── user-service/        # Spring Boot
│   │   ├── order-service/       # Spring Boot
│   │   └── notification-service/ # Spring Boot
│   └── quarkus-services/
│       ├── product-service/      # Quarkus Native
│       ├── inventory-service/    # Quarkus Native
│       └── payment-service/      # Quarkus JVM
├── infrastructure/
│   ├── docker/
│   │   └── docker-compose.yml
│   ├── kubernetes/
│   │   ├── namespaces/
│   │   ├── deployments/
│   │   ├── services/
│   │   └── ingress/
│   └── helm/
│       └── ecommerce-chart/
├── observability/
│   ├── prometheus/
│   ├── grafana/
│   └── jaeger/
└── docs/
    ├── architecture.md
    ├── api-docs.md
    └── deployment.md
```

**Funcionalidades:**
- [ ] Cadastro de usuários (User Service)
- [ ] Catálogo de produtos (Product Service)
- [ ] Carrinho de compras (Order Service)
- [ ] Controle de estoque (Inventory Service)
- [ ] Processamento de pagamento (Payment Service)
- [ ] Notificações (Notification Service)
- [ ] API Gateway
- [ ] Service Discovery
- [ ] Event-driven com Kafka

**Tecnologias por Serviço:**
| Serviço | Framework | Database | Mensageria |
|---------|-----------|----------|------------|
| User | Spring Boot | PostgreSQL | Kafka |
| Order | Spring Boot | PostgreSQL | Kafka |
| Product | Quarkus Native | MongoDB | Kafka |
| Inventory | Quarkus Native | PostgreSQL | Kafka |
| Payment | Quarkus JVM | PostgreSQL | Kafka |
| Notification | Spring Boot | - | Kafka |

**Entregáveis:**
- [ ] Sistema completo funcional
- [ ] Deploy em Kubernetes local
- [ ] CI/CD pipeline
- [ ] Documentação completa
- [ ] Testes de carga
- [ ] Apresentação final (30min)

**Métricas de Sucesso:**
- [ ] 90%+ de cobertura de testes
- [ ] < 100ms latência média
- [ ] > 1000 req/s throughput
- [ ] 99.9% uptime
- [ ] Zero downtime deployment

**Checkpoint Final:**
- [ ] Todas as fases completas
- [ ] Documentação técnica completa
- [ ] Portfolio atualizado
- [ ] Blog posts sobre learnings (opcional)

---

## 📊 Milestones

### M1: Fundamentos (Semana 6)
**Critérios:**
- [ ] Proficiência em Java 21
- [ ] Git workflow estabelecido
- [ ] Build tools dominados

### M2: Spring Mastery (Semana 14)
**Critérios:**
- [ ] API REST completa implementada
- [ ] Microservices funcionais
- [ ] Security implementado

### M3: Containerização (Semana 18)
**Critérios:**
- [ ] Aplicações containerizadas
- [ ] Docker Compose funcional
- [ ] Imagens otimizadas

### M4: Quarkus Proficiency (Semana 23)
**Critérios:**
- [ ] API Quarkus funcional
- [ ] Build nativo dominado
- [ ] Comparativo Spring vs Quarkus completo

### M5: K8s Deployment (Semana 31)
**Critérios:**
- [ ] Deploy em Kubernetes
- [ ] Helm charts funcionais
- [ ] Observabilidade implementada

### M6: Sistema Completo (Semana 37)
**Critérios:**
- [ ] E-commerce microservices funcional
- [ ] CI/CD pipeline completo
- [ ] Documentação finalizada
- [ ] Apresentação final

---

## 📝 Atualização Semanal

**Template para atualização toda segunda-feira:**

### Semana X (DD/MM/YYYY - DD/MM/YYYY)

**Fase Atual:** [Fase X - Nome]

**Progresso:**
- [x] Item completado
- [ ] Item em progresso
- [ ] Item pendente

**Learnings da Semana:**
- Learning 1
- Learning 2
- Learning 3

**Desafios Encontrados:**
1. Desafio X
   - Solução: ...

**Próxima Semana:**
- [ ] Objetivo 1
- [ ] Objetivo 2

**Horas de Estudo:** XX horas

**Recursos Utilizados:**
- Recurso 1
- Recurso 2

---

## 📈 Tracking de Progresso

### Estatísticas Gerais

| Métrica | Valor |
|---------|-------|
| **Semanas Completadas** | 0 / 37 |
| **Fases Completadas** | 0 / 6 |
| **Projetos Finalizados** | 0 / 15+ |
| **Documentos Criados** | 0 / 50+ |
| **Horas de Estudo** | 0 / 300+ |

### Progresso por Fase

```
Fase 1: Fundamentos        [░░░░░░░░░░] 0%
Fase 2: Spring             [░░░░░░░░░░] 0%
Fase 3: Docker             [░░░░░░░░░░] 0%
Fase 4: Quarkus            [░░░░░░░░░░] 0%
Fase 5: Kubernetes         [░░░░░░░░░░] 0%
Fase 6: Integração         [░░░░░░░░░░] 0%
─────────────────────────────────────────
Total                      [░░░░░░░░░░] 0%
```

---

**Data de Início:** A definir  
**Última Atualização:** 20/10/2025  
**Status:** 🔜 Pronto para começar
