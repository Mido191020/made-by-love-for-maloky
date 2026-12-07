# CIE 205 — Problem Set 7: Sorting Algorithms (Complete Verified Solutions)

> **Course:** Data Structures & Algorithms (CIE 205 · Zewail City UST)  
> **Topic:** Bubble Sort, Selection Sort, Insertion Sort (Left-Sorted, Descending, Right-Sorted) & Merge Sort  
> **Companion Lecture Notes:** [`Sorting_I_Full_Lecture.md`](./Sorting_I_Full_Lecture.md)  
> **Interactive Visualizer:** [`index.html`](./index.html) (*Made with love for Malak*)

---

## Part I — Elementary Sorting Algorithms

**Given Array (`n = 10`):**
```text
Index:   0   1   2   3   4   5   6   7   8   9
Array: [53, 86, 30, 99, 15, 76, 45, 64, 21, 92]
```

> **Notation:** The vertical bar `|` separates the **sorted partition** from the **unsorted partition**.
> - In **Left-Sorted** algorithms, the sorted partition grows from index `0` rightward: `[sorted | unsorted]`.
> - In **Right-Sorted** algorithms, the sorted partition grows from index `n - 1` leftward: `[unsorted | sorted]`.

---

### Q1. Ascending Order — Left-Sorted Partition

#### Q1.1 Bubble Sort (Ascending, Left-Sorted)
In **Left-Sorted Bubble Sort**, each pass scans from right to left (`j = n - 1` down to `i + 1`) so the **smallest** unsorted element bubbles to index `i`. With the `swapped` early-exit optimization, it terminates as soon as a pass performs `0` swaps.

| Pass | Outer `i` | Array State (`[Sorted \| Unsorted]`) | Comparisons | Swaps | `swapped` |
| :---: | :---: | :--- | :---: | :---: | :---: |
| Initial | — | `[53, 86, 30, 99, 15, 76, 45, 64, 21, 92]` | — | — | — |
| **Pass 1** | `i = 0` | `[15 \| 53, 86, 30, 99, 21, 76, 45, 64, 92]` | 9 | 7 | `true` |
| **Pass 2** | `i = 1` | `[15, 21 \| 53, 86, 30, 99, 45, 76, 64, 92]` | 8 | 5 | `true` |
| **Pass 3** | `i = 2` | `[15, 21, 30 \| 53, 86, 45, 99, 64, 76, 92]` | 7 | 4 | `true` |
| **Pass 4** | `i = 3` | `[15, 21, 30, 45 \| 53, 86, 64, 99, 76, 92]` | 6 | 3 | `true` |
| **Pass 5** | `i = 4` | `[15, 21, 30, 45, 53 \| 64, 86, 76, 99, 92]` | 5 | 2 | `true` |
| **Pass 6** | `i = 5` | `[15, 21, 30, 45, 53, 64 \| 76, 86, 92, 99]` | 4 | 2 | `true` |
| **Pass 7** | `i = 6` | `[15, 21, 30, 45, 53, 64, 76 \| 86, 92, 99]` | 3 | 0 | `false` *(Early Exit)* |

- **Totals (with early exit):** `42` comparisons, `23` swaps (`69` array writes).
- *(Note: Standard Lecture 8 Bubble Sort scans left-to-right and naturally builds a Right-Sorted partition — see Q3.1 below.)*

---

#### Q1.2 Selection Sort (Ascending, Left-Sorted)
Each pass finds `minIndex` in `A[i .. n-1]` and swaps `A[i]` with `A[minIndex]` if `minIndex != i`.

