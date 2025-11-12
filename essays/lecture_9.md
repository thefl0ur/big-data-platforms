## Consistent Hashing

## Question

Explain what is consistent hashing, how it works, what happens when you add or remove nodes and what are virtual nodes. 

## Answer

Consistent hashing is hashing technique designed to minimize data movement when nodes are added or removed from a distributed system as a cache or database clusters.

In traditional hashing, data items are assigned to nodes using a hash function, depending on N-variable - which is the number of nodes. When N changes, because of adding or removing, most of the keys have be remapped, leading to high reorganization costs. Consistent hashing solves this by mapping both nodes and data items to a “hash ring”, where each node is assigned one or more positions on the ring based on hashing its identifier, and each data item is assigned to the first node clockwise from its hash value.

When a node is added, it takes ownership of only a fraction of the keys from its successor on the ring. When a node is removed, its keys are reassigned to its successor and only part of the keys need to move, rather than all keys.

To improve load balancing, systems often use virtual nodes, which are multiple hash positions per physical node. Virtual nodes help to distribute data more evenly and make scaling smoother.
