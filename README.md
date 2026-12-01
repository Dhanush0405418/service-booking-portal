
# Online Service Booking Portal

ITTechGenie booking portal. Customers can book IT services and track the booking status. Built with OpenAI-assisted vibe coding, and deployed to AWS using Terraform, GitHub Actions, Apache and Nginx.

## Features
- IT services list, booking form, unique booking ID
- Dashboard with Pending, Confirmed, Completed, Cancelled statuses
- Duplicate active booking blocked (same service, date, slot)
- Update and cancel booking
- Data saved in browser localStorage, with input validation

## Architecture
```mermaid
flowchart LR
    A[Developer] -->|push / pull request| B[GitHub Repo]
    B --> C[GitHub Actions]
    C -->|npm test| D{Tests pass?}
    D -->|No| E[Deployment blocked]
    D -->|Yes| F[Deploy to AWS EC2]
    G[Terraform] -->|creates| H[VPC, Subnet, EC2, IAM, SSM]
    F --> H
    I[User Browser] -->|HTTP| J[Nginx - reverse proxy]
    J --> K[Apache - app server]
```

## Tech used
OpenAI (ChatGPT), HTML, CSS, JavaScript, Git, GitHub, GitHub Actions, Terraform, AWS EC2, IAM, Systems Manager, Apache, Nginx

## Run tests
`npm test`

## Branch rules
Work in feature branches, make a pull request, then merge to main.
