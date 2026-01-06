export function createSlug(text) {
    return text.toString().toLowerCase().trim().replace(/[^a-z0-9\s-]/g, '').replace(/\s+/g, '-').replace(/-+/g, '-');
}

export function formatTime(seconds) {
    const minutes = Math.floor(seconds / 60);
    seconds = seconds % 60;
    return `${minutes.toString().padStart(2, '0')}:${seconds.toString().padStart(2, '0')}`;
}

export function formatDate(date_val) {
    const date = new Date(date_val);
    return date.toLocaleString();
}

export function getStatusClass(status) {
    const base = 'p-2 rounded-md text-center text-sm font-semibold border';

    switch (status.toLowerCase()) {
        case 'pending':
            return `${base} text-yellow-600 bg-yellow-100 border-yellow-400`;
        case 'draft':
            return `${base} text-gray-600 bg-gray-100 border-gray-400`;
        case 'published':
        case 'active':
            return `${base} text-green-700 bg-green-100 border-green-500`;
        default:
            return `${base} text-gray-800 bg-gray-200 border-gray-400`;
    }
}

export function formatNumber(num) {
    if (num === null || num === undefined) return '';
    if (num < 1000) return num.toString();

    const units = ['K', 'M', 'B', 'T'];
    let unitIndex = -1;
    let scaledNum = num;

    while (scaledNum >= 1000 && unitIndex < units.length - 1) {
        scaledNum /= 1000;
        unitIndex++;
    }

    return scaledNum.toFixed(1).replace(/\.0$/, '') + units[unitIndex];
}


export function getQuizTypes(type = '') {
    const quizTypes = {
        'guess_and_type': 'Guess and type',
        // 'items_pick': 'Items pick',
        'multiple_options': 'Multiple options'
    };

    if (type && quizTypes[type]) {
        return quizTypes[type];
    }

    return quizTypes;
}

export function getDifficultyLevels(key = null) {
    const levels = {
        'level_one': 'Level 1',
        'level_two': 'Level 2',
        'level_three': 'Level 3',
        'level_four': 'Level 4'
    };

    if (key) {
        return levels[key] || null;
    }

    return levels;
}


export function getYears(from = '', to = '') {
    const currentYear = new Date().getFullYear();

    if (!from) {
        from = currentYear - 80;
    }
    if (!to) {
        to = currentYear - 5;
    }

    const years = {};
    for (let i = from; i <= to; i++) {
        years[i] = i;
    }

    return years;
}

export function getTimes() {
    const times = {
        '5': '00:05',
        '10': '00:10',
        '15': '00:15',
        '30': '00:30',
        '45': '00:45',
        '60': '01:00',
        '90': '01:30',
        '120': '02:00',
        '150': '02:30',
    };

    for (let i = 3; i <= 30; i++) {
        const minutes = i * 60;
        times[minutes] = String(i).padStart(2, '0') + ':00';
    }

    return times;
}

export function getGrade(grade) {
    const grades = {
        1: 'Newbie',
        2: 'Beginner',
        3: 'Explorer',
        4: 'Frequent',
        5: 'Regular',
        6: 'Enthusiast',
        7: 'Participant',
        8: 'Veteran',
        9: 'Ambassador',
        10: 'Elite'
    };

    return grades[grade] || 'Unknown';
}

export function getTimeElapsedString(datetime, full = false) {
    const now = new Date();
    const ago = new Date(datetime);
    const diffInSeconds = Math.floor((now - ago) / 1000);

    const timeUnits = [
        { label: 'year', seconds: 60 * 60 * 24 * 365 },
        { label: 'month', seconds: 60 * 60 * 24 * 30 },
        { label: 'day', seconds: 60 * 60 * 24 },
        { label: 'hour', seconds: 60 * 60 },
        { label: 'minute', seconds: 60 },
        { label: 'second', seconds: 1 }
    ];

    for (const unit of timeUnits) {
        const value = Math.floor(diffInSeconds / unit.seconds);
        if (value > 0) {
            return `${value} ${unit.label}${value > 1 ? 's' : ''} ago`;
        }
    }

    return 'just now';
}

export function getSampleQuizzes(type = 'guess_and_type') {
    var slug = '/quiz/play/739901/planets-in-the-solar-system';
    if (type === 'multiple_options') {
        slug = '/quiz/play/831459/countries-capitals-challenge-part-1';
    }
    return slug;
}

export function getTopics() {
    return [
        'Cricket',
        'Football',
        'Programming',
        'Cars',
        'Technology',
        'Countries',
        'Languages',
        'Chemistry',
        'Physics',
        'Biology',
        'History',
        'Brands'
    ];
}

