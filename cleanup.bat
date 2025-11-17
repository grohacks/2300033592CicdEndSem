@echo off
echo Stopping and removing backend container...
docker stop hms-backend
docker rm hms-backend

echo Removing Docker images...
docker rmi hms-frontend:latest
docker rmi hms-backend:latest

echo Removing Kubernetes resources...
kubectl delete namespace hms

echo Cleanup completed!