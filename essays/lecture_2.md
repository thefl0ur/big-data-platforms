## MapReduce side effects

### Question

Explain briefly what are side effects and why the map and reduce functions in MapReduce framework should be free of side effects.

### Answer

A side effect is an action that changes the execution environment during computation. If you call a function with a side effect twice with the same set of input arguments, it may happen that different values ​​are returned as a result.
In general, the lack of side effects makes it easier to do formal verification of a program and is one of the cornerstone in paradigm of functional programming.
In MapReduce framework, failed tasks re-executes and this operation can be done on another system.
If used functions are not side-effect free, system can not guarantee the same result on different system, as it is almost impossible to recreate the whole environment of the original task.
