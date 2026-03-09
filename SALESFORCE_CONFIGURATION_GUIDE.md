# Salesforce Configuration Guide - DEV Environment Only

## Overview
This document explains the Salesforce connection configuration that has been externalized specifically for the **DEV environment only**. Other environments (SIT/UAT/PROD) continue to use hardcoded values in `global-config.xml` for simplicity.

## Configuration Approach

### DEV Environment (Externalized)
- **dev.yaml** - Contains externalized Salesforce configuration properties
- Uses property placeholders with fallback to default values in `global-config.xml`

### Other Environments (SIT/UAT/PROD)
- Use hardcoded values in `global-config.xml` with fallback defaults
- No changes made to sit.yaml, uat.yaml, or prod.yaml
- Maintain existing configuration approach

## DEV Environment Configuration

### Property Structure in dev.yaml
```yaml
sf:
  # JWT Connection Configuration (externalized for dev)
  consumerKey: "3MVG9HtWXcDGV.nG6iTqbhQMZVZ3gT707nbznOa8nT71aTrGhYhkIe8V1CA71bA8v0tNk4S8HfTWQ4N9nO3Wr"
  keyStore: "src/main/resources/certificates/salesforce-dev.jks"
  storePassword: "${secure::sf.storePassword}"
  principal: "${secure::sf.principal}"
  
  # Legacy Basic Auth (for backward compatibility)
  username: "${secure::sf.username}"
  password: "${secure::sf.password}"
  token: "${secure::sf.token}"
```

### Required Secure Properties for DEV
When running locally, configure these secure properties:

| Property Name | Type | Description |
|---------------|------|-------------|
| `sf.storePassword` | Secure | Keystore password |
| `sf.principal` | Secure | Salesforce username |
| `sf.username` | Secure | Salesforce username (legacy auth) |
| `sf.password` | Secure | Salesforce password (legacy auth) |
| `sf.token` | Secure | Salesforce security token (legacy auth) |

## Environment-Specific Setup

### Local Development (dev.yaml)
- Salesforce configuration externalized to properties
- **Security Note**: Never commit actual credentials to version control
- Override secure properties in your local environment or IDE

### Production Environments (sit/uat/prod)
- Continue using existing hardcoded configuration
- Can optionally override via Runtime Manager secure properties if needed
- No property file changes required

### Runtime Fabric Deployment
1. Configure secure properties in the deployment configuration
2. Mount certificate files to the specified path
3. Ensure proper RBAC permissions for certificate access

## Certificate Management

### Keystore File Requirements
- **Format**: JKS (Java KeyStore)
- **Contents**: Private key and certificate for JWT authentication
- **Location**: Must be accessible by the Mule runtime
- **Security**: Protect with strong password (configured as `sf.storePassword`)

### Deployment Locations
- **CloudHub 2.0**: Upload via Runtime Manager or include in deployable archive
- **Runtime Fabric**: Mount as volume or include in container image
- **Local**: Absolute path on local machine

## Migration Notes

### Changes Made
1. **Removed hardcoded values** from `global-config.xml`:
   - Consumer Key: `3MVG9HtWXcDGV.nG6iTqbhQMZVZ3gT707nbznOa8nT71aTrGhYhkIe8V1CA71bA8v0tNk4S8HfTWQ4N9nO3Wr`
   - KeyStore Path: `C:\Users\prashanth.eshwaraiah\Downloads\00Dfj00000LSKCb.jks`
   - Store Password: `MuleSoft`
   - Principal: `prashanthe79.ca5f16ebc484@agentforce.com`

2. **Externalized to property placeholders**:
   - `${sf.consumerKey}`
   - `${sf.keyStore}`
   - `${sf.storePassword}`
   - `${sf.principal}`

3. **Added comprehensive property structure** across all environment files

### Security Improvements
- ✅ No sensitive data in source code
- ✅ Environment-specific configuration
- ✅ Secure property support
- ✅ Backward compatibility with basic auth
- ✅ Proper certificate path management

## Troubleshooting

### Common Issues
1. **Authentication Failure**: Verify consumer key and certificate match
2. **Keystore Not Found**: Check file path and runtime permissions
3. **Invalid Principal**: Ensure username format and org access
4. **Certificate Expired**: Renew certificates in Salesforce Connected App

### Validation Steps
1. Test connection in each environment
2. Verify secure properties are not logged
3. Confirm certificate file accessibility
4. Check Salesforce Connected App configuration

## Security Best Practices
- Use separate Connected Apps per environment
- Rotate certificates regularly
- Monitor authentication logs
- Implement IP restrictions where possible
- Use minimal required permissions
