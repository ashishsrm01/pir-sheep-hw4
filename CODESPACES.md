# Running in GitHub Codespaces

This guide will help you run the PIR SHEEP project in GitHub Codespaces.

## Initial Setup

1. **Push your code to GitHub** (see `GIT_SETUP.md` for instructions)

2. **Open in Codespaces**:
   - Go to your repository on GitHub
   - Click the green "Code" button
   - Select the "Codespaces" tab
   - Click "Create codespace on main"
   - Wait for the codespace to initialize (this may take a few minutes)

## Starting the SHEEP Server

The SHEEP server is a C++ application that needs to be built. The easiest way is using Docker Compose:

1. **Build and start the server**:
   ```bash
   cd SHEEP-master
   docker-compose build sheep-server
   docker-compose up -d sheep-server
   ```

2. **Wait for the server to start** (about 30-60 seconds):
   ```bash
   # Check if the server is running
   docker-compose ps
   ```

3. **Verify the server is accessible**:
   ```bash
   curl http://localhost:34568/SheepServer/context/
   ```
   You should see a JSON response with available encryption contexts.

## Running the PIR Demo

Once the server is running:

1. **Navigate to the project root**:
   ```bash
   cd /workspaces/$(basename $GITPOD_REPO_ROOT)
   # or just
   cd ..
   ```

2. **Run the PIR demo**:
   ```bash
   python hw4-3-pir_sheep.py
   ```

3. **Expected output**:
   ```
   Database contains 7 elements: [2, 4, 6, 8, 10, 1, 3]

   Retrieving each element from the database:

   Retrieving element at position 0:
     Selection vector: [1, 0, 0, 0, 0, 0, 0]
     Retrieved value: 2
     Expected value:  2
     Correct!
   ...
   ```

## Troubleshooting

### Server won't start

If the server fails to start:

1. **Check Docker logs**:
   ```bash
   cd SHEEP-master
   docker-compose logs sheep-server
   ```

2. **Rebuild the server**:
   ```bash
   docker-compose down
   docker-compose build --no-cache sheep-server
   docker-compose up -d sheep-server
   ```

### Connection errors

If you get "Cannot connect to SHEEP server":

1. **Verify the server is running**:
   ```bash
   docker-compose ps
   ```

2. **Check if port 34568 is forwarded**:
   - In Codespaces, check the "Ports" tab
   - Port 34568 should be listed and forwarded

3. **Test the connection**:
   ```bash
   curl http://localhost:34568/SheepServer/context/
   ```

### Python import errors

If you get import errors for `pysheep`:

1. **Reinstall the package**:
   ```bash
   pip install -e SHEEP-master/frontend
   ```

2. **Verify installation**:
   ```bash
   python -c "from pysheep import sheep_client; print('OK')"
   ```

## Using Multiple Terminals

In Codespaces, you can open multiple terminals:

1. **Terminal 1**: Keep the server running
   ```bash
   cd SHEEP-master
   docker-compose up sheep-server
   ```

2. **Terminal 2**: Run your PIR demo
   ```bash
   python hw4-3-pir_sheep.py
   ```

## Stopping the Server

To stop the SHEEP server:

```bash
cd SHEEP-master
docker-compose down
```

## Additional Resources

- SHEEP Documentation: See `SHEEP-master/README.md`
- SHEEP API: See `SHEEP-master/backend/API.md`
- SHEEP Client: See `SHEEP-master/frontend/CLIENT.md`

