# Who Will Win the Million - Islamic Questions

## Description
This project is a JavaFX-based quiz game inspired by the popular "Who Wants to Be a Millionaire?" format, featuring Islamic questions. The game provides an interactive graphical user interface where players answer multiple-choice questions to progress and win virtual money. It includes various game elements such as lifelines, sound effects, and a dynamic question display.

## Features
-   **Interactive Quiz Gameplay**: Engage in a question-and-answer format with increasing difficulty.
-   **Islamic Questions**: A curated set of Islamic-themed questions.
-   **Lifelines**: Implementations of classic lifelines to assist players.
-   **Graphical User Interface (GUI)**: Built with JavaFX for a rich and interactive user experience.
-   **Sound Effects**: Incorporates audio cues for various game events.
-   **Dynamic Content**: Questions and answers are dynamically loaded and displayed.

## Project Structure
```
who-will-win-the-million-project/
├── output/                 # Contains the compiled game JAR file
│   └── game.jar
└── source-code/            # Source code and project configuration
    ├── build/              # Compiled Java classes
    ├── dist/               # Distribution files (JAR, HTML, JNLP)
    │   ├── web-files/
    │   └── who-will-win-the-million.jar
    ├── nbproject/          # NetBeans project files
    └── src/                # Main source directory
        ├── res/            # Resources like fonts, images, and sounds
        │   ├── fonts/
        │   ├── images/
        │   └── sounds/
        ├── AboutButtonShape.java
        ├── AboutPane.java
        ├── Answer.java     # Represents an answer to a question
        ├── GameAnswerButton.java
        ├── GamePane.java
        ├── GameQuestionShape.java
        ├── Main.java       # Main application entry point and UI setup
        ├── MenuItemShape.java
        ├── MenuPane.java
        ├── Question.java   # Represents a game question
        ├── Questions.java  # Manages the collection of game questions
        ├── ResultPane.java
        ├── ScreenBounds.java
        └── Sounds.java     # Manages sound effects within the game
```

## Technologies Used
-   **Java Development Kit (JDK)**
-   **JavaFX**: For building the graphical user interface.
-   **NetBeans IDE**: The project structure suggests development within NetBeans.

## How to Run
This project is a JavaFX application, likely developed and intended to be run via NetBeans IDE. To compile and run it:

1.  **Clone the repository**:
    ```bash
    git clone https://github.com/Asoomkamel/who-will-win-the-million-project.git
    cd who-will-win-the-million-project
    ```
2.  **Open with NetBeans**: If you have NetBeans IDE installed, you can open the `source-code` directory as a project.

3.  **Compile and Run from Command Line (Advanced)**:
    You can try to compile and run the application using `javac` and `java` commands, but JavaFX applications often require specific module paths. Assuming a standard setup:
    ```bash
    # Navigate to the source-code directory
    cd source-code

    # Compile Java files (you might need to specify JavaFX module path if not set up globally)
    # Example (adjust paths to your JavaFX SDK):
    # javac --module-path /path/to/javafx-sdk/lib --add-modules javafx.controls,javafx.fxml -d build/classes src/*.java src/res/fonts/*.ttf src/res/images/*.png src/res/sounds/*.mp3
    javac -d build/classes src/*.java

    # Run the application (adjust paths to your JavaFX SDK)
    # java --module-path /path/to/javafx-sdk/lib --add-modules javafx.controls,javafx.fxml -cp build/classes Main
    java -cp build/classes Main
    ```
    Alternatively, you can run the pre-built JAR file located in the `dist` folder:
    ```bash
    java -jar source-code/dist/who-will-win-the-million.jar
    ```
    Or the `game.jar` in the `output` folder:
    ```bash
    java -jar output/game.jar
    ```

**Note**: Running JavaFX applications from the command line can be complex due to module path requirements. Using an IDE like NetBeans is generally recommended for easier setup and execution. If you encounter issues, ensure your JavaFX SDK is correctly configured with your Java environment.