export function getInformativeTexts() {
    return [
        `In computer science, the concept of a **Turing Machine**, introduced by Alan Turing in 1936, laid the foundations of modern computing. It’s an abstract machine which manipulates symbols on a tape according to a set of rules. Despite its simplicity, the Turing Machine formalizes the idea of computation and decidability. Many computational problems that seem straightforward are actually undecidable when mapped to this model. The Church‑Turing thesis asserts that any algorithmically computable function can be computed on a Turing machine, which connects deeply with logic, mathematics, and the limits of what machines can do.`,
        `Quantum information science brings together quantum mechanics and classical information theory to explore what computation and communication might look like in the quantum realm. Unlike bits, quantum bits (qubits) can exist in superposition and become entangled. These properties allow quantum computers to solve certain problems (like integer factorization or simulating quantum systems) far more efficiently than classical computers. However, they also introduce challenges: decoherence, error correction, and the difficulty of scaling hardware are major hurdles being actively researched today.`,
        `The Julia programming language was designed to be both high‑level and high performance. It incorporates multiple dispatch, which allows functions to behave differently depending on the combination of argument types. Julia aims to approach the speed of C while offering the productivity of more dynamic languages like Python or MATLAB. It’s widely used in scientific computing, data science, and numerical analysis because of its powerful libraries, ease of use for mathematicians, and capability to express algorithms in a form closer to mathematical notation.`,
        `Geographically, the Himalayas continue to grow by about 5 millimeters each year because of the collision between the Indian plate and the Eurasian plate. This tectonic activity, which began around 50 million years ago, not only creates high mountains but causes earthquakes and influences climate patterns across Asia. Glaciers in the Himalayas also act as natural freshwater reservoirs, feeding some of the major river systems like the Ganges, Brahmaputra, and Indus, which support hundreds of millions of people downstream.`,
        `In mathematics, the Riemann Hypothesis is one of the most famous unsolved problems. Proposed by Bernhard Riemann in 1859, it concerns the distribution of the zeros of the Riemann zeta function. Roughly, the hypothesis asserts that all non‑trivial zeros lie on the so‑called critical line in the complex plane. If proven, it would give deep insights into the distribution of prime numbers. For over 160 years, it has withstood proof attempts, yet its truth or falsity remains central to number theory.`,
        `DNA computing is an unconventional form of computation which uses the biochemical properties of DNA molecules to perform computations. First demonstrated by Leonard Adleman in 1994 for solving a Hamiltonian path problem, it leverages the massive parallelism inherent in molecular reactions. While not appropriate for all computational tasks due to issues like error rate and slow reaction speeds, it offers promising applications for data storage and solving certain optimization problems at scales classical computers cannot reach efficiently.`,
        `The invention of programmable computers in the 20th century revolutionized many fields. ENIAC (Electronic Numerical Integrator And Computer), completed in 1945, weighed 30 tons, consumed large amounts of power, and filled a large room. Yet it was an extraordinary step forward in realizing general‑purpose electronic computing. Today’s smartphones far outstrip ENIAC in speed, memory, and efficiency, yet owe much to the architectural, electronic, and algorithmic foundations developed during that era.`,
        `Mathematics and physics intersect in fascinating ways. Take Fourier transforms: they decompose complex signals (like music, light, or radio waves) into their constituent frequencies. This idea underpins many modern technologies, from medical MRI imaging to JPEG‑image compression. It allows scientists to analyze signals in a different domain, revealing patterns and features not obvious in the time or spatial domain alone.`,
        `In automotive engineering, electric vehicles (EVs) are transforming how we think about mobility. Modern EVs use lithium‑ion batteries, advanced power electronics, and regenerative braking to improve efficiency. But beyond that, software plays a critical role: energy management, thermal regulation, battery health monitoring, and the interface systems are just as important as mechanical parts. As range and charging infrastructure improve, EVs are becoming more practical than ever in many parts of the world.`,
        `History of cryptography is full of intrigue: during World War II, the German Enigma machine encrypted communications which were considered unbreakable. But mathematicians and engineers (most famously at Bletchley Park) broke the codes using early computers and mathematical techniques, significantly shortening the war. Today, cryptography has evolved into elliptic curve cryptography, quantum‑resistant protocols, and blockchain technologies, forming the backbone of secure digital communication around the globe.`,
        `Artificial intelligence (AI) has roots going back to the 1950s, but recent advances in deep learning have dramatically shifted what’s possible. Neural networks emulate the structure of the brain’s neurons, allowing systems to learn complex patterns from vast data. From image recognition to language translation and autonomous vehicles, AI is now integral to many applications. But it also raises ethical and societal questions — about bias, job displacement, algorithmic transparency, and how to ensure safe, fair, and beneficial outcomes.`,
        `The Drake Equation is a probabilistic formula proposed by Frank Drake in 1961 to estimate the number of active, communicative extraterrestrial civilizations in the Milky Way. It multiplies several factors — like the rate of star formation, fraction of planets with life, and how many of those develop intelligent life. While many of these factors remain unknown, the equation helps frame discussions about the likelihood of alien life and guides research in astrobiology and the search for extraterrestrial intelligence (SETI).`,
        `In graph theory, the concept of a **Eulerian path** is a trail in a graph that visits every edge exactly once. If such a path exists, the graph is called Eulerian. Leonhard Euler studied this in the 18th century via the famous “Seven Bridges of Königsberg” problem, which marked one of the earliest results in graph theory. Today, Eulerian paths are applied in network design, DNA sequencing, and even logistics to find efficient tours or routes.`,
        `Black holes are among the most mysterious astrophysical objects. According to general relativity, when a massive star collapses, it can form a black hole — a region in space where gravity is so strong that even light cannot escape. At the boundary is the event horizon. Deep inside, general relativity predicts a singularity: a point of infinite density. But quantum theories suggest new physics may emerge there. Scientists are actively investigating how to reconcile gravity and quantum mechanics near black holes.`,
        `The concept of **machine learning** is rooted in statistical techniques. At its heart are algorithms that improve automatically through experience. Supervised learning, for instance, uses labeled data to teach a model to make predictions or classifications. Unsupervised learning finds hidden patterns in unlabeled data. Reinforcement learning learns by trial and error, using rewards. These paradigms underpin many modern AI systems like recommendation engines, autonomous agents, and game‑playing bots.`,
        `Plate tectonics theory transformed geology in the 20th century by explaining how continents drift, earthquakes occur, and mountain ranges form. Earth’s lithosphere is divided into tectonic plates that float on the semi‑fluid asthenosphere beneath. Their interactions at boundaries (convergent, divergent, transform) cause volcanic activity, uplift, and seismic events. Understanding plate tectonics is key to predicting disaster zones, locating mineral deposits, and reconstructing Earth’s geological past.`,
        `In chemistry, the periodic table organizes elements by atomic number, electron configurations, and recurring chemical properties. Dmitri Mendeleev’s original version left blank spaces for unknown elements, predicting their properties ahead of discovery. Modern quantum mechanics explains periodic trends (such as electronegativity and atomic radius) in terms of electron shells and subshells. The table is not just a chart — it’s the foundational framework of chemical behavior.`,
        `Throughout history, silk was one of the most valuable commodities, so prized that revealing the methods to produce it was once punishable by death in China. The Silk Road trade routes carried silk, spices, and ideas between East and West. These routes didn’t just transport goods — they enabled cultural, religious, and technological exchange across continents, shaping civilizations for centuries.`,
        `In mathematics, **group theory** studies algebraic structures called groups, which capture the essence of symmetry. A group consists of a set and an operation satisfying closure, associativity, identity, and invertibility axioms. Group theory is fundamental in physics (crystal symmetry, particle physics), coding theory, cryptography, and more. The discovery of simple and finite groups, like the monstrous group, revealed hidden structures in both math and nature.`,
        `The Voyager spacecraft, launched in 1977, continues to explore interstellar space. Voyager 1 entered interstellar space in 2012, carrying the Golden Record — a phonograph record with sounds and images representing life on Earth. Designed to survive in deep space for decades, the mission’s data helps scientists understand cosmic rays, the heliosphere boundary, and the interstellar medium far beyond our solar system.`,
        `Solar energy is one of the fastest growing renewable sectors. Photovoltaic (PV) cells convert sunlight directly into electricity using the photoelectric effect. Advances in materials like perovskite, bifacial cells, and improved efficiency have pushed down costs dramatically. Solar farms, rooftop panels, and solar storage systems are central to many nations’ plans for clean energy transitions.`,
        `The Fibonacci sequence (0, 1, 1, 2, 3, 5, 8, 13, …) appears in many natural phenomena — from branching in trees to spiral shells and flower petal arrangements. Each number is the sum of the two preceding ones. It’s closely tied to the golden ratio (≈ 1.618), which appears in geometry, art, architecture, and nature. Mathematicians and scientists continue to study its hidden properties and many generalizations.`,
        `When the internet was in its infancy, data was sent in tiny packets using the **Transmission Control Protocol** (TCP) and **Internet Protocol** (IP). TCP provides reliable, ordered delivery, handling packet loss, retransmission, and congestion control. IP handles routing packets across networks. Together, TCP/IP became the foundational protocol suite for the Internet — and many of its design decisions still influence networking today.`,
        `The Large Hadron Collider (LHC) is the world’s largest and most powerful particle accelerator. Located near Geneva, it smashes protons at near-light speed to probe fundamental physics. In 2012, the LHC discovered the Higgs boson, validating the Standard Model. Today, scientists use it to search for new physics beyond the Standard Model, like supersymmetry, dark matter candidates, and extra dimensions.`,
        `In epidemiology, the concept of **R₀** (basic reproduction number) is central to understanding how contagious a disease is. It represents the average number of secondary infections caused by one infected individual in a fully susceptible population. If R₀ is greater than 1, an outbreak tends to spread; if less than 1, it will likely die out. Public health measures aim to reduce the effective reproduction rate to below 1 to control epidemics, as seen in responses to COVID‑19.`,
        `In automotive history, the Ford Model T, introduced in 1908, was the first automobile to be mass-produced on assembly lines with interchangeable parts. This revolutionized manufacturing by reducing cost and enabling higher production volumes. Henry Ford’s innovations laid the groundwork for modern industrial methods. The Model T’s affordability transformed transportation and society, making cars accessible to ordinary people.`,
        `In neuroscience, synaptic plasticity refers to the ability of synaptic connections between neurons to strengthen or weaken over time, in response to increases or decreases in their activity. This mechanism underlies learning and memory. Long-Term Potentiation (LTP) is one form, where repeated stimulation strengthens synapses. Disorders like Alzheimer’s and depression often involve disruptions in synaptic plasticity, making it a major research area in brain science.`,
        `Deep sea hydrothermal vents, discovered in the late 20th century, host ecosystems entirely independent of sunlight. In these environments, bacteria perform chemosynthesis — using chemicals like hydrogen sulfide to produce energy. Giant tube worms, crustaceans, and exotic species thrive in darkness, relying on symbiosis with these bacteria. These vents challenge our notions of where life can exist, with implications for astrobiology and life on other worlds.`,
        `In algebraic topology, the concept of the **fundamental group** captures the idea of loops in a topological space. Loosely, it’s the set of classes of loops (starting and ending at the same point) under deformation. For example, a donut (torus) has a different fundamental group than a sphere, and this difference distinguishes topologically between them. This is powerful in many areas of mathematics, physics, and geometry.`,
        `Superconductors are materials that conduct electricity without resistance when cooled below a critical temperature. In that state, they also expel magnetic fields (Meissner effect). Applications include MRI machines, maglev trains, and quantum computers (through superconducting qubits). But many superconductors require extremely low temperatures, limiting widespread use. Research into high‑temperature superconductors continues to be a major frontier in condensed matter physics.`,
        `In computer graphics, **ray tracing** simulates the behavior of light by tracing paths of individual rays. It produces lifelike effects: reflections, refractions, shadows, and global illumination. For decades, it was limited to offline rendering in films, but modern GPUs and APIs like NVIDIA RTX and Microsoft DirectX Raytracing (DXR) have made real-time ray tracing possible in video games, dramatically improving visual realism.`,
        `Gödel’s Incompleteness Theorems, proved by Kurt Gödel in 1931, showed that any sufficiently powerful formal system (e.g. arithmetic) cannot be both consistent and complete. In other words, there will always be true statements in the system that cannot be proved within it. This result had deep implications for mathematics, logic, philosophy, and our understanding of the limits of formal reasoning.`,
        `In meteorology, the phenomenon of the jet stream — fast flowing, narrow air currents in the upper atmosphere — plays a major role in weather patterns. Shifts in the jet stream influence storms, heat waves, and droughts. Some recent studies link changes in jet stream behavior to global warming, with implications for extreme weather events in many parts of the world.`,
        `Algebraic geometry studies geometric objects defined by polynomial equations. For example, an ellipse, parabola or more complex curves can be studied algebraically. It connects algebra, geometry, and number theory. One deep milestone is the proof of Fermat’s Last Theorem, which involved tools from algebraic geometry, modular forms, and elliptic curves, demonstrating how abstract geometry can resolve ancient problems.`,
        `Blockchain is more than cryptocurrency. At its core, a blockchain is a distributed, append‑only ledger of transactions maintained by a network of nodes. Each block references the previous block via cryptographic hashes, making tampering difficult. Beyond financial uses, blockchains are applied in supply chain tracking, decentralized identity, voting systems, and content provenance. Research in scalability (sharding, Layer‑2), privacy (zero‑knowledge proofs), and consensus protocols continues to push its boundaries.`,
        `In linguistics, the concept of **embedding** refers to how clauses or phrases can be nested inside other clauses. For example, “The cat that ate the mouse that stole the cheese is sleeping.” Such structures allow languages to express complicated ideas. Recursion and embedding are foundational to human language complexity, and some theories propose that recursive embedding is a unique trait of human syntax.`,
        `CRISPR‑Cas9 is a genome editing technology that allows precise alteration of DNA. Derived from bacterial immune systems, CRISPR can cut DNA at specific sequences, enabling addition, removal, or repair of genes. It holds promise for curing genetic diseases, engineering crops, and treating cancers. But ethical, off-target effect, regulatory, and long-term safety concerns are actively debated in the scientific community.`,
        `In combinatorics, the **pigeonhole principle** is a deceptively simple but powerful concept: if more items than containers are placed into containers, at least one container must hold more than one item. This basic idea has surprising applications in proofs throughout number theory, graph theory, and computer science. It underlies arguments in Ramsey theory, Dirichlet’s box principle, and many combinatorial existence proofs.`,
        `In evolutionary biology, the Cambrian explosion refers to a period about 541 million years ago when most major animal phyla appeared in the fossil record within relatively short geological time. For reasons still debated — environmental, genetic, and ecological factors — earth’s biosphere experienced a rapid diversification of complex life forms during this time, leaving lasting legacies in how life is organized today.`,
        `Human-powered flight was achieved for the first time in 1961 by the Gossamer Condor. This aircraft, built by engineer Paul MacCready, was light and efficient enough to be powered by pedaling. It demonstrated that with extremely low drag and weight, human muscle can suffice for controlled, sustained flight — a feat previously thought impossible. The design principles still influence modern ultralight aircraft and UAV research.`,
        `The Nordic model of wind power generation employs large wind turbine farms in offshore and onshore settings to harvest kinetic energy from air flows. Innovations like vertical-axis turbines, floating wind farms, and adaptive blade pitch control increase efficiency. Coupled with battery and grid storage, wind energy is now a leading pillar in many nations’ renewable energy portfolios.`,
        `The human brain operates via networks of neurons that communicate with electrochemical signals. Although it contains roughly 86 billion neurons, the brain's efficiency comes from how these neurons connect in small-world networks, specialized modules, and dynamic plasticity. Continuous mapping of connectomes, brain‑machine interfaces, and neural decoding aim to unravel how consciousness and cognition emerge from this biological hardware.`,
        `In astronomy, pulsars are rapidly rotating neutron stars emitting beams of electromagnetic radiation from their magnetic poles. As they rotate, the beams sweep across space; when such a beam crosses Earth, we detect it as pulses — hence “pulsar.” Because of their high regularity, pulsars are used as cosmic clocks, aiding in tests of general relativity, detection of gravitational waves, and galactic navigation.`,
        `Machine vision, a subset of computer vision, enables machines to “see” and interpret images or video. Using convolutional neural networks (CNNs), vision systems can detect objects, estimate motion, segment images, and more. These capabilities are deployed in self‑driving cars, industrial inspection, medical imaging diagnostics, and augmented reality.`,
        `In renewable energy, **green hydrogen** is produced by electrolyzing water using renewable electricity (solar, wind). The hydrogen can be stored, transported, and used later in fuel cells or combustion for zero‑carbon power. It offers a pathway to decarbonize heavy industries and long‑haul transport sectors where batteries may be less practical.`,
        `In architecture and materials science, **self‑healing concrete** incorporates bacteria or microcapsules that, upon cracking, become exposed to water and produce limestone or polymer to fill the crack. This property can prolong infrastructure life, reduce maintenance costs, and improve resilience in bridges, roads, and buildings.`,
        `The Möbius strip is a fascinating surface with only one side and one edge. You can construct it by taking a strip of paper, giving it a half twist, and joining the ends. It’s nonorientable: if you draw a line on the surface, you end up returning from the “other side.” It’s a favorite example in topology, art, and mathematics education.`,
        `In computer security, a **side‑channel attack** reveals sensitive data by exploiting physical characteristics like timing, power consumption, electromagnetic leaks, or acoustic signals. For example, measuring how long a cryptographic operation takes can reveal secret keys bit by bit. Mitigating side‑channel attacks requires constant‑time algorithms, noise injection, shielding, and hardware countermeasures.`,
        `In marine biology, coral reefs are sometimes called the “rainforests of the sea” for their biodiversity. Many reefs are formed by calcareous skeletons of coral polyps and host thousands of species of fish, invertebrates, algae, and symbiotic organisms. However, climate change, ocean acidification, and pollution threaten coral health worldwide. Coral restoration efforts now attempt to grow and transplant resilient coral species.`,
        `In the history of mathematics, **non‑Euclidean geometry** broke the assumption that parallel lines never meet. Mathematicians like Gauss, Lobachevsky, and Bolyai explored hyperbolic and elliptic geometries, showing that Euclid’s parallel postulate isn’t a necessity. These geometries later became fundamental in general relativity, where spacetime is curved rather than flat.`,
        `Augmented reality (AR) blends digital content with the physical world in real time. Using sensors, computer vision, spatial mapping, and device displays, AR overlays information, animations, or interactive elements onto the user’s environment. Applications range from navigation and education to gaming and industrial maintenance.`,
        `In electrical engineering, **resonance** occurs when a system is driven at its natural frequency, amplifying oscillations. In circuits, this can lead to high currents or voltages at certain frequencies (e.g. LC circuits). Mechanical systems, bridges, and even molecules can exhibit resonance, sometimes with destructive consequences — the collapse of the Tacoma Narrows Bridge is a classic example.`,
        `In model theory, a branch of mathematical logic, structures and languages are studied via their models and interpretability. It connects logic, algebra, geometry, and even computer science. Major theorems like Łoś’s theorem, quantifier elimination, and the compactness theorem provide deep insight into how logical formulas and algebraic structures relate.`,
        `Cryptocurrency mining uses Proof‑of‑Work algorithms (like SHA‑256) to solve complex puzzles and validate transactions. Miners compete to solve a cryptographic hash problem, and the winner adds a block to the blockchain and earns rewards. This mechanism ensures decentralization but is energy intensive. Newer systems explore alternatives like Proof‑of‑Stake, Proof‑of‑Authority, and hybrid consensus to reduce energy usage and improve scalability.`,
        `The Five Great Lakes of North America (Superior, Michigan, Huron, Erie, Ontario) together hold about 84% of North America’s fresh surface water and about 21% of the world’s supply. They formed at the end of the last Ice Age roughly 10,000 years ago, carved by advancing and retreating glaciers. Many cities depend on them for drinking water, transport, and industry.`,
        `In combinatorial optimization, the **travelling salesman problem** (TSP) asks: given cities and distances, what’s the shortest possible route visiting each city exactly once and returning to the start? It’s NP‑hard, meaning no known polynomial time algorithm solves all instances. Still, heuristics and approximation algorithms perform well for many practical cases in routing, logistics, and genome sequencing.`,
        `In astrophysics, the phenomenon of **gravitational lensing** occurs when a massive object (like a galaxy cluster) bends light from a more distant source. This warps, magnifies, and distorts the background image. Gravitational lensing allows astronomers to detect dark matter, measure masses of galaxies, and observe distant (and often otherwise invisible) objects.`,
        `The concept of **cellular automata**, introduced by John von Neumann and Stanislaw Ulam, involves grids of cells that evolve by discrete rules based on neighbor states. The most famous example is Conway’s Game of Life, where simple birth and death rules lead to emergent patterns, complexity, stability, or chaos. Cellular automata are used in modeling fluid flow, population dynamics, pattern formation, and cryptography.`,
        `In wireless communications, **MIMO** (Multiple Input Multiple Output) uses multiple transmitting and receiving antennas to improve performance. Techniques like spatial multiplexing and beamforming can boost throughput and signal quality without increasing bandwidth. MIMO is a cornerstone in modern wireless standards like LTE, Wi-Fi 6, and 5G.`,
        `Blockchain systems often rely on cryptographic **hash functions** (e.g., SHA-256, Keccak) that are one-way and collision-resistant. A small change in input drastically changes the output (avalanche effect). Hashes link blocks in a blockchain, making tampering evident. Hash functions also underlie digital signatures, integrity checks, password security, and Merkle trees in various computing systems.`,
        `In paleontology, the discovery of **Archaeopteryx** in the 19th century helped bridge dinosaurs and birds. With teeth, claws, and feathers, it provided strong evidence that modern birds evolved from theropod dinosaurs. Paleontologists continue to study fossil features, DNA, and biomechanical models to refine the evolutionary tree of life.`,
        `In robotics, **SLAM** (Simultaneous Localization and Mapping) is the process by which a robot builds a map of an unknown environment while tracking its own position within that map. It’s fundamental in autonomous vehicles, drones, and mobile robots. Techniques include LIDAR, visual odometry, sensor fusion, loop closure, and graph optimization to reduce mapping error.`,
        `The concept of **entropy** in thermodynamics describes disorder or randomness in a system. In closed systems, entropy never decreases (second law of thermodynamics). It explains why heat flows from hot to cold, why perpetual motion machines are impossible, and underlies the arrow of time. In information theory, entropy also quantifies uncertainty in data distributions.`,
        `The enzyme **CRISPR‑Cas** isn’t just for gene editing. In bacteria, CRISPR systems serve as immune systems, storing snippets of viral DNA to recognize and cleave viruses that invade later. Scientists repurposed this natural mechanism to create programmable gene editing tools — one of the most transformative biotech tools in modern science.`,
        `In seismology, scientists classify earthquakes by depth: shallow, intermediate, and deep. While shallow quakes (<70 km) cause the most damage, deeper ones (down to ~700 km) offer clues to Earth’s internal structure. Seismic wave behavior, wave reflections and refractions, and waveform analysis allow geologists to probe Earth’s core, mantle, and inner layers — revealing temperature, composition, and phase transitions.`,
        `In computational geometry, the **convex hull** of a set of points is the minimal convex polygon containing them. Algorithms like Graham scan or Quickhull compute this hull in O(n log n) time. Convex hulls are used in collision detection, path planning, pattern recognition, and shape approximation.`,
        `Graph neural networks (GNNs) are a class of neural networks designed to work on graph-structured data. They generalize convolution to nodes and edges, allowing representation learning on social networks, molecules, knowledge graphs, recommendation systems, and more. GNNs enable reasoning about relationships and link prediction beyond flat data models.`,
        `In the field of neuroscience, **brain‑computer interfaces** (BCIs) let humans control computers or devices using neural signals. Electrodes (invasive or noninvasive) record brain activity, which signal processing decodes into commands. BCIs are being explored for prosthetic control, communication for patients with paralysis, gaming, and direct neural augmentation.`,
        `The **P vs NP** problem is a fundamental question in computer science: Does every problem whose solution can be *verified* quickly (in polynomial time) also have a solution that can be *found* quickly? If P = NP, many cryptographic, optimization, and logic problems would be efficiently solvable — but most believe P ≠ NP. A solution either way would revolutionize multiple fields.`,
        `Plateau regions in Earth’s climate systems, such as the Sahara Desert, persist due to feedback mechanisms. High albedo (reflecting sunlight), stable atmospheric cells, and minimal precipitation reinforce dry climates. Such systems are sensitive: small changes in vegetation or rainfall can shift boundaries, leading to desertification or greening transitions over centuries.`,
        `In avionics, **fly-by-wire** systems replace manual flight controls with electronic interfaces. Control signals from the pilot are processed and sent to actuators managing control surfaces. They provide advantages like stability augmentation, autopilot integration, envelope protection, and reduced weight. However, they require rigorous software validation and redundancy for safety.`,
        `In small‑angle astronomy, **adaptive optics** are used to correct for the Earth’s atmosphere in real time. Deformable mirrors, fast sensors, and feedback loops adjust the mirror shape hundreds of times per second to cancel atmospheric turbulence. This lets ground telescopes achieve clarity rivaling space telescopes, improving image resolution and enabling discoveries in exoplanets, stars, and galaxies.`,
        `In software engineering, the **CAP theorem** (also called Brewer’s theorem) states that in a distributed data system you can only pick two out of three: Consistency, Availability, and Partition tolerance. Real large-scale systems must trade off among them: for example, NoSQL databases often sacrifice consistency temporarily to provide availability in distributed systems with network partitions.`,
        `A **Hadamard matrix** is a square matrix whose entries are +1 or –1 and whose rows are mutually orthogonal. They appear in error-correcting codes, combinatorial designs, and signal processing. One signature use is in Hadamard transforms for fast algorithms in communications and image processing, and they have deep connections to difference sets and coding theory.`,
        `In battery technology, **solid-state batteries** replace the liquid electrolyte with a solid. They promise greater energy density, faster charging, and improved safety (less risk of leaks or fires). Challenges involve designing stable interfaces, ionic conductivity, and durability. Many companies and research institutes are racing to bring them to commercial use in electric vehicles and portable electronics.`,
        `In geology, **karst** landscapes form in regions with soluble rocks like limestone. Rainwater, slightly acidic, dissolves rock to create caves, sinkholes, and underground drainage systems. Famous karst systems include Mammoth Cave (USA), Guilin (China), and the karst towers of southern China. Understanding karst geomorphology is vital for water resources, engineering, and cave ecosystems.`,
        `In mathematics, **Fermat’s Little Theorem** states that if \( p \) is a prime and \( a \) is any integer not divisible by \( p \), then \( a^{p-1} \equiv 1 \pmod{p} \). This theorem is widely used in number theory, primality testing (like Fermat and Miller‑Rabin tests), and cryptography (RSA, Diffie–Hellman). Its simple form belies deep implications.`,
        `Wind tunnels are essential tools in aerodynamic research. Engineers use controlled airflow over scale models of aircraft, cars, or buildings to measure lift, drag, pressure, and flow separation. Modern wind tunnels employ smoke visualization, pressure sensors, particle image velocimetry (PIV), and computational fluid dynamics (CFD) comparisons to optimize shapes and performance.`,
        `In signal processing, **wavelets** are functions that divide data into different frequency components and then study each with a resolution matched to its scale. Unlike Fourier transforms, wavelets provide time-frequency localization. They’re used in image compression (JPEG 2000), denoising, seismic analysis, biomedical signal processing, and more.`,
        `In evolutionary game theory, the **hawk–dove game** models conflict over shared resources. “Hawks” fight for resources, while “doves” avoid conflict. Depending on payoffs, populations can evolve to mixed strategies. This simple model helps explain aggression, territorial behavior, and conflict in animals, societies, and ecology.`,
        `Data compression techniques like **Huffman coding** and **Lempel–Ziv–Welch (LZW)** reduce file sizes by exploiting redundancy. Huffman coding assigns shorter binary codes to more frequent symbols; LZW builds dictionaries of repeated patterns. These methods underpin many file formats (ZIP, PNG, GIF) and streaming protocols, improving storage and transmission efficiency.`,
        `In additive combinatorics, **Szemerédi’s theorem** states that any subset of integers with positive density contains arbitrarily long arithmetic progressions. This deep result connects number theory, ergodic theory, combinatorics, and harmonic analysis. It was originally proved by endgame techniques and later refined via ergodic theory and combinatorial proofs.`,
        `In 1928, Alexander Fleming discovered penicillin by accident when mold contaminated his Petri dishes. He noticed that Staphylococcus bacteria were killed around the mold’s zone. This led to one of the first antibiotic drugs, revolutionizing medicine. Penicillin’s development, mass production, and evolution of new antibiotics changed human health radically in the 20th century.`,
        `In distributed systems, **vector clocks** and **Lamport clocks** track causality and ordering of events across machines. Lamport timestamps provide partial ordering; vector clocks give more precise relationships by storing one counter per process. They help detect causality, concurrency, and consistency violations in distributed logs, databases, and messaging systems.`,
        `In geophysics, **Earth’s magnetic field** is generated by convection currents in its liquid iron outer core. These moving charges produce the geomagnetic field which shields Earth from charged solar and cosmic particles. Over tens to hundreds of thousands of years, the field flips polarity (magnetic reversals). Geological records show many reversals in Earth’s history.`,
        `In numerical analysis, **Newton’s method** (aka Newton–Raphson) is a root-finding algorithm that iteratively approximates solutions to \( f(x) = 0 \). Starting with a guess \( x_0 \), next guesses are \( x_{n+1} = x_n - f(x_n) / f'(x_n) \). It converges quickly (quadratically) if the initial guess is good and \( f' \) doesn’t vanish. It’s widely used in optimization, engineering, and solving equations.`,
        `In aerospace engineering, spacecraft use **gravity assists** (slingshots) to gain speed or change trajectory by flying close to a planet. The spacecraft exchanges momentum with the planet, increasing or decreasing its velocity relative to the Sun. Missions like Voyager and Cassini used gravity assists to reach distant targets otherwise unreachable with conventional propulsion.`,
        `In telecommunications, **error-correcting codes** like Reed–Solomon, Hamming codes, and Turbo codes allow data transmission over noisy channels by adding redundancy. The receiver can detect and correct bit errors without retransmission. These codes are fundamental to digital TV, mobile networks, deep-space communication, RAID storage, and more.`,
        `In psychology and AI, **natural language processing (NLP)** studies how machines understand, generate, and respond in human language. Techniques include tokenization, embedding, sequence models, transformers, attention mechanisms, and large language models. Applications range from translation, summarization, chatbots, sentiment analysis, to code generation.`,
        `In celestial mechanics, **Lagrange points** are positions in space where gravitational forces and the rotational motion of a system balance. A spacecraft placed at a Lagrange point (like the Earth–Sun L2) can maintain its position with minimal fuel. Many observatories (e.g. JWST) use them for stable vantage points in space.`,
        `In optics, **metamaterials** are artificially structured materials engineered to have properties not found in nature, such as negative refractive index. They can bend light in unusual ways, enabling “invisibility cloaks,” superlenses surpassing diffraction limits, and novel electromagnetic devices.`,
        `In robotics, **evolutionary algorithms** mimic biological evolution to optimize designs or behaviors. Starting with a population of candidate solutions, algorithms apply mutation, crossover, and selection over generations. Robots, control algorithms, and neural network weights have been evolved using these methods, often finding novel and surprising solutions that humans might not design manually.`
    ]
}

