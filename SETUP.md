# Setup

Requirements are listed in [requirements.txt](requirements.txt).

```bash
git clone https://github.com/IITApurba/LATCH.IT.git
cd LATCH.IT
./setup.sh          # add --all for frontend, serverboard and proxy
npm run dev         # API on :3001, Mission Control on :3002
npm test
```

With `--all`, fill in `serverboard/.env` and `frontend/.env.local` before starting those apps.
See [docs/INSTALLATION.md](docs/INSTALLATION.md) for attaching Latch to a repository.