| Pass | Outer `i` | Array State (`[Sorted \| Unsorted]`) | Action (`min` found) | Comparisons | Swaps |
| :---: | :---: | :--- | :--- | :---: | :---: |
| Initial | — | `[53, 86, 30, 99, 15, 76, 45, 64, 21, 92]` | — | — | — |
| **Pass 1** | `i = 0` | `[15 \| 86, 30, 99, 53, 76, 45, 64, 21, 92]` | `min = 15` (idx 4), `swap(53, 15)` | 9 | 1 |
| **Pass 2** | `i = 1` | `[15, 21 \| 30, 99, 53, 76, 45, 64, 86, 92]` | `min = 21` (idx 8), `swap(86, 21)` | 8 | 1 |
| **Pass 3** | `i = 2` | `[15, 21, 30 \| 99, 53, 76, 45, 64, 86, 92]` | `min = 30` (idx 2), no swap | 7 | 0 |
| **Pass 4** | `i = 3` | `[15, 21, 30, 45 \| 53, 76, 99, 64, 86, 92]` | `min = 45` (idx 6), `swap(99, 45)` | 6 | 1 |
| **Pass 5** | `i = 4` | `[15, 21, 30, 45, 53 \| 76, 99, 64, 86, 92]` | `min = 53` (idx 4), no swap | 5 | 0 |
| **Pass 6** | `i = 5` | `[15, 21, 30, 45, 53, 64 \| 99, 76, 86, 92]` | `min = 64` (idx 7), `swap(76, 64)` | 4 | 1 |
| **Pass 7** | `i = 6` | `[15, 21, 30, 45, 53, 64, 76 \| 99, 86, 92]` | `min = 76` (idx 7), `swap(99, 76)` | 3 | 1 |
| **Pass 8** | `i = 7` | `[15, 21, 30, 45, 53, 64, 76, 86 \| 99, 92]` | `min = 86` (idx 8), `swap(99, 86)` | 2 | 1 |
| **Pass 9** | `i = 8` | `[15, 21, 30, 45, 53, 64, 76, 86, 92 \| 99]` | `min = 92` (idx 9), `swap(99, 92)` | 1 | 1 |

- **Totals:** `45` comparisons (`n(n-1)/2`), `7` swaps (`21` array writes).

---

#### Q1.3 Insertion Sort (Ascending, Left-Sorted)
Starts with `A[0]` as sorted. For each `i = 1 .. n-1`, picks `key = A[i]`, shifts all elements `> key` in `A[0 .. i-1]` right by one slot, and inserts `key` at `A[j + 1]`.

| Pass | `i` | `key` | Array State (`[Sorted \| Unsorted]`) | Comparisons | Shifts |
| :---: | :---: | :---: | :--- | :---: | :---: |
| Initial | — | — | `[53 \| 86, 30, 99, 15, 76, 45, 64, 21, 92]` | — | — |
| **Pass 1** | `1` | `86` | `[53, 86 \| 30, 99, 15, 76, 45, 64, 21, 92]` | 1 | 0 |
| **Pass 2** | `2` | `30` | `[30, 53, 86 \| 99, 15, 76, 45, 64, 21, 92]` | 2 | 2 |
| **Pass 3** | `3` | `99` | `[30, 53, 86, 99 \| 15, 76, 45, 64, 21, 92]` | 1 | 0 |
| **Pass 4** | `4` | `15` | `[15, 30, 53, 86, 99 \| 76, 45, 64, 21, 92]` | 4 | 4 |
| **Pass 5** | `5` | `76` | `[15, 30, 53, 76, 86, 99 \| 45, 64, 21, 92]` | 3 | 2 |
| **Pass 6** | `6` | `45` | `[15, 30, 45, 53, 76, 86, 99 \| 64, 21, 92]` | 5 | 4 |
| **Pass 7** | `7` | `64` | `[15, 30, 45, 53, 64, 76, 86, 99 \| 21, 92]` | 4 | 3 |
| **Pass 8** | `8` | `21` | `[15, 21, 30, 45, 53, 64, 76, 86, 99 \| 92]` | 8 | 7 |
| **Pass 9** | `9` | `92` | `[15, 21, 30, 45, 53, 64, 76, 86, 92, 99]` | 2 | 1 |

- **Totals:** `30` comparisons, `23` shifts (+ `9` key placements = `32` array writes).

---

### Q2. Descending Order (Left-Sorted)

To sort in **descending** order, flip the comparison operator (`<` ↔ `>`):
- **Bubble Sort (Left-Sorted):** swap when `arr[j] > arr[j - 1]` (largest bubbles left).
- **Selection Sort:** find `maxIndex` (`arr[j] > arr[maxIndex]`).
- **Insertion Sort:** shift while `j >= 0 && arr[j] < key`.

