# microservice-ecommerce-customers

## Introduction
This is a Spring Boot microservice project for the **eCommerce Payments Backend Service**.\
The service offers RESTful endpoints for incoming CRUD operations from the outside.\
It "talks" internally with other eCommerce services via event-driven async communication
using a Kafka broker.

> It also implements the **Circuit Breaker pattern** using **Spring Cloud Circuit Breaker** and 
> **Kafka Retries**.\
For further information, please check this [article](../docs/circuit-breaker.md).

Since this is an educational / portfolio project, it doesn't implement any kind of authentication.\
The project is meant to run exclusively on a local environment.

The customers database tables are being filled with customer data (name, address, payment infos) by a SQL
script. The script runs on application startup.\
The [H2 Console Web-App](http://localhost:9010/h2-console) can be opened in your internet browser.

For further information, please go to the documentation in the
[microservice-ecommerce-orders](https://github.com/wagner-wutzke/microservice-ecommerce-orders/README.md)
project.
