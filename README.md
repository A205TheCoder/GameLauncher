# GameLauncher — My Game Hub

A modern, lightweight desktop game launcher built using C++, Qt 6 and QML. GameLauncher allows users to organize, customize and launch their PC games from a single application without switching between multiple launchers.

Developed as a Hack Club project by A205.

## Why I  Built this

-To easy access to game launcher gamers have don't have change to another launcher in order to play games.

## What was hard to built

-It was for the hovering background it was not changing and changing entire app not one section of app.


## Features

- Modern dark-themed user interface with purple accents.
- Centralized personal game library.
- Launch games directly from the application.
- Add custom game names, descriptions, logos and background posters.
- Dynamic background changes when hovering over games.
- Search and filter games.
- Mark games as favorites.
- View previously played games.
- Add and remove games without deleting installed game files.
- Automatic local JSON database creation and saving.
- No preinstalled sample games.
- No account or internet connection required for the launcher itself.

## Screenshot

![GameLauncher Screenshot](screenshots/GameLauncher.png)

## How I build this

| Technology | Purpose |
|---|---|
| C++20 | Core application and backend |
| Qt 6 | Desktop application framework |
| QML | User interface |
| Qt Quick Controls 2 | Interactive UI components |
| JSON | Local game database |
| CMake | Build configuration |
| Ninja | Build system |
| MinGW | C++ compiler |
| Visual Studio 2022 | Development environment |

## System Requirements

- Windows 10 or Windows 11 (64-bit)
- Qt 6.12.1 with MinGW 64-bit
- C++20-compatible compiler
- CMake 3.21 or newer
- Ninja
- Visual Studio 2022 or another compatible C++ IDE

Qt and the development tools are required for building the application from source.

## Installation and Build Instructions

### Step 1 — Download the project

Clone the GitHub repository or download the source code as a ZIP file.

Extract the project into your preferred directory.

### Step 2 — Install Qt

Download Qt from:

https://www.qt.io/download

Using the Qt installer, install the following components:

- Qt 6.12.1 MinGW 64-bit
- Compatible MinGW compiler
- CMake
- Ninja
- Qt Quick and QML components

### Step 3 — Configure the build environment

The default Qt installation path is:

`C:\Qt\6.12.1\mingw_64`

The default MinGW installation path is:

`C:\Qt\Tools\mingw1510_64`

If your installation paths are different, update the paths inside `build-vs.cmd`.

### Step 4 — Build the application

Open PowerShell inside the project directory and execute:

```powershell
.\build-vs.cmd Release build
```

Alternatively, open `GameLauncher.sln` in Visual Studio 2022, select Release and x64, and press Ctrl + Shift + B.

The build script configures CMake, compiles the application and deploys the required Qt dependencies.

### Step 5 — Run GameLauncher

Navigate to:

`build-vs\Release\`

Open:

`GameLauncher.exe`

The application will automatically create an empty game database on its first launch.

## How to Use

### Adding a Game

1. Open GameLauncher.
2. Click the + Add Game button.
3. Enter the name of your game.
4. Enter a description.
5. Browse and select the game's executable (.exe).
6. Select a custom game logo (optional).
7. Select a background poster (optional).
8. Click Add Game.

Your game will now appear in your library.

### Launching a Game

Click the PLAY button on a game card to launch the selected game.

### Adding Favorites

Click the star icon on a game card to add or remove it from your favorites.

Favorite games can be accessed through the Favorites tab.

### Dynamic Backgrounds

Hover over a game card to display its custom background poster.

### Removing a Game

1. Click the three-dot menu on a game card.
2. Select Remove from Library.
3. Confirm the removal.

Removing a game from GameLauncher does not uninstall the game or delete its files.

## Project Structure

```text
GameLauncher/
├── CMakeLists.txt
├── GameLauncher.sln
├── GameLauncher.vcxproj
├── build-vs.cmd
├── main.cpp
├── Main.qml
├── GameManager.h
├── GameManager.cpp
├── Launcher.h
├── Launcher.cpp
└── README.md
```

## How It Works

The application uses C++ for backend operations and QML for its graphical user interface.

GameManager handles game information, favorites, previously played games and database management.

Launcher handles executable launching and sets the appropriate working directory for each game.

All game information is stored locally in a JSON database. The application uses atomic file saving to reduce the risk of database corruption.

## Privacy

GameLauncher stores its game library locally on the user's computer.

The launcher does not require an online account, cloud database or external server.

## Why I Built This

I wanted to create a single application where users could organize their entire PC game collection with a customizable and modern interface.

Instead of relying on multiple game launchers, I wanted to build my own solution while improving my knowledge of C++, Qt, QML, desktop application development and software architecture.

This project also represents my transition from Python-based desktop application development to native C++ development.

## Future Roadmap

- Automatic installed game detection.
- Steam, Epic Games and GOG library integration.
- Game playtime tracking.
- Custom themes and accent colors.
- Game information editing.
- Import and export game libraries.
- Gamepad navigation.
- Improved animations and transitions.
- Windows installer.
- Linux support.

## Hack Club

This project was developed as part of my journey with Hack Club, a global community of teenage programmers, makers and technology enthusiasts.

Learn more about Hack Club:

https://hackclub.com

## Developer

**A205 — Abhinav**

C++ Developer | Game Developer | Hack Club Member

Built with C++, Qt and a passion for software development.

## Disclaimer

GameLauncher is an independent application and is not affiliated with Steam, Epic Games, GOG or any game publisher.

All game names, logos and artwork belong to their respective owners.

GameLauncher does not bypass DRM, licensing requirements or third-party launcher requirements.
