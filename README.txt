Employee Management System — Dockerfiles & Ansible Playbook Templates ZIP

This archive does NOT contain the raw files from the remote GitHub repos (to avoid rate/permission issues).
Instead it provides a simple script (fetch-repos.sh) that will:
  1. Clone the two GitHub repositories referenced by the user:
     - https://github.com/suneethabulla/Employee-Management-System
     - https://github.com/srithars/Sample-Ansible-Playbook-template
  2. Copy the frontend/backend Dockerfiles and the Ansible playbook templates into ./collected_files/

Usage:
  - On a machine with git and curl/wget (Linux/macOS):
      chmod +x fetch-repos.sh
      ./fetch-repos.sh

After running the script, you'll find the gathered files in ./collected_files/

If you prefer, you can open the GitHub URLs directly in your browser and download individual files:
  - https://github.com/suneethabulla/Employee-Management-System
  - https://github.com/srithars/Sample-Ansible-Playbook-template

If you want me to produce the actual Dockerfile and playbook contents directly inside the zip (instead of a download script), reply and I will fetch them and recreate a zip containing the raw files.