#### Q2.1 Bubble Sort (Descending, Left-Sorted)

| Pass | Outer `i` | Array State (`[Sorted \| Unsorted]`) | Comparisons | Swaps | `swapped` |
| :---: | :---: | :--- | :---: | :---: | :---: |
| Initial | — | `[53, 86, 30, 99, 15, 76, 45, 64, 21, 92]` | — | — | — |
| **Pass 1** | `i = 0` | `[99 \| 53, 86, 30, 92, 15, 76, 45, 64, 21]` | 9 | 8 | `true` |
| **Pass 2** | `i = 1` | `[99, 92 \| 53, 86, 30, 76, 15, 64, 45, 21]` | 8 | 5 | `true` |
| **Pass 3** | `i = 2` | `[99, 92, 86 \| 53, 76, 30, 64, 15, 45, 21]` | 7 | 3 | `true` |
| **Pass 4** | `i = 3` | `[99, 92, 86, 76 \| 53, 64, 30, 45, 15, 21]` | 6 | 3 | `true` |
| **Pass 5** | `i = 4` | `[99, 92, 86, 76, 64 \| 53, 45, 30, 21, 15]` | 5 | 3 | `true` |
| **Pass 6** | `i = 5` | `[99, 92, 86, 76, 64, 53 \| 45, 30, 21, 15]` | 4 | 0 | `false` *(Early Exit)* |

- **Totals (Left-Sorted, early exit):** `39` comparisons, `22` swaps.

*(Reference — Standard Right-Sorted Descending Bubble Sort, swapping when `arr[j] < arr[j + 1]` so the smallest bubbles right: Pass 1 `[86, 53, 99, 30, 76, 45, 64, 21, 92 | 15]`, Pass 2 `[86, 99, 53, 76, 45, 64, 30, 92 | 21, 15]`, Pass 3 `[99, 86, 76, 53, 64, 45, 92 | 30, 21, 15]`, Pass 4 `[99, 86, 76, 64, 53, 92 | 45, 30, 21, 15]`, Pass 5 `[99, 86, 76, 64, 92 | 53, 45, 30, 21, 15]`, Pass 6 `[99, 86, 76, 92 | 64, 53, 45, 30, 21, 15]`, Pass 7 `[99, 86, 92 | 76, 64, 53, 45, 30, 21, 15]`, Pass 8 `[99, 92 | 86, 76, 64, 53, 45, 30, 21, 15]`, Pass 9 `[99 | 92, 86, 76, 64, 53, 45, 30, 21, 15]` — `45` comparisons, `22` swaps.)*

---

#### Q2.2 Selection Sort (Descending, Left-Sorted)

| Pass | Outer `i` | Array State (`[Sorted \| Unsorted]`) | Action (`max` found) | Comparisons | Swaps |
| :---: | :---: | :--- | :--- | :---: | :---: |
| Initial | — | `[53, 86, 30, 99, 15, 76, 45, 64, 21, 92]` | — | — | — |
| **Pass 1** | `i = 0` | `[99 \| 86, 30, 53, 15, 76, 45, 64, 21, 92]` | `max = 99` (idx 3), `swap(53, 99)` | 9 | 1 |
| **Pass 2** | `i = 1` | `[99, 92 \| 30, 53, 15, 76, 45, 64, 21, 86]` | `max = 92` (idx 9), `swap(86, 92)` | 8 | 1 |
| **Pass 3** | `i = 2` | `[99, 92, 86 \| 53, 15, 76, 45, 64, 21, 30]` | `max = 86` (idx 9), `swap(30, 86)` | 7 | 1 |
| **Pass 4** | `i = 3` | `[99, 92, 86, 76 \| 15, 53, 45, 64, 21, 30]` | `max = 76` (idx 5), `swap(53, 76)` | 6 | 1 |
| **Pass 5** | `i = 4` | `[99, 92, 86, 76, 64 \| 53, 45, 15, 21, 30]` | `max = 64` (idx 7), `swap(15, 64)` | 5 | 1 |
| **Pass 6** | `i = 5` | `[99, 92, 86, 76, 64, 53 \| 45, 15, 21, 30]` | `max = 53` (idx 5), no swap | 4 | 0 |
| **Pass 7** | `i = 6` | `[99, 92, 86, 76, 64, 53, 45 \| 15, 21, 30]` | `max = 45` (idx 6), no swap | 3 | 0 |
| **Pass 8** | `i = 7` | `[99, 92, 86, 76, 64, 53, 45, 30 \| 21, 15]` | `max = 30` (idx 9), `swap(15, 30)` | 2 | 1 |
| **Pass 9** | `i = 8` | `[99, 92, 86, 76, 64, 53, 45, 30, 21 \| 15]` | `max = 21` (idx 8), no swap | 1 | 0 |

