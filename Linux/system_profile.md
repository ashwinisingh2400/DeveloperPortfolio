# Linux System Profile

**Environment:** Google Cloud Shell running Ubuntu. These details describe its virtual machine.

| Component | Specification |
|---|---|
| CPU | Intel(R) Xeon(R) CPU @ 2.20GHz |
| CPU cores | 1 core per socket; 2 logical CPUs reported |
| RAM | 7.8 GiB total; 5.9 GiB available when checked |
| Primary storage | `/dev/sda`, 125G PersistentDisk; physical SSD/HDD type is not reported |
| Operating system | Ubuntu 24.04.5 LTS (Noble Numbat) |
| Kernel | Linux 6.18.55+, x86_64 |

## Binary Number Representation

### Decimal 75 to binary

Divide by 2 and note each remainder:

- 75 ÷ 2 = 37, remainder 1
- 37 ÷ 2 = 18, remainder 1
- 18 ÷ 2 = 9, remainder 0
- 9 ÷ 2 = 4, remainder 1
- 4 ÷ 2 = 2, remainder 0
- 2 ÷ 2 = 1, remainder 0
- 1 ÷ 2 = 0, remainder 1

Reading the remainders from bottom to top: **75 in decimal = 1001011 in binary**.

### Binary 110101 to decimal

Using each digit's position:

**110101₂** = 1×2⁵ + 1×2⁴ + 0×2³ + 1×2² + 0×2¹ + 1×2⁰  
= 32 + 16 + 0 + 4 + 0 + 1  
= **53₁₀**

Computers use binary because electronic circuits can reliably represent two states: on and off.
