# Bubbly — Chatting Application

Simple Java Swing chat application containing a `Server` and a `Client`.

## Prerequisites
- Java JDK 17+ (tested with JDK 23)
- Windows PowerShell (or any shell) for the provided scripts

## Build & run (quick)
1. Open a terminal in the project root:

```powershell
cd "D:\resume projects\Bubbly chat\Chatting Application"
```

2. Compile sources and copy resources (manual):

```powershell
# create classes folder
if (-not (Test-Path 'build\classes')) { New-Item -ItemType Directory -Path 'build\classes' | Out-Null }
# compile
javac -d build\classes src\chatting\application\*.java
# copy icons so ClassLoader can find them
robocopy .\src\icons .\build\classes\icons /E
```

3. Start the server (one terminal):

```powershell
java -cp build\classes chatting.application.Server
```

4. Start one or more clients (each in its own terminal):

```powershell
java -cp build\classes chatting.application.Client
```

## Run using bundled scripts (Windows)
- `run-server.bat` — compiles, copies icons, and starts the server.
- `run-client.bat` — compiles, copies icons, and starts one client.

Open separate terminals and run the scripts:

```powershell
.\run-server.bat
.\run-client.bat
.\run-client.bat  # start another client
```

## Packaging (optional)
Create distributable JAR(s):

```powershell
# make sure classes are compiled into build\classes
# create a single jar containing classes and resources
cd build\classes
jar --create --file ..\..\bubbly-all.jar -C . .
# run the jar (note: this app uses Swing; main class must be specified)
java -cp ..\..\bubbly-all.jar chatting.application.Server
```

If you prefer separate jars, build classes and use `jar` with `-C` to include only needed classes and a manifest file.

## Notes
- This project is a desktop Java Swing application; it is not a web app. To host a persistent server publicly, deploy the server code to a VPS or Platform-as-a-Service (Render, Heroku, DigitalOcean) and point clients to that host.
- Icons/resources are loaded via `ClassLoader.getSystemResource("icons/...")`; ensure `build\classes\icons` is present when running.

## Repository
Source pushed to: https://github.com/Mohitc069/Bubbly

---
If you want, I can (choose one):
- create GitHub Actions workflow to build on push,
- create `server.jar` and `client.jar` and add them as GitHub Release assets,
- or help convert this to a browser-based chat app for Vercel hosting.
