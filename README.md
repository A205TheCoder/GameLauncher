# GameLauncher — My Game Hub

My Game Hub is a desktop game launcher built using C++, Qt 6 and QML. It allows gamers to add, manage and launch their games from one place.

Developed by A205 as a Hack Club project.

## Why I Built This

I built this for easy access to games. Gamers have different launchers for different games, and I wanted to make an app where they don't have to keep switching between launchers to play their games.

## What was hard to built

The hardest part was making the background change when hovering over a game. Sometimes the background was not changing properly and was affecting the entire app.

I fixed this by making sure the background only gets cleared when the poster of that particular game is being displayed.

## Features

- You can add your own games and launch them.
- You can change the game name, description, logo and poster.
- When you hover over a game, its poster becomes the background.
- You can search for your games.
- You can add games to your favorites.
- You can see which games you played recently.
- Removing a game from the launcher won't uninstall it.
- Your game library is saved on your PC.
- You don't need an account or internet to use the launcher itself.
- There are no sample games. You can add your own games.

## Screenshot

![GameLauncher Screenshot](screenshots/GameLauncher.png)

## How I Built This

I used C++ for the backend of the application and Qt 6 with QML for making the user interface. I used JSON to save the game information so that the games stay in the library even after closing the app.

I used CLion as my IDE and CMake to build the application.

| Technology | What I used it for |
|---|---|
| C++ | Backend and game management |
| Qt 6 | Desktop application |
| QML | User interface |
| JSON | Saving game information |
| CMake | Building the project |
| CLion | Writing and debugging code |

## Requirements

To use the app, you just need a Windows 64-bit PC and the release files.

If you want to build the app yourself, you need:

- Qt 6
- A C++20 compiler
- CMake
- Ninja
- An IDE like CLion

You don't need Python or PySide6 because I built this version using C++.

## Installation

1. Go to the Releases section of this GitHub repository.
2. Download the latest release.
3. Extract the downloaded ZIP file.
4. Open `GameLauncher.exe`.
5. Add your games and start playing.

Don't remove the DLL files from the application folder because the app needs them to run.

## Building From Source

1. Download or clone this repository.
2. Open the project in CLion.
3. Make sure Qt 6 and your C++ compiler are installed.
4. Configure the project using CMake.
5. Build the project in Release mode.
6. Use `windeployqt` to include the required Qt files.

## Roadmap

In the future I want to add:

- A feature that finds installed games automatically.
- More themes so users can change how the launcher looks.
- A feature to see how many hours you played a game.
- Better animations.
- Support for Linux and macOS.
- An easier way to add games.

## Developer

Developed by A205.

Made as part of Hack Club.
