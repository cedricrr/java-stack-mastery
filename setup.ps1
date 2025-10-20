# setup.ps1
Write-Host "🚀 Criando estrutura do projeto Java Stack Mastery..." -ForegroundColor Green

# Array com todas as pastas
$folders = @(
    "docs/01-fundamentos",
    "docs/02-spring",
    "docs/03-docker",
    "docs/04-quarkus",
    "docs/05-kubernetes",
    "docs/06-integration",
    "docs/comparisons",
    "projects/phase-1-fundamentals",
    "projects/phase-2-spring",
    "projects/phase-3-docker",
    "projects/phase-4-quarkus",
    "projects/phase-5-kubernetes",
    "projects/phase-6-integration",
    "templates",
    "scripts",
    "resources/cheatsheets",
    ".github/workflows"
)

# Criar todas as pastas
foreach ($folder in $folders) {
    New-Item -ItemType Directory -Force -Path $folder | Out-Null
    Write-Host "✅ Criado: $folder" -ForegroundColor Cyan
}

# Criar arquivos iniciais
Write-Host "`n📝 Criando arquivos base..." -ForegroundColor Green

# README.md
$readmeContent = @'
# Java Stack Mastery 🚀

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)]()

> Roadmap completo para dominar Spring Framework, Quarkus, Docker e Kubernetes

## 🎯 Objetivo

Criar uma base sólida em tecnologias Java modernas para projetos cloud-native, documentando todo o processo de aprendizado de forma evolutiva.

## 📚 Stack

- **Backend:** Spring Boot 3.x + Quarkus 3.x
- **Containerização:** Docker
- **Orquestração:** Kubernetes
- **Build:** Maven/Gradle
- **Linguagem:** Java 21

## 🗺️ Roadmap

### Fase 1: Fundamentos (4-6 semanas)
- [ ] Java Moderno (Records, Sealed Classes, Pattern Matching)
- [ ] Git Avançado
- [ ] Maven Multi-módulos

[Ver roadmap completo](ROADMAP.md)

## 📖 Documentação

- [Fundamentos](docs/01-fundamentos/)
- [Spring Framework](docs/02-spring/)
- [Docker](docs/03-docker/)
- [Quarkus](docs/04-quarkus/)
- [Kubernetes](docs/05-kubernetes/)
- [Integração](docs/06-integration/)
- [Comparações](docs/comparisons/)

## 🚀 Quick Start
```bash
# Clone o repositório
git clone https://github.com/seu-usuario/java-stack-mastery.git

# Setup ambiente
.\scripts\setup-dev-env.ps1
```

## 📊 Comparativos

| Métrica | Spring Boot | Quarkus Native |
|---------|-------------|----------------|
| Startup | ~3s | ~0.05s |
| Memória | ~300MB | ~50MB |
| Throughput | ~15k req/s | ~20k req/s |

[Ver análise completa](docs/comparisons/performance-benchmarks.md)

## 📈 Progresso

- [ ] Fase 1: Fundamentos (0%)
- [ ] Fase 2: Spring (0%)
- [ ] Fase 3: Docker (0%)
- [ ] Fase 4: Quarkus (0%)
- [ ] Fase 5: Kubernetes (0%)
- [ ] Fase 6: Integração (0%)

## 📝 Convenções

