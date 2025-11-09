# PIR (Private Information Retrieval) using SHEEP

This project implements a Private Information Retrieval (PIR) system using the SHEEP (Homomorphic Encryption Evaluation Platform) framework.

## Project Structure

- `hw4-3-pir_sheep.py` - Main PIR implementation script
- `hw4-3-START_SERVER.bat` - Windows batch script to start the SHEEP server
- `hw4-3-RUN_DEMO.bat` - Windows batch script to run the PIR demo
- `SHEEP-master/` - SHEEP framework directory
- `.devcontainer/` - GitHub Codespaces configuration

## Prerequisites

- Python 3.x
- SHEEP framework (included in `SHEEP-master/`)
- Docker (optional, for containerized deployment)

## Setup

### Local Setup

1. Install Python dependencies:
   ```bash
   pip install -e SHEEP-master/frontend
   ```

2. Start the SHEEP server:
   ```bash
   # On Windows:
   hw4-3-START_SERVER.bat
   
   # On Linux/Mac:
   python SHEEP-master/frontend/pysheep/sheep_client.py
   ```

3. Run the PIR demo:
   ```bash
   # On Windows:
   hw4-3-RUN_DEMO.bat
   
   # On Linux/Mac:
   python hw4-3-pir_sheep.py
   ```

### GitHub Codespaces Setup

This repository is configured to work with GitHub Codespaces. When you open the repository in Codespaces:

1. The devcontainer will automatically set up the environment
2. Dependencies should already be installed (via postCreateCommand)

3. Start the SHEEP server using Docker Compose:
   ```bash
   cd SHEEP-master
   docker-compose build sheep-server
   docker-compose up -d sheep-server
   ```
   This will start the server in the background on port 34568.

4. Verify the server is running:
   ```bash
   curl http://localhost:34568/SheepServer/context/
   ```
   You should see a JSON response with available contexts.

5. Run the PIR demo:
   ```bash
   cd ..
   python hw4-3-pir_sheep.py
   ```

6. To stop the server:
   ```bash
   cd SHEEP-master
   docker-compose down
   ```

## How It Works

The PIR implementation allows a client to retrieve an element from a database without the server learning which element was retrieved. The implementation:

1. Creates a selection vector (one-hot encoding) for the desired element
2. Uses homomorphic encryption to perform the retrieval privately
3. Returns the selected element without revealing the selection index

## Database

The default database contains: `[2, 4, 6, 8, 10, 1, 3]`

You can modify the database in the `main()` function of `hw4-3-pir_sheep.py`.

## Notes

- Make sure the SHEEP server is running on `http://localhost:34568/SheepServer` before running the demo
- The server must be running in a separate terminal/process
- Supported encryption contexts: SEAL_BFV, SEAL_CKKS, and others supported by SHEEP

