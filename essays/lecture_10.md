## Cloud and Open Source

## Question

Give examples of some of the open source projects implementing parts of cloud infrastructure and describe their main functionality and potential proprietary counterparts if such counterparts exist.

## Answer

There is a lot of open source projects, implementing parts of cloud infrastructure and providing alternatives to proprietary solutions. These projects allows to build private clouds, avoid vendor locking.

Let's look an 2 counterparts in event streaming field: Amazon Kinesis and Apache Kafka.
Amazon provide proprietary, fully managed event streaming platform, while Apache Kafka is an open-source project.

In it's core this projects do the same job, but due their nature they are different in how  they are managed.

Amazon's product is fully managed with minimal operational overhead, while Kafka have big operational overhead, as you have to manage brokers, scaling, patching by yourself.

Amazon's product is deeply integrated and tightly coupled to AWS and its ecosystem, While Kafka shines when it comes to open-source ecosystem and products. As open source solution, Kafka does not have any limitations and can be used on almost every platform - form cloud and VPS to local machines.

Also it is important to mention costs. For Kinesis, it is Pay-as-you-go based payment on shard-hours and data throughput. Kafka have no licensing cost, but have high operational cost - you have to have skilled engineers to make it work.

More than that, we should mention the fact, that Amazon also provide MSK: Amazon Managed Streaming for Apache Kafka - a fully managed AWS service that runs Apache Kafka. It provides some balance between operational consts (you pay for usage but can save on infra and labor) and significantly reduse risk of vendor locking.