- **Totals:** `45` comparisons, `6` swaps (`18` array writes).

---

#### Q2.3 Insertion Sort (Descending, Left-Sorted)

| Pass | `i` | `key` | Array State (`[Sorted \| Unsorted]`) | Comparisons | Shifts |
| :---: | :---: | :---: | :--- | :---: | :---: |
| Initial | — | — | `[53 \| 86, 30, 99, 15, 76, 45, 64, 21, 92]` | — | — |
| **Pass 1** | `1` | `86` | `[86, 53 \| 30, 99, 15, 76, 45, 64, 21, 92]` | 1 | 1 |
| **Pass 2** | `2` | `30` | `[86, 53, 30 \| 99, 15, 76, 45, 64, 21, 92]` | 1 | 0 |
| **Pass 3** | `3` | `99` | `[99, 86, 53, 30 \| 15, 76, 45, 64, 21, 92]` | 3 | 3 |
| **Pass 4** | `4` | `15` | `[99, 86, 53, 30, 15 \| 76, 45, 64, 21, 92]` | 1 | 0 |
| **Pass 5** | `5` | `76` | `[99, 86, 76, 53, 30, 15 \| 45, 64, 21, 92]` | 4 | 3 |
| **Pass 6** | `6` | `45` | `[99, 86, 76, 53, 45, 30, 15 \| 64, 21, 92]` | 3 | 2 |
| **Pass 7** | `7` | `64` | `[99, 86, 76, 64, 53, 45, 30, 15 \| 21, 92]` | 5 | 4 |
| **Pass 8** | `8` | `21` | `[99, 86, 76, 64, 53, 45, 30, 21, 15 \| 92]` | 2 | 1 |
| **Pass 9** | `9` | `92` | `[99, 92, 86, 76, 64, 53, 45, 30, 21, 15]` | 9 | 8 |

- **Totals:** `29` comparisons, `22` shifts.

---

### Q3. Ascending Order — Right-Sorted Partition

In **Right-Sorted** algorithms, the sorted suffix grows from index `n - 1` leftward: `[Unsorted | Sorted]`.

#### Q3.1 Bubble Sort (Ascending, Right-Sorted — Standard Lecture 8)
Scans left-to-right (`j = 0 .. n - 2 - i`), bubbling the **largest** unsorted element to index `n - 1 - i`.

| Pass | Outer `i` | Array State (`[Unsorted \| Sorted]`) | Comparisons | Swaps | `swapped` |
| :---: | :---: | :--- | :---: | :---: | :---: |
| Initial | — | `[53, 86, 30, 99, 15, 76, 45, 64, 21, 92]` | — | — | — |
| **Pass 1** | `i = 0` | `[53, 30, 86, 15, 76, 45, 64, 21, 92 \| 99]` | 9 | 7 | `true` |
| **Pass 2** | `i = 1` | `[30, 53, 15, 76, 45, 64, 21, 86 \| 92, 99]` | 8 | 6 | `true` |
| **Pass 3** | `i = 2` | `[30, 15, 53, 45, 64, 21, 76 \| 86, 92, 99]` | 7 | 4 | `true` |
| **Pass 4** | `i = 3` | `[15, 30, 45, 53, 21, 64 \| 76, 86, 92, 99]` | 6 | 3 | `true` |
| **Pass 5** | `i = 4` | `[15, 30, 45, 21, 53 \| 64, 76, 86, 92, 99]` | 5 | 1 | `true` |
| **Pass 6** | `i = 5` | `[15, 30, 21, 45 \| 53, 64, 76, 86, 92, 99]` | 4 | 1 | `true` |
| **Pass 7** | `i = 6` | `[15, 21, 30 \| 45, 53, 64, 76, 86, 92, 99]` | 3 | 1 | `true` |
| **Pass 8** | `i = 7` | `[15, 21 \| 30, 45, 53, 64, 76, 86, 92, 99]` | 2 | 0 | `false` *(Early Exit)* |