export function getCountries() {
    return {
        'AF': 'Afghanistan',
        'AX': 'Aland Islands',
        'AL': 'Albania',
        'DZ': 'Algeria',
        'AS': 'American Samoa',
        'AD': 'Andorra',
        'AO': 'Angola',
        'AI': 'Anguilla',
        'AQ': 'Antarctica',
        'AG': 'Antigua and Barbuda',
        'AR': 'Argentina',
        'AM': 'Armenia',
        'AW': 'Aruba',
        'AU': 'Australia',
        'AT': 'Austria',
        'AZ': 'Azerbaijan',
        'BS': 'Bahamas',
        'BH': 'Bahrain',
        'BD': 'Bangladesh',
        'BB': 'Barbados',
        'BY': 'Belarus',
        'BE': 'Belgium',
        'BZ': 'Belize',
        'BJ': 'Benin',
        'BM': 'Bermuda',
        'BT': 'Bhutan',
        'BO': 'Bolivia',
        'BA': 'Bosnia and Herzegovina',
        'BW': 'Botswana',
        'BV': 'Bouvet Island',
        'BR': 'Brazil',
        'IO': 'British Indian Ocean Territory',
        'BN': 'Brunei Darussalam',
        'BG': 'Bulgaria',
        'BF': 'Burkina Faso',
        'BI': 'Burundi',
        'KH': 'Cambodia',
        'CM': 'Cameroon',
        'CA': 'Canada',
        'CV': 'Cape Verde',
        'KY': 'Cayman Islands',
        'CF': 'Central African Republic',
        'TD': 'Chad',
        'CL': 'Chile',
        'CN': 'China',
        'CX': 'Christmas Island',
        'CC': 'Cocos (Keeling) Islands',
        'CO': 'Colombia',
        'KM': 'Comoros',
        'CG': 'Congo',
        'CD': 'Congo, the Democratic Republic of the',
        'CK': 'Cook Islands',
        'CR': 'Costa Rica',
        'CI': 'Cote D\'Ivoire',
        'HR': 'Croatia',
        'CU': 'Cuba',
        'CY': 'Cyprus',
        'CZ': 'Czech Republic',
        'DK': 'Denmark',
        'DJ': 'Djibouti',
        'DM': 'Dominica',
        'DO': 'Dominican Republic',
        'EC': 'Ecuador',
        'EG': 'Egypt',
        'SV': 'El Salvador',
        'GQ': 'Equatorial Guinea',
        'ER': 'Eritrea',
        'EE': 'Estonia',
        'ET': 'Ethiopia',
        'FK': 'Falkland Islands (Malvinas)',
        'FO': 'Faroe Islands',
        'FJ': 'Fiji',
        'FI': 'Finland',
        'FR': 'France',
        'GF': 'French Guiana',
        'PF': 'French Polynesia',
        'TF': 'French Southern Territories',
        'GA': 'Gabon',
        'GM': 'Gambia',
        'GE': 'Georgia',
        'DE': 'Germany',
        'GH': 'Ghana',
        'GI': 'Gibraltar',
        'GR': 'Greece',
        'GL': 'Greenland',
        'GD': 'Grenada',
        'GP': 'Guadeloupe',
        'GU': 'Guam',
        'GT': 'Guatemala',
        'GG': 'Guernsey',
        'GN': 'Guinea',
        'GW': 'Guinea-Bissau',
        'GY': 'Guyana',
        'HT': 'Haiti',
        'HM': 'Heard Island and Mcdonald Islands',
        'VA': 'Holy See (Vatican City State)',
        'HN': 'Honduras',
        'HK': 'Hong Kong',
        'HU': 'Hungary',
        'IS': 'Iceland',
        'IN': 'India',
        'ID': 'Indonesia',
        'IR': 'Iran, Islamic Republic of',
        'IQ': 'Iraq',
        'IE': 'Ireland',
        'IM': 'Isle of Man',
        'IL': 'Israel',
        'IT': 'Italy',
        'JM': 'Jamaica',
        'JP': 'Japan',
        'JE': 'Jersey',
        'JO': 'Jordan',
        'KZ': 'Kazakhstan',
        'KE': 'Kenya',
        'KI': 'Kiribati',
        'KP': 'Korea, Democratic People\'s Republic of',
        'KR': 'Korea, Republic of',
        'KW': 'Kuwait',
        'KG': 'Kyrgyzstan',
        'LA': 'Lao People\'s Democratic Republic',
        'LV': 'Latvia',
        'LB': 'Lebanon',
        'LS': 'Lesotho',
        'LR': 'Liberia',
        'LY': 'Libya',
        'LI': 'Liechtenstein',
        'LT': 'Lithuania',
        'LU': 'Luxembourg',
        'MO': 'Macao',
        'MK': 'Macedonia, the Former Yugoslav Republic of',
        'MG': 'Madagascar',
        'MW': 'Malawi',
        'MY': 'Malaysia',
        'MV': 'Maldives',
        'ML': 'Mali',
        'MT': 'Malta',
        'MH': 'Marshall Islands',
        'MQ': 'Martinique',
        'MR': 'Mauritania',
        'MU': 'Mauritius',
        'YT': 'Mayotte',
        'MX': 'Mexico',
        'FM': 'Micronesia, Federated States of',
        'MD': 'Moldova, Republic of',
        'MC': 'Monaco',
        'MN': 'Mongolia',
        'ME': 'Montenegro',
        'MS': 'Montserrat',
        'MA': 'Morocco',
        'MZ': 'Mozambique',
        'MM': 'Myanmar',
        'NA': 'Namibia',
        'NR': 'Nauru',
        'NP': 'Nepal',
        'NL': 'Netherlands',
        'NC': 'New Caledonia',
        'NZ': 'New Zealand',
        'NI': 'Nicaragua',
        'NE': 'Niger',
        'NG': 'Nigeria',
        'NU': 'Niue',
        'NF': 'Norfolk Island',
        'MP': 'Northern Mariana Islands',
        'NO': 'Norway',
        'OM': 'Oman',
        'PK': 'Pakistan',
        'PW': 'Palau',
        'PS': 'Palestinian Territory, Occupied',
        'PA': 'Panama',
        'PG': 'Papua New Guinea',
        'PY': 'Paraguay',
        'PE': 'Peru',
        'PH': 'Philippines',
        'PN': 'Pitcairn',
        'PL': 'Poland',
        'PT': 'Portugal',
        'PR': 'Puerto Rico',
        'QA': 'Qatar',
        'RE': 'Reunion',
        'RO': 'Romania',
        'RU': 'Russian Federation',
        'RW': 'Rwanda',
        'BL': 'Saint Barthelemy',
        'SH': 'Saint Helena',
        'KN': 'Saint Kitts and Nevis',
        'LC': 'Saint Lucia',
        'MF': 'Saint Martin (French part)',
        'PM': 'Saint Pierre and Miquelon',
        'VC': 'Saint Vincent and the Grenadines',
        'WS': 'Samoa',
        'SM': 'San Marino',
        'ST': 'Sao Tome and Principe',
        'SA': 'Saudi Arabia',
        'SN': 'Senegal',
        'RS': 'Serbia',
        'SC': 'Seychelles',
        'SL': 'Sierra Leone',
        'SG': 'Singapore',
        'SX': 'Sint Maarten (Dutch part)',
        'SK': 'Slovakia',
        'SI': 'Slovenia',
        'SB': 'Solomon Islands',
        'SO': 'Somalia',
        'ZA': 'South Africa',
        'GS': 'South Georgia and the South Sandwich Islands',
        'SS': 'South Sudan',
        'ES': 'Spain',
        'LK': 'Sri Lanka',
        'SD': 'Sudan',
        'SR': 'Suriname',
        'SJ': 'Svalbard and Jan Mayen',
        'SZ': 'Swaziland',
        'SE': 'Sweden',
        'CH': 'Switzerland',
        'SY': 'Syrian Arab Republic',
        'TW': 'Taiwan, Province of China',
        'TJ': 'Tajikistan',
        'TZ': 'Tanzania, United Republic of',
        'TH': 'Thailand',
        'TL': 'Timor-Leste',
        'TG': 'Togo',
        'TK': 'Tokelau',
        'TO': 'Tonga',
        'TT': 'Trinidad and Tobago',
        'TN': 'Tunisia',
        'TR': 'Turkey',
        'TM': 'Turkmenistan',
        'TC': 'Turks and Caicos Islands',
        'TV': 'Tuvalu',
        'UG': 'Uganda',
        'UA': 'Ukraine',
        'AE': 'United Arab Emirates',
        'GB': 'United Kingdom of Great Britain and Northern Ireland',
        'US': 'United States of America',
        'UY': 'Uruguay',
        'UZ': 'Uzbekistan',
        'VU': 'Vanuatu',
        'VE': 'Venezuela (Bolivarian Republic of)',
        'VN': 'Viet Nam',
        'VG': 'Virgin Islands (British)',
        'VI': 'Virgin Islands (U.S.)',
        'WF': 'Wallis and Futuna',
        'EH': 'Western Sahara',
        'YE': 'Yemen',
        'ZM': 'Zambia',
        'ZW': 'Zimbabwe'
    };
}