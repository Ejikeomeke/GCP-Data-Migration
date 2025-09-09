# GCP Data Migration

Database Migration using Database Migration Service 

## Business Problem

Parch and Posey is a medium-sized company based in Lagos, Nigeria, specializing in the online retail of stationery and office supplies. They have experienced significant growth in recent years, leading to performance bottlenecks and scalability challenges with their aging on-premise PostgreSQL database. This database houses critical information including customer orders, inventory, product details, and shipping information.

Parch and Posey's on-premise PostgreSQL database is struggling to handle the increasing transaction volume during sales periods. This results in order processing delays, and occasional service disruptions, negatively impacting customer experience and leading to lost sales. The current infrastructure lacks the flexibility to scale quickly during promotional events and requires significant manual maintenance, diverting IT resources from strategic initiatives.

## Project Rationale

Parch & Posey is to migrate their PostgreSQL database to Google Cloud Platform's Cloud SQL to improve scalability, reliability, and reduce administrative overhead. This transition to a fully-managed service enables seamless integration with GCP's analytics tools while allowing their IT team to focus on core business innovation rather than database maintenance. The move positions them for future growth with cloud-native capabilities.

## Aim of the Project

* ImprovePerformance and Scalability
* Enhance Reliability and Availability
* Reduce Operational Overhead
* Enable Future Innovation


## Project Architecture
![Project Architecture](architecture.jpg)

## Tech Stack
1. PostgreSQL
2. Cloud SQL
3. Data Migration Service


## Project Workflow
1. PLANNING AND ASSESSMENT: Analyzed the current on-premise PostgreSQL database size, performance metrics, and dependencies. Defined the target Cloud SQL for PostgreSQL instance specifications.
2. NETWORK SETUP: Established secure and reliable network connectivity between Parch&Posey's server and the chosen GCP region.
3. DMS JOB CONFIG AND DATA DUMP: Provisioned a Database Migration Service (DMS) job, specifying the on-premise PostgreSQL instance as the source and the newly created Cloud SQL instance as the destination.
4. TESTING AND VALIDATION: Thoroughly tested the migrated database in Cloud SQL with a staging environment to ensure data integrity and application compatibility. 