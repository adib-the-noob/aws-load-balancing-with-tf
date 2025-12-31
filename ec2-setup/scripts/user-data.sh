#!/bin/bash
# Update system packages
yum update -y

# Install Apache web server
yum install -y httpd

# Start Apache
systemctl start httpd
systemctl enable httpd

# Create a styled web page
cat <<EOF > /var/www/html/index.html
<!DOCTYPE html>
<html>
<head>
    <title>EC2 Instance Info</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f4f4f4; text-align: center; margin-top: 50px; }
        .container { background: #fff; padding: 30px; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); display: inline-block; }
        h1 { color: #333; }
        .info { margin: 20px 0; font-size: 1.2em; }
    </style>
</head>
<body>
    <div class="container">
        <h1>EC2 Instance Information</h1>
        <div class="info">Hostname: $(hostname)</div>
        <div class="info">Instance ID: $(ec2-metadata --instance-id | cut -d ' ' -f 2)</div>
    </div>
</body>
</html>
EOF