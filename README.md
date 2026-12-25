# Distributed Rate Limiter & API Gateway

A small learning scaffold with two Spring Boot applications:

- gateway — the future API gateway, listening on port 8080
- payment-service — the future downstream service, listening on port 8081

The gateway route, payment endpoint, authentication, and rate limiter are intentionally left for you to add by hand.

## Stack

- Java 21
- Spring Boot 3.5.16
- Spring Cloud 2025.0.3
- Spring Cloud Gateway Server WebFlux
- Docker Compose

Spring Cloud 2025.0.x is the release train for Spring Boot 3.5.x.

## Run

From this folder:

    docker compose up --build

The containers will start, but requests will not yet be routed because the gateway has no route configuration and the payment service has no controller. That is the first coding step.

Stop the containers with Ctrl+C, then run:

    docker compose down

## Learning sequence

1. Add a small payment endpoint to payment-service.
2. Add a route in gateway/src/main/resources/application.yml.
3. Send a request through the gateway and observe the route behavior.
4. Add authenticated account identity and a shared Redis token bucket.
5. Run multiple gateway instances against the same Redis state.
