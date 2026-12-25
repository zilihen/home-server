#!/usr/bin/env bash

set -Eeuo pipefail

#################
# Setting it up #
#################

# For Error handling
trap 'echo "ERROR: Script failed at line $LINENO. Aborting..."' ERR



#################
# Initial Check #
#################

if ! command -v docker >/dev/null 2>&1; then
  echo "docker is not installed."
  
  read -r -p "Install docker? [y/N]: " answer
 
  case "$answer" in [Yy])
    echo "Installing Docker..." 

    if ! command -v curl >/dev/null 2>&1; then
      echo "curl is required to install Docker." 
      exit 1
    fi
     
    if curl -fsSL https://get.docker.com | sudo sh; then 
      echo "Docker Installation Completed!"
    else
      echo "Docker Installation Failed. Aborting..."
      exit 1
    fi
    ;;
    *) 
    
    echo "Docker Installation Declined. Aborting..." 
    exit 1
  esac
fi 

# More checks
if ! command -v find >/dev/null 2>&1; then 
  echo "Command not found: find" 
  echo "Aborting..."
  exit 1
fi 

if ! docker compose version >/dev/null 2>&1; then 
  echo "Docker Compose unavailable. Check that it is installed or accessible. Aborting..."
  exit 1
fi


if ! docker -v >/dev/null 2>&1; then 
  echo "Docker unavailable. Check that it is installed or accessible. Aborting..." 
  exit 1 
fi 

echo "Docker and Docker Compose are avaliable. Continuing..." 

# Start looking for compose files. It typically follows a rigid structure.

STACK_ROOT="$(pwd -P)/docker"

declare -a PROJECT_DIRS=()
declare -a PROJECT_FILES=()

NETWORK_COMPOSE="$STACK_ROOT/compose.yaml"

if [[ ! -f "$NETWORK_COMPOSE" ]]; then 
  echo "Network Compose file not found: $NETWORK_COMPOSE"
  echo "Aborting..." 
  exit 1
fi

PROJECT_DIRS+=("$STACK_ROOT")
PROJECT_FILES+=("$NETWORK_COMPOSE")

# Discover all other Compose files
while IFS= read -r -d '' file; do
    [[ "$file" == "$NETWORK_COMPOSE" ]] && continue

    PROJECT_FILES+=("$file")
    PROJECT_DIRS+=("$(dirname "$file")")

done < <(
    find "$STACK_ROOT" \
        -type d \( -name .git \) -prune -o \
        -type f -name compose.yaml -print0
)

echo "Discovered Compose projects:"
echo "============================"

for file in "${PROJECT_FILES[@]}"; do
    echo "- ${file#"$STACK_ROOT"/}"
done

echo "============================="
echo "Total Compose file found ${#PROJECT_FILES[@]}"

read -r -p "Looks Good? [y/N]: " confirm

case "$confirm" in [yY])
  echo "Continuing to Deployment..." 
  ;;
  *)
  echo "Aborting..." 
  exit 1
esac

############################
# Validating Compose Files #
############################

echo "Validating Compose files..." 

for i in "${!PROJECT_FILES[@]}"; do
    echo "Validating: ${PROJECT_FILES[$i]}"
    docker compose \
        --project-directory "${PROJECT_DIRS[$i]}" \
        -f "${PROJECT_FILES[$i]}" \
        config -q
done

echo "Validating completed and passed."


##############
# Deployment #
##############
read -r -p "Deploy all discovered projects? [y/N]: " confirm

case "$confirm" in [yY])
  echo "Starting deployment..." 
  ;;
  *)
  echo "Deployment cancelled. Aborting..." 
  exit 1
esac
  
for i in "${!PROJECT_FILES[@]}"; do
    echo "Deploying: ${PROJECT_FILES[$i]}"
    docker compose \
        --project-directory "${PROJECT_DIRS[$i]}" \
        -f "${PROJECT_FILES[$i]}" \
        up -d
done

echo "All deployment commands completed."
echo "Container overview:"
docker ps -a
echo "==========================="
echo "Deployment script finished."
echo "==========================="
