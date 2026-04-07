# من سيربح المليون - Who Will Win The Million

A modern JavaFX-based quiz game featuring Islamic questions, inspired by the popular "Who Wants to Be a Millionaire" game show.

**العربية**: لعبة أسئلة وأجوبة مبنية باستخدام JavaFX تتضمن أسئلة إسلامية متنوعة، مستوحاة من برنامج "من سيربح المليون".

## Features

- **Interactive Quiz Game**: Answer 100 Islamic questions to win the million
- **Sound Effects**: Engaging audio feedback for correct/incorrect answers
- **Beautiful UI**: Modern JavaFX interface with Arabic support
- **Lifelines**: Phone-a-friend and 50/50 lifelines
- **Score Tracking**: Keep track of your progress and winnings

## Prerequisites

- **Java 17 or higher**
- **Maven 3.9+** (for building)
- **Git** (for cloning)

## Quick Start

### Option 1: Build from Source (Recommended)

1. **Clone the repository**:
```bash
git clone https://github.com/Asoomkamel/who-will-win-the-million-project.git
cd who-will-win-the-million-project
```

2. **Build the project**:
```bash
mvn clean package
```

3. **Run the game**:
```bash
mvn javafx:run
```

Or run the JAR directly:
```bash
java -jar target/who-will-win-the-million.jar
```

### Option 2: Docker

1. **Build the Docker image**:
```bash
docker build -t who-will-win-the-million .
```

2. **Run the container** (with display support):
```bash
docker run --rm -e DISPLAY=$DISPLAY -v /tmp/.X11-unix:/tmp/.X11-unix who-will-win-the-million
```

### Option 3: Download Pre-built JAR

Download the latest release from the [Releases](https://github.com/Asoomkamel/who-will-win-the-million-project/releases) page and run:
```bash
java -jar who-will-win-the-million.jar
```

## Project Structure

```
who-will-win-the-million-project/
├── pom.xml                          # Maven configuration
├── Dockerfile                       # Docker containerization
├── .gitignore                       # Git ignore rules
├── README.md                        # This file
├── DEPLOYMENT.md                    # Deployment guide
├── src/
│   └── main/
│       ├── java/                    # Java source files
│       │   ├── Main.java            # Application entry point
│       │   ├── GamePane.java        # Game UI
│       │   ├── MenuPane.java        # Menu UI
│       │   ├── Questions.java       # Question management
│       │   └── ...                  # Other classes
│       └── resources/
│           └── res/
│               ├── images/          # Game images
│               ├── sounds/          # Game audio
│               └── fonts/           # Custom fonts
└── source-code/                     # Original NetBeans project (legacy)
```

## How to Play

1. **Start the Game**: Launch the application to see the main menu
2. **Read Questions**: Each question has 4 possible answers
3. **Select Answer**: Click on your chosen answer
4. **Use Lifelines**: You have two lifelines:
   - **50/50**: Removes two incorrect answers
   - **Phone a Friend**: Get a hint from a friend
5. **Win the Million**: Answer all 100 questions correctly to win!

## Game Questions

The game includes 100 Islamic questions covering:
- Prophet Muhammad's life and teachings
- Islamic history and events
- Quranic knowledge
- Islamic geography and landmarks

Questions are loaded from the `Questions.java` class. To modify questions, edit this file and rebuild.

## Building & Development

### Prerequisites for Development

- Java Development Kit (JDK) 17+
- Maven 3.9+
- Git

### Build Commands

```bash
# Clean build
mvn clean package

# Run with Maven
mvn javafx:run

# Run tests (if added)
mvn test

# Create executable JAR
mvn clean package -DskipTests

# Build Docker image
docker build -t who-will-win-the-million:latest .
```

## Deployment

### Local Deployment

```bash
java -jar target/who-will-win-the-million.jar
```

### Docker Deployment

```bash
docker build -t who-will-win-the-million .
docker run -it who-will-win-the-million
```

### Native Installers (Optional)

To create native installers for Windows, macOS, and Linux:

```bash
mvn clean package -Pnative
```

This requires additional setup. See [DEPLOYMENT.md](DEPLOYMENT.md) for details.

## Troubleshooting

### JavaFX Not Found
Ensure you have Java 17+ installed and Maven can download JavaFX dependencies:
```bash
mvn dependency:resolve
```

### Display Issues on Linux
If running in Docker or headless environment, ensure X11 forwarding is enabled:
```bash
docker run -e DISPLAY=$DISPLAY -v /tmp/.X11-unix:/tmp/.X11-unix who-will-win-the-million
```

### Build Failures
Clean and rebuild:
```bash
mvn clean install -U
```

## Contributing

We welcome contributions! Here's how to help:

1. **Fork the repository**
2. **Create a feature branch** (`git checkout -b feature/amazing-feature`)
3. **Commit your changes** (`git commit -m 'Add amazing feature'`)
4. **Push to the branch** (`git push origin feature/amazing-feature`)
5. **Open a Pull Request**

### Areas for Contribution

- Add more questions
- Improve UI/UX design
- Add new languages
- Optimize performance
- Add unit tests
- Improve documentation

## Future Enhancements

- [ ] Multiplayer mode
- [ ] Difficulty levels
- [ ] Leaderboard system
- [ ] Mobile version (JavaFX Mobile)
- [ ] Web version (using GraalVM)
- [ ] Question database with API backend
- [ ] User profiles and statistics
- [ ] Custom question sets

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Credits

- **Original Developer**: Mhamad (Asoomkamel)
- **Inspired by**: "Who Wants to Be a Millionaire" TV show
- **Built with**: JavaFX, Maven

## Support

For issues, questions, or suggestions:
- Open an [Issue](https://github.com/Asoomkamel/who-will-win-the-million-project/issues)
- Check existing [Discussions](https://github.com/Asoomkamel/who-will-win-the-million-project/discussions)

## Changelog

### Version 1.0.0
- Migrated from NetBeans Ant to Maven
- Updated to JavaFX 21
- Updated to Java 17
- Added Docker support
- Improved project structure
- Enhanced documentation

---

**Made with ❤️ for the community**

**صُنع بـ ❤️ للمجتمع**