- **Commits:** [Conventional Commits](https://www.conventionalcommits.org/)
- **Branches:** feature/, bugfix/, docs/, refactor/
- **Docs:** Markdown

## 📄 Licença

MIT License

## 👤 Autor

**Seu Nome**
- GitHub: [@seu-usuario](https://github.com/seu-usuario)
'@

$readmeContent | Out-File -FilePath "README.md" -Encoding UTF8

# .gitignore
$gitignoreContent = @'
# Java
*.class
*.jar
*.war
*.ear
hs_err_pid*

# Maven
target/
pom.xml.tag
pom.xml.releaseBackup
pom.xml.versionsBackup
pom.xml.next
release.properties
dependency-reduced-pom.xml
buildNumber.properties
.mvn/timing.properties
.mvn/wrapper/maven-wrapper.jar

# Gradle
.gradle/
build/
!gradle-wrapper.jar

# IDE
.idea/
*.iml
*.iws
*.ipr
.vscode/
*.swp
*.bak
*.tmp
*.orig
*~.nib
.DS_Store
.project
.classpath
.settings/
.loadpath
.externalToolBuilders/

# Spring Boot
spring-boot-devtools.properties
application-local.yml
application-local.properties

# Docker
.docker/

# Kubernetes
*.kubeconfig
secrets/

# Logs
*.log
logs/

# OS
.DS_Store
Thumbs.db

# Environment
.env
.env.local
.env.*.local

# Quarkus
.quarkus/
'@

$gitignoreContent | Out-File -FilePath ".gitignore" -Encoding UTF8

# ROADMAP.md
$roadmapContent = @'
# Roadmap Detalhado

## 📅 Timeline Geral: 32-37 semanas

---

## Fase 1: Fundamentos Java Moderno (Semanas 1-6)

### Semana 1-2: Java 17+ Features

**Objetivos:**
- [ ] Records e Pattern Matching
- [ ] Sealed Classes
- [ ] Text Blocks
- [ ] Switch Expressions

**Entregáveis:**
- [ ] Projeto CLI com Java 17+
- [ ] Documentação: `docs/01-fundamentos/java-moderno.md`
- [ ] Exemplos: `projects/phase-1-fundamentals/java-17-features/`

**Recursos:**
- [JEP 395: Records](https://openjdk.org/jeps/395)
- [Java 17 Features](https://www.oracle.com/java/technologies/javase/17-relnote-issues.html)

### Semana 3-4: Git Avançado

**Objetivos:**
- [ ] GitFlow vs Trunk-based development
- [ ] Conventional Commits
- [ ] Git Hooks
- [ ] Rebase vs Merge

**Entregáveis:**
- [ ] Template de commit message
- [ ] Documentação: `docs/01-fundamentos/git-advanced.md`

### Semana 5-6: Build Tools

**Objetivos:**
- [ ] Maven multi-módulos
- [ ] Gradle Kotlin DSL
- [ ] Profiles e propriedades

**Entregáveis:**
- [ ] Projeto multi-módulo
- [ ] Documentação: `docs/01-fundamentos/maven-gradle.md`

---

## Fase 2: Spring Framework (Semanas 7-14)

### Semana 7-8: Spring Core + Boot

**Objetivos:**
- [ ] IoC e DI
- [ ] Bean Scopes
- [ ] Auto-configuration
- [ ] Properties e YAML

**Projeto:** Sistema de Cadastro Básico

**Entregáveis:**
- [ ] API REST CRUD
- [ ] Testes unitários
- [ ] Documentação: `docs/02-spring/spring-core.md`

### Semana 9-10: Spring Data JPA

**Objetivos:**
- [ ] Repositories
- [ ] Query Methods
- [ ] Specifications
- [ ] Auditing

**Entregáveis:**
- [ ] CRUD com PostgreSQL
- [ ] Migrations com Flyway
- [ ] Testes com Testcontainers

### Semana 11-12: Spring Security + JWT

**Objetivos:**
- [ ] Authentication
- [ ] Authorization
- [ ] JWT Token
- [ ] Method Security

**Entregáveis:**
- [ ] Sistema com Login/Logout
- [ ] Refresh Token
- [ ] Role-based access

### Semana 13-14: Spring Cloud Basics

**Objetivos:**
- [ ] Config Server
- [ ] Service Discovery
- [ ] API Gateway
- [ ] Circuit Breaker

---

## Fase 3: Docker (Semanas 15-18)

### Semana 15-16: Docker Fundamentals

**Objetivos:**
- [ ] Dockerfile otimizado
- [ ] Multi-stage builds
- [ ] Layer caching

### Semana 17-18: Docker Compose

**Objetivos:**
- [ ] Stack completa
- [ ] Networks e Volumes
- [ ] Health checks

---

## Fase 4: Quarkus (Semanas 19-23)

### Semana 19-20: Quarkus Basics

**Objetivos:**
- [ ] CDI
- [ ] Configuration
- [ ] REST Client
- [ ] Panache ORM

### Semana 21-22: Quarkus Native

**Objetivos:**
- [ ] GraalVM
- [ ] Build nativo
- [ ] Benchmarks

### Semana 23: Quarkus Reactive

**Objetivos:**
- [ ] Mutiny
- [ ] Reactive REST
- [ ] Kafka Integration

---

## Fase 5: Kubernetes (Semanas 24-31)

### Semana 24-26: K8s Fundamentals

**Objetivos:**
- [ ] Pods, Services, Deployments
- [ ] ConfigMaps e Secrets
- [ ] Namespaces

### Semana 27-28: K8s Advanced

**Objetivos:**
- [ ] Ingress
- [ ] Persistent Volumes
- [ ] HPA

### Semana 29-30: Helm

**Objetivos:**
- [ ] Chart structure
- [ ] Templates
- [ ] Values

### Semana 31: Observability

**Objetivos:**
- [ ] Prometheus
- [ ] Grafana
- [ ] Loki

---

## Fase 6: Integração (Semanas 32-37)

### Semana 32-34: CI/CD

**Objetivos:**
- [ ] GitHub Actions
- [ ] Build pipeline
- [ ] Deploy pipeline

### Semana 35-37: Projeto Final

**Projeto:** E-commerce Microservices

---

## 📊 Milestones

- [ ] **M1:** Java moderno dominado (Semana 6)
- [ ] **M2:** API Spring completa (Semana 14)
- [ ] **M3:** Containerização (Semana 18)
- [ ] **M4:** Quarkus proficiency (Semana 23)
- [ ] **M5:** K8s deployment (Semana 31)
- [ ] **M6:** Sistema completo (Semana 37)

---

**Última atualização:** 2025-10-20
'@

$roadmapContent | Out-File -FilePath "ROADMAP.md" -Encoding UTF8

Write-Host "✅ README.md criado" -ForegroundColor Cyan
Write-Host "✅ .gitignore criado" -ForegroundColor Cyan
Write-Host "✅ ROADMAP.md criado" -ForegroundColor Cyan

Write-Host "`n🎉 Estrutura criada com sucesso!" -ForegroundColor Green
Write-Host "`n📋 Próximos passos:" -ForegroundColor Yellow
Write-Host "1. git init" -ForegroundColor White
Write-Host "2. git add ." -ForegroundColor White
Write-Host "3. git commit -m 'feat: initial project structure'" -ForegroundColor White
Write-Host "4. git remote add origin https://github.com/seu-usuario/java-stack-mastery.git" -ForegroundColor White
Write-Host "5. git push -u origin main" -ForegroundColor White