- **Totals (with early exit):** `44` comparisons, `23` swaps.

---

#### Q3.2 Selection Sort (Ascending, Right-Sorted)
For `last = n - 1` down to `1`, finds `maxIndex` in `A[0 .. last]` and swaps `A[maxIndex]` with `A[last]`.

| Pass | `last` | Array State (`[Unsorted \| Sorted]`) | Action (`max` found) | Comparisons | Swaps |
| :---: | :---: | :--- | :--- | :---: | :---: |
| Initial | — | `[53, 86, 30, 99, 15, 76, 45, 64, 21, 92]` | — | — | — |
| **Pass 1** | `9` | `[53, 86, 30, 92, 15, 76, 45, 64, 21 \| 99]` | `max = 99` (idx 3), `swap(99, 92)` | 9 | 1 |
| **Pass 2** | `8` | `[53, 86, 30, 21, 15, 76, 45, 64 \| 92, 99]` | `max = 92` (idx 3), `swap(92, 21)` | 8 | 1 |
| **Pass 3** | `7` | `[53, 64, 30, 21, 15, 76, 45 \| 86, 92, 99]` | `max = 86` (idx 1), `swap(86, 64)` | 7 | 1 |
| **Pass 4** | `6` | `[53, 64, 30, 21, 15, 45 \| 76, 86, 92, 99]` | `max = 76` (idx 5), `swap(76, 45)` | 6 | 1 |
| **Pass 5** | `5` | `[53, 45, 30, 21, 15 \| 64, 76, 86, 92, 99]` | `max = 64` (idx 1), `swap(64, 45)` | 5 | 1 |
| **Pass 6** | `4` | `[15, 45, 30, 21 \| 53, 64, 76, 86, 92, 99]` | `max = 53` (idx 0), `swap(53, 15)` | 4 | 1 |
| **Pass 7** | `3` | `[15, 21, 30 \| 45, 53, 64, 76, 86, 92, 99]` | `max = 45` (idx 1), `swap(45, 21)` | 3 | 1 |
| **Pass 8** | `2` | `[15, 21 \| 30, 45, 53, 64, 76, 86, 92, 99]` | `max = 30` (idx 2), no swap | 2 | 0 |
| **Pass 9** | `1` | `[15 \| 21, 30, 45, 53, 64, 76, 86, 92, 99]` | `max = 21` (idx 1), no swap | 1 | 0 |

- **Totals:** `45` comparisons, `7` swaps.

---

#### Q3.3 Insertion Sort (Ascending, Right-Sorted)
Starts with `A[n - 1]` as the sorted suffix. For `i = n - 2` down to `0`, picks `key = A[i]`, shifts elements `< key` in `A[i + 1 .. n - 1]` **left** by one slot (`A[j - 1] = A[j]`), and inserts `key` at `A[j - 1]`.

| Pass | `i` | `key` | Array State (`[Unsorted \| Sorted]`) | Comparisons | Shifts |
| :---: | :---: | :---: | :--- | :---: | :---: |
| Initial | — | — | `[53, 86, 30, 99, 15, 76, 45, 64, 21 \| 92]` | — | — |
| **Pass 1** | `8` | `21` | `[53, 86, 30, 99, 15, 76, 45, 64 \| 21, 92]` | 1 | 0 |
| **Pass 2** | `7` | `64` | `[53, 86, 30, 99, 15, 76, 45 \| 21, 64, 92]` | 2 | 1 |
| **Pass 3** | `6` | `45` | `[53, 86, 30, 99, 15, 76 \| 21, 45, 64, 92]` | 2 | 1 |
| **Pass 4** | `5` | `76` | `[53, 86, 30, 99, 15 \| 21, 45, 64, 76, 92]` | 4 | 3 |
| **Pass 5** | `4` | `15` | `[53, 86, 30, 99 \| 15, 21, 45, 64, 76, 92]` | 1 | 0 |
| **Pass 6** | `3` | `99` | `[53, 86, 30 \| 15, 21, 45, 64, 76, 92, 99]` | 6 | 6 |
| **Pass 7** | `2` | `30` | `[53, 86 \| 15, 21, 30, 45, 64, 76, 92, 99]` | 3 | 2 |
| **Pass 8** | `1` | `86` | `[53 \| 15, 21, 30, 45, 64, 76, 86, 92, 99]` | 7 | 6 |
| **Pass 9** | `0` | `53` | `[15, 21, 30, 45, 53, 64, 76, 86, 92, 99]` | 5 | 4 |

