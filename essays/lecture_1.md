## Dark Silicon

### Question

Do some research about the dark silicon problem, explain it in detail and explain some possible solutions to combat it.

### Answer

With decrease of process, leakage currents through a closed transistor increases and become main factor of power consumption, which leds to the fact that the share of the crystal involved in active work decreases and is measured in single percent or even fractions of a percent. The remaining large and currently unused part of the crystal is called "dark" silicon.

Main approaches to fight this problem:
1. Using new technological advances.
* Two potential and most promising candidates are TFET and nanoelectromechanical (NEM) relays.
* One source of optimism about the existence of such technologies is the performance, energy efficiency and density of the human brain, which combines more than 100 trillion synapses and consumes less than 20W of power.

2. Parallelization with decreasing frequency
* Not all nodes can be effectively parallelized,
* Crystal area is an expensive, and its reduction not only does not lead to an decrease in cost, but also leads to an exponential increase in power consumption.

3. Power management.
* Near-Threshold Voltage logic, operating at reduced voltage levels close to the response threshold,
* Loses in absolute performance, but gives better power consumption,
* Increased requirements for stability and precision of production processes.

4. Specialization
* Either much faster or much more energy efficient than general-purpose processors at a specific task,
* Currently unused coprocessor blocks can be completely turned off to save power,
* "Tower-of-babel problem": fragmentation, integration complexity, inefficient use (portability issues in CUDA, hyperspecialization, difficulty of programming for Cell processors as examples of this).

Unlike the listed solutions, there is also a system approach, for example the "big.LITTLE" concept and its successor DynamIQ, where two or more processors are combined within one system. One for solving high-performance tasks, and the other for lower energy consumption there. An example of such a concept is ARM chips.

#### Links
https://habr.com/ru/companies/intel/articles/158223/
https://habr.com/ru/companies/intel/articles/160451/
https://habr.com/ru/companies/intel/articles/160919/
https://habr.com/ru/companies/intel/articles/161899/
