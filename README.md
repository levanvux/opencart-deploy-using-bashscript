# OpenCart Bash Automation

OpenCart repository: https://github.com/opencart/opencart.git

## Tasks

### Task 1 -- Deploy website

Deploy the OpenCart e-commerce system with required dependencies: - Web
server - Database - Runtime environment

Deployment is done using Docker.

### Task 2 -- Analysis

Analyze the OpenCart project and report: - Total files - Total
directories - File type distribution - number of files per extension -
total size per extension

### Task 3 -- Backup

Implement two types of backup:

- Full backup of the entire OpenCart project
- Backup only modified files since the last backup (Incremental backup)

## Requirements
```cpp
Docker 
Docker Compose 
Git 
Make
```

## Scripts
```cpp
deploy.sh
analyze.sh
full_backup.sh
incremental_backup.sh
````

## Execution Order
> **Note:** You must run `./deploy.sh` before the other three scripts.

```cpp
./deploy.sh
./analyze.sh
./full_backup.sh
./incremental_backup.sh
```

## Usage
```cpp
chmod +x deploy.sh analyze.sh full_backup.sh incremental_backup.sh

./deploy.sh
./analyze.sh
./full_backup.sh
./incremental_backup.sh
```

## Result

After deployment, OpenCart should be accessible at:
```cpp
http://localhost
```

Backup files will be stored in:
```cpp
backup/
```