- **Totals:** `31` comparisons, `23` shifts.
- **Invariant Check:** Notice that **every** Bubble Sort and Insertion Sort variant performs exactly **23 swaps/shifts** on `[53, 86, 30, 99, 15, 76, 45, 64, 21, 92]` in ascending order — because `23` is the exact **inversion count** of the array!

---

### Q4. Complexity Examples (Best, Average, and Worst Cases)

Let `n` be the array length (concrete examples shown for `n = 5`):

| Algorithm | Case | Concrete Example (`n = 5`) | Comparisons (Formula & `n=5`) | Swaps / Shifts (Formula & `n=5`) | Big-O Time |
| :--- | :--- | :--- | :--- | :--- | :---: |
| **Bubble Sort** *(with `swapped` flag)* | **Best** | `[1, 2, 3, 4, 5]` (already sorted) | `n - 1` (`4`) | `0` swaps | `O(n)` |
| **Bubble Sort** *(without flag)* | **Best** | `[1, 2, 3, 4, 5]` | `n(n - 1) / 2` (`10`) | `0` swaps | `O(n²)` |
| **Bubble Sort** | **Worst** | `[5, 4, 3, 2, 1]` (reverse sorted) | `n(n - 1) / 2` (`10`) | `n(n - 1) / 2` (`10` swaps = `30` writes) | `O(n²)` |
| **Bubble Sort** *(Turtle Trap)* | **Near-Worst** | `[2, 3, 4, 5, 1]` (1 element out of place at tail) | `n(n - 1) / 2` (`10`, cannot exit early!) | `n - 1` (`4` swaps) | `O(n²)` |
| **Selection Sort** | **Best** | `[1, 2, 3, 4, 5]` | `n(n - 1) / 2` (`10` — **always!**) | `0` swaps | `O(n²)` |
| **Selection Sort** | **Worst** | `[5, 4, 3, 2, 1]` or `[2, 3, 4, 5, 1]` | `n(n - 1) / 2` (`10`) | At most `n - 1` (`4` swaps for `[2,3,4,5,1]`) | `O(n²)` |
| **Insertion Sort** | **Best** | `[1, 2, 3, 4, 5]` (already sorted) | `n - 1` (`4`) | `0` shifts | `O(n)` |
| **Insertion Sort** | **Nearly Sorted** | `[1, 2, 4, 3, 5]` (`k = 1` inversion) | `O(n + k)` (`5`) | `k` (`1` shift) | `O(n + k)` |
| **Insertion Sort** | **Worst** | `[5, 4, 3, 2, 1]` (reverse sorted) | `n(n - 1) / 2` (`10`) | `n(n - 1) / 2` (`10` shifts) | `O(n²)` |

**Key Takeaways for Exam Questions:**
1. **Why is Selection Sort never `O(n)`?** Even on an already-sorted array, the inner loop must scan all `n - 1 - i` remaining elements to prove no smaller element exists.
2. **Why does Insertion Sort crush Bubble Sort in practice?** Every Bubble Sort swap does **3 array writes** (`temp = a; a = b; b = temp`), whereas each Insertion Sort shift does **1 array write** (`arr[j + 1] = arr[j]`). Also, Insertion Sort handles a **Turtle** (`[2, 3, 4, 5, 1]`) in `O(n)` (`2n - 2` comparisons), whereas standard right-bubbling Bubble Sort takes `O(n²)` because `1` only moves left by 1 slot per pass!

---

