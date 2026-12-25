# onegrc-lab-scan-target

**This repository is faulty on purpose.** It is a target for security scanners in a test lab. Nothing in it is used anywhere, nothing in it is deployed, and every name, address and key is invented. Do not copy code from here.

| File | Planted fault |
|---|---|
| `requirements.txt` | Two old packages with published weaknesses |
| `app/report.py` | A command and an SQL query built from user input |
| `app/settings.py` | An invented key written into the code |
| `Dockerfile` | An old base image, and it runs as root |
| `infra/main.tf` | A public storage bucket and a port open to everybody |

There is no workflow in it, so nothing runs by itself.
