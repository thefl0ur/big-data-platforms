## BigTable overview

## Question

Explain what are some of the performance characteristics of BigTable and what kinds of workloads it is suitable for.

## Answer

BigTable is a distributed storage system by Google designed for high performance, scalability and reliability. While it supports high read and write throughput at low latency, it is mostly optimized for write operations via sequential writes.

Its performance is defined by three key characteristics: low latency, linear scalability, and high throughput:
* By storing data in a sorted, distributed and compressed form, BigTable allows fast access and efficient queries. Data is stored in tablets, which are automatically split and distributed among servers, maintaining balanced load and quick response times.
* Can easily scale, allowing to handle petabytes of data without affecting performance. This scalability makes it suitable for both small applications and large enterprise systems. BigTable also uses automatic load balancing and fault tolerance, ensuring high availability and consistent performance.
* BigTable optimized for sequential write workloads, such as time-series data, where data is continuously appended. Because of this, BigTable can support thousands or even millions of writes per second. It also batches and compresses data, reducing the amount of I/O needed.

According to documentation and its design, this system is ideal for applications that need high throughput and scalability.
Here are some examples of use for BigTable:
* Time-series data, such as CPU and memory usage over time for multiple servers.
* Marketing data, such as purchase histories and customer preferences.
* Financial data, such as transaction histories, stock prices, and currency exchange rates.
* Internet of Things data, such as usage reports from energy meters and home appliances.
* Graph data, such as information about how users are connected to one another.

