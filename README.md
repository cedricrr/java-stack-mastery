# Java Stack Mastery 🚀

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Java](https://img.shields.io/badge/Java-21-orange.svg)](https://openjdk.org/)
[![Spring Boot](https://img.shields.io/badge/Spring%20Boot-3.x-green.svg)](https://spring.io/projects/spring-boot)
[![Quarkus](https://img.shields.io/badge/Quarkus-3.x-blue.svg)](https://quarkus.io/)

> Roadmap completo e evolutivo para dominar Spring Framework, Quarkus, Docker e Kubernetes

## 🎯 Objetivo

Criar uma base sólida e profissional em tecnologias Java modernas para desenvolvimento de aplicações cloud-native, documentando todo o processo de aprendizado de forma evolutiva e prática.

## 📚 Stack Tecnológica

| Categoria | Tecnologias |
|-----------|------------|
| **Backend** | Spring Boot 3.x, Quarkus 3.x |
| **Linguagem** | Java 21 (LTS) |
| **Build Tools** | Maven, Gradle |
| **Containerização** | Docker, Docker Compose |
| **Orquestração** | Kubernetes, Helm |
| **Bancos de Dados** | PostgreSQL, Redis |
| **Mensageria** | Apache Kafka |
| **Observabilidade** | Prometheus, Grafana, Loki, Jaeger |
| **CI/CD** | GitHub Actions |
| **Testes** | JUnit 5, Testcontainers, RestAssured |

## 🗺️ Roadmap

### 📖 [Ver Roadmap Completo](ROADMAP.md)

### Visão Geral das Fases

| Fase | Duração | Status | Tópicos Principais |
|------|---------|--------|-------------------|
| **1. Fundamentos** | 4-6 semanas | 🔜 | Java 21, Git, Maven/Gradle |
| **2. Spring Framework** | 6-8 semanas | ⏳ | Core, Boot, Data, Security, Cloud |
| **3. Docker** | 3-4 semanas | ⏳ | Containers, Compose, Otimizações |
| **4. Quarkus** | 4-5 semanas | ⏳ | CDI, Native, Reactive |
| **5. Kubernetes** | 6-8 semanas | ⏳ | K8s, Helm, Observabilidade |
| **6. Integração** | 4-6 semanas | ⏳ | CI/CD, Projeto Final |

**Legenda:** 🔜 Próximo | ⏳ Pendente | 🚧 Em Progresso | ✅ Completo

## 📂 Estrutura do Projeto

```
java-stack-mastery/
├── docs/                          # Documentação técnica
│   ├── 01-fundamentos/           # Java moderno, Git, Build tools
│   ├── 02-spring/                # Spring Framework completo
│   ├── 03-docker/                # Containerização
│   ├── 04-quarkus/               # Quarkus framework
│   ├── 05-kubernetes/            # Orquestração
│   ├── 06-integration/           # CI/CD e integração
│   └── comparisons/              # Comparativos técnicos
├── projects/                      # Projetos práticos
│   ├── phase-1-fundamentals/     # Projetos Java básicos
│   ├── phase-2-spring/           # APIs e microservices Spring
│   ├── phase-3-docker/           # Configurações Docker
│   ├── phase-4-quarkus/          # Projetos Quarkus
│   ├── phase-5-kubernetes/       # Manifests e Helm charts
│   └── phase-6-integration/      # Projeto final integrado
├── templates/                     # Templates reutilizáveis
├── scripts/                       # Scripts de automação
└── resources/                     # Recursos de estudo
```

## 🚀 Quick Start

### Pré-requisitos

- **Java 21** - [Download OpenJDK](https://adoptium.net/)
- **Maven 3.9+** ou **Gradle 8+**
- **Docker Desktop** - [Download](https://www.docker.com/products/docker-desktop)
- **Git** - [Download](https://git-scm.com/downloads)
- **IDE:** IntelliJ IDEA ou VS Code

### Clonar o Repositório

```bash
git clone https://github.com/seu-usuario/java-stack-mastery.git
cd java-stack-mastery
```

### Executar Projeto Spring Boot

```bash
cd projects/phase-2-spring/spring-boot-api
./mvnw spring-boot:run
```

### Executar Projeto Quarkus

```bash
cd projects/phase-4-quarkus/quarkus-api
./mvnw quarkus:dev
```

## 📊 Comparativos

### Spring Boot vs Quarkus

| Métrica | Spring Boot | Quarkus (JVM) | Quarkus (Native) |
|---------|-------------|---------------|------------------|
| **Tempo de Startup** | ~3-5s | ~1-2s | ~0.05s |
| **Uso de Memória** | ~300-500MB | ~150-250MB | ~50-100MB |
| **Throughput** | ~15k req/s | ~18k req/s | ~20k req/s |
| **First Response** | ~500ms | ~200ms | ~50ms |
| **Tamanho da Imagem** | ~300MB | ~250MB | ~50MB |

*Benchmarks baseados em API REST simples com PostgreSQL*

[Ver análise completa](docs/comparisons/spring-vs-quarkus.md)

### Quando Usar Cada Tecnologia

**Use Spring Boot quando:**
- ✅ Aplicações enterprise complexas
- ✅ Equipe já familiarizada com Spring
- ✅ Necessita de ecossistema maduro e extenso
- ✅ Migração de aplicações legadas
- ✅ Menos restrições de recursos

**Use Quarkus quando:**
- ✅ Microservices cloud-native
- ✅ Performance e startup críticos
- ✅ Otimização de custos de infraestrutura
- ✅ Ambientes serverless
- ✅ Build nativo necessário

## 🔬 Projetos Práticos

### Fase 2: Spring Framework
- **[spring-boot-api](projects/phase-2-spring/spring-boot-api/)** - API REST completa com CRUD
- **[spring-microservices](projects/phase-2-spring/spring-microservices/)** - Arquitetura de microservices
- **[spring-security-jwt](projects/phase-2-spring/spring-security-jwt/)** - Autenticação e autorização

### Fase 4: Quarkus
- **[quarkus-api](projects/phase-4-quarkus/quarkus-api/)** - API REST Quarkus
- **[quarkus-native](projects/phase-4-quarkus/quarkus-native/)** - Build nativo com GraalVM
- **[quarkus-reactive](projects/phase-4-quarkus/quarkus-reactive/)** - Programação reativa com Mutiny

### Fase 6: Projeto Final
- **[ecommerce-microservices](projects/phase-6-integration/ecommerce-full-stack/)** - Sistema completo de e-commerce

## 📖 Documentação

### Por Tópico

- **[Fundamentos](docs/01-fundamentos/)** - Java 21, Git avançado, Maven/Gradle
- **[Spring Framework](docs/02-spring/)** - Core, Boot, Data, Security, Cloud
- **[Docker](docs/03-docker/)** - Containerização e otimizações
- **[Quarkus](docs/04-quarkus/)** - Framework cloud-native
- **[Kubernetes](docs/05-kubernetes/)** - Orquestração e deployment
- **[Integração](docs/06-integration/)** - CI/CD e DevOps

### Comparações e Benchmarks

- [Spring vs Quarkus - Análise Completa](docs/comparisons/spring-vs-quarkus.md)
- [Performance Benchmarks](docs/comparisons/performance-benchmarks.md)
- [Matriz de Decisão](docs/comparisons/decision-matrix.md)

## 🛠️ Ferramentas e Ambiente

### Desenvolvimento Local

```bash
# Verificar versões instaladas
java -version
mvn -version
docker --version
kubectl version --client
```

### Ambientes Kubernetes

- **Desenvolvimento:** Minikube ou Kind
- **Produção:** AKS, EKS, GKE (simulado)

### IDEs Recomendadas

- **IntelliJ IDEA Ultimate** - Suporte completo para Spring e Quarkus
- **VS Code** - Com extensões Java, Spring Boot, Docker

## 📚 Recursos de Estudo

### Documentação Oficial

- [Spring Framework](https://spring.io/projects/spring-framework)
- [Spring Boot](https://spring.io/projects/spring-boot)
- [Quarkus](https://quarkus.io/guides/)
- [Docker](https://docs.docker.com/)
- [Kubernetes](https://kubernetes.io/docs/)

### Livros Recomendados

- [Ver lista completa](resources/books-courses.md)

### Cheat Sheets

- [Git Commands](resources/cheatsheets/git-cheatsheet.md)
- [Docker Commands](resources/cheatsheets/docker-cheatsheet.md)
- [Kubectl Commands](resources/cheatsheets/kubectl-cheatsheet.md)

## 🤝 Como Contribuir

Este é um repositório de estudo pessoal, mas sugestões são bem-vindas!

1. Fork o projeto
2. Crie uma branch para sua feature (`git checkout -b feature/nova-feature`)
3. Commit suas mudanças usando [Conventional Commits](https://www.conventionalcommits.org/)
4. Push para a branch (`git push origin feature/nova-feature`)
5. Abra um Pull Request

### Padrão de Commits

```bash
feat: adiciona nova funcionalidade
fix: corrige bug
docs: atualiza documentação
refactor: refatora código
test: adiciona testes
chore: atualiza dependências
ci: modifica CI/CD
```

## 📈 Progresso Atual

### Fase 1: Fundamentos (0%)
- [ ] Java 21 Features
- [ ] Git Avançado
- [ ] Maven/Gradle

### Fase 2: Spring Framework (0%)
- [ ] Spring Core & Boot
- [ ] Spring Data JPA
- [ ] Spring Security
- [ ] Spring Cloud

### Fase 3: Docker (0%)
- [ ] Docker Fundamentals
- [ ] Docker Compose
- [ ] Otimizações

### Fase 4: Quarkus (0%)
- [ ] Quarkus Basics
- [ ] Native Build
- [ ] Reactive Programming

### Fase 5: Kubernetes (0%)
- [ ] K8s Fundamentals
- [ ] Helm Charts
- [ ] Observabilidade

### Fase 6: Integração (0%)
- [ ] CI/CD Pipeline
- [ ] Projeto Final

## 📊 Estatísticas

- **Total de Fases:** 6
- **Duração Estimada:** 32-37 semanas
- **Projetos Práticos:** 15+
- **Documentos Técnicos:** 50+

## 📝 Licença

Este projeto está sob a licença MIT. Veja o arquivo [LICENSE](LICENSE) para mais detalhes.

## 👤 Autor

**Seu Nome**

- GitHub: [@seu-usuario](https://github.com/seu-usuario)
- LinkedIn: [Seu LinkedIn](https://linkedin.com/in/seu-perfil)
- Email: seu.email@exemplo.com

---

⭐ **Dê uma estrela se este projeto te ajudou!**

📌 **Última atualização:** Outubro 2025
