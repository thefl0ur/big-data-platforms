## The difference between RDDs and DataFrames

### Question

Explain the difference between RDDs and DataFrames, and explain the problem with RDDs that DataFrames try to solve.

### Answer

RDDs and DataFrames are two storage organization strategies used in Apache Spark.

Both of them are immutable distributed collection of elements of data, with core difference in way of organizing it. RDD don't use an explicit schema, while DataFrames enforce schema and organize data into columns, like a table in a relational database.

With this change, DataFrame receive next improvements over RDDs:
 * access to the Catalyst optimizer,
 * access to SQL-like API.

RDDs are simply a collection of objects and without knowing its internal structure Spark can't optimize the operations on that data. This means that the developer is responsible for writing highly efficient code. This lack of a schema is the primary problem that DataFrames address. With access to information about internal structure of data, optimizer can be used for generating an optimized logical and physical query plan. This is a direct consequence of the schema introducing and is the main reason for their performance advantage over RDDs.
Another consequence of schema introduction is consistent API with high-level query language with familiar SQL-like syntax, which is the same regardless of using programming language.