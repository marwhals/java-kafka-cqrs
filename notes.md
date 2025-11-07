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