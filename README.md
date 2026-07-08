*This project has been created as part of the 42 curriculum by MehdiZ7.*

# Inception

## Description

**Inception** is a 42 School system administration project focused on building a complete web infrastructure using **Docker** and **Docker Compose**.

The main goal is to design and run a small production-like stack composed of isolated services, each in its own container, while following strict security and configuration rules.

A typical Inception setup includes:
- **NGINX** (with TLS) as the entry point and reverse proxy
- **WordPress + PHP-FPM** as the application service
- **MariaDB** as the database service
- **Persistent volumes** for data durability
- **A dedicated Docker network** for inter-container communication

This project is intended to develop practical skills in:
- containerization,
- service orchestration,
- secure configuration,
- data persistence,
- and infrastructure reproducibility.

### Project design choices and sources

The infrastructure is defined through:
- a `docker-compose.yml` file orchestrating all services,
- custom `Dockerfile`s for each service,
- startup scripts and service-level configuration files (NGINX, WordPress, MariaDB),
- and `.env`-based configuration for runtime parameters.

Main design choices:
- Build custom images instead of relying only on prebuilt defaults.
- Keep one main process per container for clarity and maintainability.
- Isolate services through Docker networking.
- Persist stateful data through Docker volumes.
- Separate sensitive information (secrets/passwords) from versioned source files.

---

## Docker-focused comparisons

### Virtual Machines vs Docker

- **Virtual Machines (VMs)** virtualize full operating systems with their own kernels through a hypervisor.
- **Docker containers** virtualize at the OS level and share the host kernel.

Why Docker is used here:
- faster startup,
- lower resource consumption,
- easier reproducibility,
- simpler service composition via Docker Compose.

VMs can provide stronger isolation in some contexts, but for Inception, Docker offers the right balance between isolation, speed, and developer productivity.

### Secrets vs Environment Variables

- **Environment variables** are convenient for non-sensitive configuration (ports, domain names, feature flags).
- **Secrets** are designed for sensitive values (database passwords, API tokens, credentials).

Good practice in Inception:
- avoid hardcoding credentials in images or repository files,
- keep sensitive values out of Git,
- use dedicated secret files/mechanisms when possible,
- limit secret exposure in logs and process listings.

### Docker Network vs Host Network

- **Docker bridge networks** isolate containers and provide internal DNS-based service discovery (by service name).
- **Host network mode** makes a container share the host network stack directly.

Why Docker network is preferred here:
- better isolation,
- reduced attack surface,
- cleaner inter-service communication,
- easier multi-service architecture management.

Host mode can be useful for specific performance/debug scenarios, but it removes an important layer of isolation.

### Docker Volumes vs Bind Mounts

- **Docker volumes** are managed by Docker and are ideal for persistent service data (database files, WordPress uploads).
- **Bind mounts** map a host path directly into a container and are often useful during development.

Why volumes are preferred in Inception:
- better portability,
- safer lifecycle management,
- cleaner separation from host filesystem layout,
- more production-oriented data persistence.

---

## Instructions

> Adapt paths/targets below to match your repository’s Makefile and compose files if needed.

### Prerequisites

- Docker Engine installed
- Docker Compose plugin available (`docker compose`)
- GNU Make
- A Linux environment (or equivalent) compatible with the project requirements

### Installation

1. Clone the repository:

```bash
git clone https://github.com/MehdiZ7/Inception.git
cd Inception
```

2. (If required by your setup) create/update your `.env` file with project variables.

3. Build and start the infrastructure:

```bash
make
```

or, depending on your Makefile:

```bash
make up
```

### Execution and management

Start services:

```bash
docker compose up -d --build
```

Stop services:

```bash
docker compose down
```

Stop services and remove volumes (⚠️ destructive for persisted data):

```bash
docker compose down -v
```

View running containers:

```bash
docker ps
```

View logs:

```bash
docker compose logs -f
```

### Suggested verification checklist

- NGINX is reachable through HTTPS.
- WordPress is served correctly.
- WordPress can connect to MariaDB.
- Data remains available after container restart (volume persistence).
- Containers communicate only through the configured Docker network.

---

## Resources

### Classic references

- Docker Docs: https://docs.docker.com/
- Docker Compose Docs: https://docs.docker.com/compose/
- NGINX Docs: https://nginx.org/en/docs/
- MariaDB Docs: https://mariadb.com/kb/en/documentation/
- WordPress Docs: https://developer.wordpress.org/
- OWASP (security good practices): https://owasp.org/

### How AI was used in this project

AI tools were used as **assistant support**, not as a substitute for understanding:

- clarifying Docker/Compose concepts,
- suggesting README structure and wording,
- improving technical explanations and comparisons,
- proofreading English and formatting.

All architecture decisions, implementation, configuration, debugging, and validation were reviewed and performed by the project author.

---

## Additional notes

If you want to learn more about the project context, check:
- the official 42 Inception subject (if available in your intranet/cursus resources),
- Docker best practices on image construction and container security,
- reverse proxy and TLS hardening guides.
