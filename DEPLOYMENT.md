# Deployment Guide - Who Will Win The Million

This guide covers various deployment options for the game.

## Prerequisites

- Java 17 or higher
- Maven 3.9+ (for building from source)
- Docker (for containerized deployment)

## Local Development

### Setup

1. Clone the repository:
```bash
git clone https://github.com/Asoomkamel/who-will-win-the-million-project.git
cd who-will-win-the-million-project
```

2. Build the project:
```bash
mvn clean package
```

3. Run the game:
```bash
java -jar target/who-will-win-the-million.jar
```

Or use Maven directly:
```bash
mvn javafx:run
```

## Docker Deployment

### Build Docker Image

```bash
docker build -t who-will-win-the-million:latest .
```

### Run Container

**On Linux (with X11 display)**:
```bash
docker run -it \
  -e DISPLAY=$DISPLAY \
  -v /tmp/.X11-unix:/tmp/.X11-unix \
  who-will-win-the-million:latest
```

**On macOS**:
```bash
docker run -it \
  -e DISPLAY=docker.for.mac.localhost:0 \
  who-will-win-the-million:latest
```

**On Windows (with WSL2)**:
```bash
docker run -it ^
  -e DISPLAY=host.docker.internal:0 ^
  who-will-win-the-million:latest
```

## Building Executable JAR

### Standard JAR

```bash
mvn clean package
```

This creates `target/who-will-win-the-million.jar`

### Executable JAR (with dependencies)

The Maven Shade plugin creates an uber-JAR with all dependencies included:

```bash
mvn clean package
java -jar target/who-will-win-the-million.jar
```

## Native Installers (Advanced)

To create native installers for Windows, macOS, and Linux, use `jpackage`:

### Prerequisites

- Java 17+ with jpackage support
- Platform-specific tools:
  - **Windows**: WiX Toolset
  - **macOS**: Xcode Command Line Tools
  - **Linux**: fakeroot, binutils

### Build Native Installer

```bash
mvn clean package
jpackage --input target \
  --name "Who Will Win The Million" \
  --main-jar who-will-win-the-million.jar \
  --main-class Main \
  --type exe
```

## Continuous Deployment (GitHub Actions)

The project includes GitHub Actions workflows for automated building and releasing.

### Workflow Features

- Automatic builds on push to main branch
- Automated testing
- Release creation with JAR artifacts
- Docker image building and pushing

### Setup

1. Create repository secrets:
   - `DOCKER_USERNAME`: Docker Hub username
   - `DOCKER_PASSWORD`: Docker Hub password

2. Push to main branch to trigger workflows

## Performance Optimization

### Memory Settings

For systems with limited memory:

```bash
java -Xmx512m -jar target/who-will-win-the-million.jar
```

For systems with more memory:

```bash
java -Xmx2g -jar target/who-will-win-the-million.jar
```

### Display Performance

On systems with slow graphics:

```bash
java -Dprism.order=sw -jar target/who-will-win-the-million.jar
```

## Troubleshooting

### Issue: JavaFX Module Not Found

**Solution**: Ensure Java 17+ is installed and Maven can download dependencies:
```bash
mvn dependency:resolve
```

### Issue: Display Not Found (Linux/Docker)

**Solution**: Enable X11 forwarding:
```bash
docker run -e DISPLAY=$DISPLAY -v /tmp/.X11-unix:/tmp/.X11-unix who-will-win-the-million
```

### Issue: Out of Memory

**Solution**: Increase heap size:
```bash
java -Xmx1024m -jar target/who-will-win-the-million.jar
```

### Issue: Build Fails

**Solution**: Clean and rebuild:
```bash
mvn clean install -U
```

## Distribution

### GitHub Releases

1. Create a new release on GitHub
2. Upload the JAR file
3. Include build instructions in release notes

### Docker Hub

```bash
docker tag who-will-win-the-million:latest username/who-will-win-the-million:latest
docker push username/who-will-win-the-million:latest
```

## System Requirements

| Component | Minimum | Recommended |
|-----------|---------|-------------|
| Java | 17 | 21+ |
| RAM | 512 MB | 2 GB |
| Disk Space | 100 MB | 500 MB |
| Display | 800x600 | 1920x1080 |

## Support

For deployment issues, please open an issue on GitHub or contact the maintainers.
