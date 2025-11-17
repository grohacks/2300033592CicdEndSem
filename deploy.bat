@echo off
echo Installing required Ansible collections...
ansible-galaxy collection install -r requirements.yml

echo Running HMS deployment...
ansible-playbook -i inventory deploy_hms.yml

echo Deployment completed!
echo Frontend will be available through Kubernetes service
echo Backend will be available at http://localhost:8081