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