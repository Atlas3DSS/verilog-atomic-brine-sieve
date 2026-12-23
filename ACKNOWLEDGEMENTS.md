# Acknowledgements & Prior Art

This clean-room Apache-2.0 repository builds directly on foundational work in Boolean algebra, switching theory, logic minimization, equivalence checking, and compact circuit representations:

- **George Boole (1854)** — *An Investigation of the Laws of Thought* (Boolean algebra).
- **Charles Sanders Peirce (1880) & Henry M. Sheffer (1913)** — single-operator functional completeness (`NAND`/`NOR`).
- **George Pólya (1937)** — *Kombinatorische Anzahlbestimmungen für Gruppen, Graphen und chemische Verbindungen*, *Acta Math.* 68:145–254 (group-orbit counting underlying NPN equivalence classes).
- **Emil L. Post (1941)** — *The Two-Valued Iterative Systems of Mathematical Logic* (Princeton Univ. Press; Post's Lattice and the 5 maximal clones `T0, T1, S, M, L`).
- **Claude E. Shannon (1949)** — *"The Synthesis of Two-Terminal Switching Circuits"*, *Bell Syst. Tech. J.* 28(1):59–98 (exact 222 4-variable NPN classes, cofactor expansion, and random-circuit incompressibility bound).
- **Willard V. Quine (1952) & Edward J. McCluskey (1956)** — exact prime-implicant and don't-care (Brine) two-level logic minimization (*Amer. Math. Monthly* 59; *Bell Syst. Tech. J.* 35).
- **John von Neumann (1956)** — *"Probabilistic Logics and the Synthesis of Reliable Organisms from Unreliable Components"* (`MAJ3` triple-modular redundancy elemental).
- **Robert L. Ashenhurst (1957) & H. A. Curtis (1962)** — disjoint functional decomposition and partition-matrix column multiplicity (*Annals of the Computation Laboratory of Harvard Univ.* 29; *A New Approach to the Design of Switching Circuits*).
- **Oscar S. Rothaus (1976)** — *"On 'Bent' Functions"*, *J. Comb. Theory A* 20(3):300–305 (maximally nonlinear irreducible Boolean elementals).
- **Nuel D. Belnap (1977)** — *"A Useful Four-Valued Logic"* (four-valued `(1,1)` contradiction and fail-closed gating).
- **Randal E. Bryant (1986)** — *"Graph-Based Algorithms for Boolean Function Manipulation"*, *IEEE Trans. Comput.* C-35(8):677–691 (canonical equivalence checking).
- **Andreas Kuehlmann, Malay K. Ganai & Viresh Paruthi (2001); Alan Mishchenko, Satrajit Chatterjee & Robert Brayton (2006, DAC)** — DAG-aware And-Inverter Graph (AIG) rewriting and the ABC synthesis framework.
- **Armin Biere (2007)** — *The AIGER And-Inverter Graph (AIG) Format* (compact binary circuit bytecode).
- **Open-source verification tooling:** NumPy, Matplotlib, Icarus Verilog (`iverilog`), and Yosys Open SYnthesis Suite (`yosys`).
