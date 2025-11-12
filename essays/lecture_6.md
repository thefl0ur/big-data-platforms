## CA, CP and AP systems

## Question

Give an example on one of CA, CP or AP class systems, how and why they are used and some of their trade-offs compared to the other classes of systems.

## Answer

Brewer’s CAP Theorem tells us that it is impossible to create a distributed system that is at the same time satisfies all three CAP properties: consistency, availability and partition tolerance. Because of that, real world systems have to set priorities and deal with this limitation. That creates next types of systems: CA, CP, AP.

An example of a CA system, with priority of consistency and availability, can be a traditional relational database as MySQL or PostgreSQL, deployed on a single server. These systems ensure that every transaction follows the ACID principles and guaranteeing that all users see the same data at any given time. Additionally, they provide high availability as long as the system remains connected and no partition occurs.

This types of systems used to dominate for a long time and commonly used in applications where data accuracy and reliability are critical. For example, financial, banking systems, e-commerce databases depend on CA systems to ensure that every operation is executed precisely once and reflects immediately in the database.

Also, their simplicity for implementation, comparing to other types of systems and programmings against them, can be named as their strong sides.

The main trade-off of this systems is their lack of partition tolerance. When a network partition occurs, when some nodes become unreachable, the system cannot guarantee both consistency and availability simultaneously. Typically, it chooses to remain consistent by rejecting requests that could compromise data integrity, resulting in temporary unavailability.

While CA systems suits well for a stable environments, they are less suitable for large, distributed systems where network failures are inevitable. Because of that, CA systems have very limited scalability potential, which also results in high latency if clients are not geographically close.