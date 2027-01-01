# claudebox

Runs Claude Code in a Docker container that only sees the project folder.

## Setup

Needs Docker. On macOS: `brew install colima docker`, then `colima start`.

```bash
bash install.sh
```

Open a new terminal. On Linux with bash, add the alias to `~/.bashrc` yourself.

## Use

In your project folder:

```bash
claudebox            # builds the image on first run
claudebox --rebuild  # after Dockerfile changes, or to update Claude Code
```