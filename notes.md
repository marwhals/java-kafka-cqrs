# CQRS notes

---

## What is a Command?

- In CQRS that are three types of messages that are important
  - Commands
  - Events
  - Queries

A command is a combination of expressed intent.
In other words it describes something that you want to be done.
It also contains the information required to undertake action based on that intent.


----

## What is an Event?

- Events are objects that describe something that has happened in the application. A typical source of events is the aggregate. When something important has occurred within the aggregate, it will raise an event.
- Events are always named "in the past" verbs.

---

## The mediator pattern

- Behavioural Design Pattern
- Promotes loose coupling by preventing objects from referring to each other explicitly
- Simplifies communication between objects by introducing a single object known as the mediator that manages the distribution of messages amount other objects

[//]: # (TODO Add UML class diagram)

### Command Dispatching

[//]: # (TODO - add UML diagram)

---

## Aggregate

### What is an Aggregate?

- An aggregate is an entity or group of entities that is always kept in a consistent state. The Aggregate Root is the entity within the aggregate that is responsible for maintaining this consistent state.
- This makes the aggregate the primary building block for implementing a command model in any CQRS based application.

---

## Event Store

### What is an Event Store?

- An event store is a database that is used to store data as a sequence of immutable events over time.
- An event store is a key enabled of event sourcing and the following are key considerations when designing an event store
  - An Event Store must be an *append only store*, no update or delete operations should be allowed
  - Each event that is saved should represent the *version of state of an aggregate* at any given point in time.
  - Events should be *stored in chronological order*, and new events should be appended to the previous event
  - The state of the aggregate should be *recreatable by replaying the event store*
  - The event store should implement optimistic concurrency control.

---

## The Mediator Pattern Continued

[//]: # (TODO Add diagram)

---

## Event producer

### Kafka Producer

[//]: # (TODO add diagram)

- Kafka Cluster - consists of brokers
- Broker handle messages. Include 3+ to handle redundancy, load balancing and reliable failover. Usually runs in a container.
- Zookeeper manages the cluster ***
- Partition - topics are divided into partitions in kafka and they are replicated across brokers
  - Topic is a queue of events.

---

## Domain Driven Design

### Important DDD concepts

- Term domain driven design originated from Eric Evans in 2003
- An approach to structure software and model software in a way that matches the business domain
- It places the primary focus of a software project on the core area of the business (the core domain)
- Refers to problems as domains and aims to establish a common language to talk about these problems
- Describes independent problem areas as "Bounded Contexts"

### What is a Bounded Context

- It is an independent problem area
- Describes a logical boundary within which a particular model is defined and applicable
- Each bounded context correlates to a microservice
  - (e.g. Bank Account Microservice)

---

# Testing and debugging

Use either:
- @SpringBootTest and TestRestTemplate - Starts a server
- @AutoConfigureMockMvc - Uses mock HTTP requests
- Set up application loggers

---

# Mediator Pattern Recap

[//]: # (TODO - Make UML diagram)

