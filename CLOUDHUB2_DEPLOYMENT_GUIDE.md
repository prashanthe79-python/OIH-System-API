# CloudHub 2.0 Deployment Guide

This document provides instructions for deploying the OIH Salesforce System API to CloudHub 2.0.

## Prerequisites

1. **Anypoint Platform Account**: Ensure you have access to Anypoint Platform with CloudHub 2.0 permissions
2. **Environment Setup**: Have a target environment configured (Sandbox, Development, Production, etc.)
3. **Credentials**: Salesforce credentials (username, password, security token) for the target environment

## Deployment Steps

### 1. Build the Application

```bash
mvn clean package -DskipTests
```

This will create the deployable JAR file in the `target/` directory.

### 2. Manual Deployment via Anypoint Platform

1. **Login to Anypoint Platform**
   - Navigate to https://anypoint.mulesoft.com
   - Login with your credentials

2. **Access Runtime Manager**
   - Go to Runtime Manager
   - Select your target environment

3. **Deploy Application**
   - Click "Deploy Application"
   - Upload the JAR file from `target/oih-salesforce-system-api-1.0.0-mule-application.jar`
   - Configure the following settings:

#### Application Settings

- **Application Name**: `oih-salesforce-system-api`
- **Runtime Version**: `4.11.3` (or latest compatible)
- **Worker Size**: `0.1 vCores` (minimum for development)
- **Workers**: `1`

#### Environment Properties

Configure the following properties in the Runtime Manager:

```properties
# Environment
mule.env=prod

# Salesforce Credentials (REQUIRED - Replace with actual values)
sf.username=your-salesforce-username@domain.com
sf.password=your-salesforce-password
sf.token=your-salesforce-security-token

# HTTP Configuration
http.port=8081
```

**⚠️ IMPORTANT**: Never hardcode credentials in configuration files. Always set them as secure properties in Runtime Manager.

#### Secure Properties (Recommended)

For production deployments, use secure properties for sensitive data:

1. In Runtime Manager, go to Application Settings → Properties
2. Add secure properties:
   - `secure::sf.username`
   - `secure::sf.password` 
   - `secure::sf.token`

### 3. CloudHub 2.0 Specific Configuration

#### Networking
- **Domain**: Will be auto-generated as `oih-salesforce-system-api.cloudhub.io`
- **Port**: CloudHub 2.0 uses port 8081 by default (already configured)

#### Monitoring
- Enable monitoring and alerting in Runtime Manager
- Set up log levels as needed
- Configure insights for API analytics

### 4. CLI Deployment (Alternative)

You can also deploy using Anypoint CLI:

```bash
# Install Anypoint CLI
npm install -g anypoint-cli

# Login
anypoint-cli auth:login

# Deploy
anypoint-cli runtime-mgr:cloudhub-application:deploy \
  --applicationName oih-salesforce-system-api \
  --runtime 4.11.3 \
  --workerAmount 1 \
  --workerSize MICRO \
  --region us-east-2 \
  --property "mule.env=prod" \
  --property "secure::sf.username=your-username" \
  --property "secure::sf.password=your-password" \
  --property "secure::sf.token=your-token" \
  target/oih-salesforce-system-api-1.0.0-mule-application.jar
```

## Post-Deployment Verification

### 1. Application Health Check

Check the application status in Runtime Manager:
- Ensure the application is in "Started" status
- Monitor logs for any startup errors

### 2. API Testing

Test the deployed APIs:

```bash
# Get API Console URL
https://oih-salesforce-system-api.cloudhub.io/system/v1/salesforce/console/

# Test Salesforce API
curl -X POST https://oih-salesforce-system-api.cloudhub.io/system/v1/salesforce/orders \
  -H "Content-Type: application/json" \
  -H "X-Correlation-Id: test-123" \
  -d '{
    "orderId": "ORD-001",
    "email": "test@example.com",
    "firstName": "John",
    "lastName": "Doe",
    "company": "Test Company",
    "phone": "+1234567890",
    "totalAmount": 1000.00
  }'

# Test Country API
curl https://oih-salesforce-system-api.cloudhub.io/system/v1/country/US
```

### 3. Monitoring Setup

1. **Logs**: Monitor application logs in Runtime Manager
2. **Alerts**: Set up alerts for:
   - Application failures
   - High error rates
   - Performance degradation
3. **Dashboards**: Create monitoring dashboards for key metrics

## Environment-Specific Configuration

### Development Environment
- Use `dev.yaml` properties
- Lower retry settings
- Enhanced logging for debugging

### Production Environment
- Use `prod.yaml` properties
- Higher retry settings (5 retries, 5s intervals)
- Optimized logging levels
- Enable monitoring and alerting

## Troubleshooting

### Common Issues

1. **Salesforce Authentication Errors**
   - Verify username, password, and security token
   - Check IP restrictions in Salesforce
   - Ensure proper API permissions

2. **Port Configuration**
   - CloudHub 2.0 uses port 8081 automatically
   - No need to configure external ports

3. **Memory Issues**
   - Start with 0.1 vCores for development
   - Scale up to 0.2 or 0.5 vCores for production based on load

### Log Analysis

Monitor these log patterns:
- `[SF-SYS-API]` - Salesforce operations
- `[CTY-SYS-API]` - Country enrichment operations
- `ERROR` - Error conditions requiring attention
- `CorrelationId` - For request tracing

## Security Best Practices

1. **Never commit credentials** to source control
2. **Use secure properties** for all sensitive configuration
3. **Enable HTTPS only** (CloudHub 2.0 enforces this)
4. **Regular credential rotation** for Salesforce integration
5. **Monitor for suspicious activity** in application logs

## Scaling Guidelines

### Vertical Scaling
- 0.1 vCores: Development/Testing (up to 10 req/sec)
- 0.2 vCores: Light production (up to 50 req/sec)  
- 0.5 vCores: Production (up to 200 req/sec)

### Horizontal Scaling
- Enable multiple workers for high availability
- Use load balancing for traffic distribution

---

For additional support, refer to the [MuleSoft CloudHub 2.0 Documentation](https://docs.mulesoft.com/runtime-manager/cloudhub-2).
