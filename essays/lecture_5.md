## Optimizing storage

## Question

Assume that you have a large database system that uses hard disks, flash storage and RAM in different parts of the system. In what situations would each storage method be the most optimal one to use in terms of cost and efficiency? Give a practical example for usage of each storage type. 

## Answer

Choosing optimal storage for large system is based on trade-off between cost, speed and its capacity. The three main types of storage, hard disks, flash storage, and RAM play a different role in achieving system's efficiency.

Using hard disks is logical when large volumes of data are accessed rarely or when latency can be tolerable. Their high capacity makes them ideal for archival purposes and long-term records that are queried rarely.

Flash storage is optimal for data that requires fast and frequent access with moderate capacity. SSDs have a significantly higher cost per GB than hard disks, but provide much lower latency and higher IOPS. They are well suited for “warm” data that is frequently queried, such as indexes, recent transactions, or operational data.

RAM is reserved for data that requires fastest access and is characterized by very high cost per GB and volatility. It is used for the absolute lowest latency and highest throughput. It is best used for “hot” data requiring immediate access, such as active sessions, temporary results, or in-memory databases.