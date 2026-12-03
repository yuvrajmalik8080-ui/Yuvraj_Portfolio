# System Profile & Binary Number Representation

## Hardware & OS Specifications

| Component | Specification |
| :--- | :--- |
| **CPU Model & Cores** | AMD Ryzen 5 7235HS (8 Cores) |
| **Total & Available RAM** | 24 GB Total RAM (24,842,968 kB) |
| **Primary Storage** | 512 GB NVMe SSD |
| **Operating System & Kernel** | Windows 11 (MINGW64_NT-10.0-26300 x86_64) |

---

## Binary Number Representation

### 1. Decimal `75` to Binary (Division-by-2 Method)
* `75 ÷ 2 = 37` remainder **1** (LSB)
* `37 ÷ 2 = 18` remainder **1**
* `18 ÷ 2 = 9` remainder **0**
* `9 ÷ 2 = 4` remainder **1**
* `4 ÷ 2 = 2` remainder **0**
* `2 ÷ 2 = 1` remainder **0**
* `1 ÷ 2 = 0` remainder **1** (MSB)

Reading the remainders from bottom to top: **`75` in decimal = `1001011` in binary.**

### 2. Binary `110101` to Decimal (Positional Weight Method)
$$\text{110101}_2 = (1 \times 2^5) + (1 \times 2^4) + (0 \times 2^3) + (1 \times 2^2) + (0 \times 2^1) + (1 \times 2^0)$$
$$= (1 \times 32) + (1 \times 16) + (0 \times 8) + (1 \times 4) + (0 \times 2) + (1 \times 1)$$
$$= 32 + 16 + 0 + 4 + 0 + 1 = \mathbf{53}$$

**`110101` in binary = `53` in decimal.**

### 3. Why Computers Use Binary Internally
Computers use binary internally because digital hardware is built from millions of microscopic transistors that reliably operate in two stable electrical voltage states—**ON (1)** and **OFF (0)**—minimizing signal interference and data errors.