### Q5. Right-Sorted C++ Implementations (Ascending)

```cpp
#include <iostream>
using namespace std;

// 1. Right-Sorted Bubble Sort (Ascending)
// Largest unsorted element bubbles to index (n - 1 - i) each pass.
void bubbleSortRight(int arr[], int n) {
    for (int i = 0; i < n - 1; ++i) {
        bool swapped = false;
        for (int j = 0; j < n - 1 - i; ++j) {
            if (arr[j] > arr[j + 1]) {
                int temp = arr[j];
                arr[j] = arr[j + 1];
                arr[j + 1] = temp;
                swapped = true;
            }
        }
        if (!swapped) break; // Early exit if no swaps occurred
    }
}

// 2. Right-Sorted Selection Sort (Ascending)
// Finds maxIndex in [0 .. last] and swaps it into arr[last].
void selectionSortRight(int arr[], int n) {
    for (int last = n - 1; last > 0; --last) {
        int maxIndex = 0;
        for (int j = 1; j <= last; ++j) {
            if (arr[j] > arr[maxIndex]) {
                maxIndex = j;
            }
        }
        if (maxIndex != last) {
            int temp = arr[maxIndex];
            arr[maxIndex] = arr[last];
            arr[last] = temp;
        }
    }
}

// 3. Right-Sorted Insertion Sort (Ascending)
// Grows sorted suffix [i+1 .. n-1] from right to left; shifts smaller elements left.
void insertionSortRight(int arr[], int n) {
    for (int i = n - 2; i >= 0; --i) {
        int key = arr[i];
        int j = i + 1;
        while (j < n && arr[j] < key) {
            arr[j - 1] = arr[j]; // Shift left
            ++j;
        }
        arr[j - 1] = key; // Insert key into right-sorted partition
    }
}

void printArray(const char* label, const int arr[], int n) {
    cout << label << ": [";
    for (int i = 0; i < n; ++i) {
        cout << arr[i] << (i + 1 < n ? ", " : "");
    }
    cout << "]\n";
}

int main() {
    const int n = 10;
    int a1[n] = {53, 86, 30, 99, 15, 76, 45, 64, 21, 92};
    int a2[n] = {53, 86, 30, 99, 15, 76, 45, 64, 21, 92};
    int a3[n] = {53, 86, 30, 99, 15, 76, 45, 64, 21, 92};

    bubbleSortRight(a1, n);
    selectionSortRight(a2, n);
    insertionSortRight(a3, n);

    printArray("Bubble Right   ", a1, n);
    printArray("Selection Right", a2, n);
    printArray("Insertion Right", a3, n);
    return 0;
}
```

---

## Part II — Divide & Conquer (Merge Sort) & Algorithm Selection Scenarios

### Q1. Merge Sort Trace on `[10, 1, 23, 50, 4, 9, -4]`

**Input Array (`n = 7`):** `[10, 1, 23, 50, 4, 9, -4]`  
Using standard midpoint `mid = (left + right) / 2` (integer division):

#### Phase 1: Divide (Top-Down Recursive Splits)
```text
Level 0:                    [10, 1, 23, 50, 4, 9, -4]               (0..6, mid=3)
                            /                       \
Level 1:          [10, 1, 23, 50]                [4, 9, -4]         (0..3, mid=1 | 4..6, mid=5)
                   /           \                  /       \
Level 2:       [10, 1]       [23, 50]         [4, 9]      [-4]      (0..1 | 2..3 | 4..5 | 6..6)
               /    \        /     \          /    \        |
Level 3:     [10]   [1]    [23]   [50]      [4]    [9]    [-4]      (Base cases: size 1)
```

#### Phase 2: Conquer (Bottom-Up Sorted Merges)

