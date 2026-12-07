
#!/bin/bash

# Update system packages
sudo yum update -y

# Install Apache, Nginx and Git
sudo yum install -y httpd nginx git

# Change Apache port from 80 to 8080
sudo sed -i 's/Listen 80/Listen 8080/' /etc/httpd/conf/httpd.conf

# Start Apache
sudo systemctl enable httpd
sudo systemctl start httpd

# Clone application
cd /tmp
git clone https://github.com/Dhanush0405418/service-booking-portal.git

# Deploy files
sudo cp -r service-booking-portal/* /var/www/html/

# Configure Nginx reverse proxy
sudo tee /etc/nginx/conf.d/booking.conf > /dev/null << 'EOF'
server {
    listen 80;
    server_name 13.203.121.49;

    location / {
        proxy_pass http://localhost:8080;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    }
}
EOF

# Start Nginx
sudo systemctl enable nginx
sudo systemctl restart nginx

# Set permissions
sudo chown -R apache:apache /var/www/html
sudo chmod -R 755 /var/www/html

# Deployment log
echo "Deployment completed" | sudo tee /home/ec2-user/deployment.log

echo "Deployment completed successfully!"