| Merge Step | Left Subarray | Right Subarray | Merged Result | Comparisons |
| :---: | :--- | :--- | :--- | :---: |
| **1** | `[10]` | `[1]` | `[1, 10]` | `1` (`10 > 1`) |
| **2** | `[23]` | `[50]` | `[23, 50]` | `1` (`23 <= 50`) |
| **3** | `[1, 10]` | `[23, 50]` | `[1, 10, 23, 50]` | `2` (`1 <= 23`, `10 <= 23`, copy remainder) |
| **4** | `[4]` | `[9]` | `[4, 9]` | `1` (`4 <= 9`) |
| **5** | `[4, 9]` | `[-4]` | `[-4, 4, 9]` | `1` (`4 > -4`, copy remainder) |
| **6 (Final)** | `[1, 10, 23, 50]` | `[-4, 4, 9]` | `[-4, 1, 4, 9, 10, 23, 50]` | `4` (`1>-4`, `1<=4`, `10>4`, `10>9`, copy remainder) |

- **Final Sorted Output:** `[-4, 1, 4, 9, 10, 23, 50]`
- **Total Comparisons:** `1 + 1 + 2 + 1 + 1 + 4 = 10` comparisons!
- **Complexity:** Time `Θ(n log n)` in Best, Average, and Worst cases; Auxiliary Space `O(n)`; **Stable** (using `<=` when comparing `L[i] <= R[j]`); **Not In-Place**.

#### C++ Implementation (Merge Sort)
```cpp
#include <vector>
using namespace std;

void merge(int arr[], int left, int mid, int right) {
    int n1 = mid - left + 1;
    int n2 = right - mid;
    vector<int> L(n1), R(n2);

    for (int i = 0; i < n1; ++i) L[i] = arr[left + i];
    for (int j = 0; j < n2; ++j) R[j] = arr[mid + 1 + j];

    int i = 0, j = 0, k = left;
    while (i < n1 && j < n2) {
        if (L[i] <= R[j]) arr[k++] = L[i++]; // <= preserves stability
        else              arr[k++] = R[j++];
    }
    while (i < n1) arr[k++] = L[i++];
    while (j < n2) arr[k++] = R[j++];
}

void mergeSort(int arr[], int left, int right) {
    if (left >= right) return;
    int mid = left + (right - left) / 2;
    mergeSort(arr, left, mid);
    mergeSort(arr, mid + 1, right);
    merge(arr, left, mid, right);
}
```

---

### Q2. Choosing the Right Sorting Algorithm (Real-World & Exam Scenarios)

| # | Scenario | Best Choice | Why? (Algorithmic Justification) |
| :---: | :--- | :--- | :--- |
| **1** | **Array is small (`n <= 16..32`) or nearly sorted** (e.g., few elements out of place, or base case inside Timsort / Introsort) | **Insertion Sort** | Adaptive `O(n + k)` where `k` is inversion count; minimal constant overhead; cache-friendly; stable. |
| **2** | **Memory writes are very expensive** (e.g., Flash memory / EEPROM with limited write endurance, or swapping huge structs) | **Selection Sort** | Guarantees **at most `n - 1` swaps** (`O(n)` writes) regardless of input order — fewer writes than any other elementary sort. |
| **3** | **Large dataset (`n = 1,000,000`) requiring guaranteed `O(n log n)` worst-case AND stability** (e.g., multi-key database sorting: sort by Name, then by Grade) | **Merge Sort** | Guaranteed `Θ(n log n)` worst-case (unlike Quick Sort's `O(n²)` worst case) and **stable** when using `<=` in merge. |
| **4** | **Online / streaming data** (new elements arrive one at a time and the list must stay sorted after each arrival) | **Insertion Sort** | Online algorithm: inserts each arriving element into the already-sorted prefix in `O(n)` worst / `O(1)` best without restarting. |
| **5** | **Strict `O(1)` auxiliary memory on a tiny embedded buffer** (no heap allocation allowed) | **Insertion Sort** *(or Selection Sort if writes are costly)* | Strictly **in-place** (`O(1)` extra space), whereas Merge Sort requires `O(n)` auxiliary buffer. |
| **6** | **Already-sorted check with minimal code in a teaching demo** | **Bubble Sort (with `swapped` flag)** | Terminates in 1 pass (`n - 1` comparisons, `0` swaps) on sorted input; visually intuitive for teaching adjacent swaps, though outperformed by Insertion Sort in practice. |
| **7** | **Sorting linked lists of arbitrary size** | **Merge Sort** | Can split with slow/fast pointers and merge in `O(1)` extra pointer space (no random access needed, unlike Quick Sort/Heap Sort). |
