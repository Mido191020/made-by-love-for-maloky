# CIE 205 — Lecture 8: Sorting I (Complete Structured Notes)

> **Course:** Data Structures & Algorithms (CIE 205 · Zewail City UST)  
> **Instructor:** Dr. Mohamed Tolba  
> **Source Slides:** All 43 slides rendered in [`slides/`](./slides/) (`slide_01.png` – `slide_43.png`)  
> **Interactive Site:** [`index.html`](./index.html) (*Made with love for Malak*)

---

## 1. Motivation & Definition (Slides 3–7)

- **Definition:** Sorting rearranges elements of an array or list into a defined monotonic order (ascending or descending) based on a comparison key.
- **Real-World Examples:** Contact lists (alphabetical), e-commerce prices (low to high), exam leaderboards, database indexing.
- **Why Do We Need Sorting?**
  1. **Faster Searching:** Unsorted array requires `O(n)` Linear Search; sorted array enables `O(log n)` Binary Search.
  2. **Easier Duplicate Detection:** Equal elements become adjacent.
  3. **Instant Order Statistics:** Min, Max, Median, and Top-K elements are immediately accessible.

---

## 2. Properties of Sorting (Slides 8–13)

| Property | Definition | Key Exam Note |
| :--- | :--- | :--- |
| **Stable** | Equal keys preserve their original relative order (`3a` stays before `3b`). | Essential for multi-key sorting (e.g., sort by name, then by grade). Using `>=` instead of `>` breaks stability. |
| **In-Place** | Uses `O(1)` auxiliary memory (no extra array proportional to `n`). | Bubble, Selection, and Insertion Sort are all in-place. |
| **Comparison-Based** | Determines order solely via pairwise comparisons (`<`, `>`). | Theoretical worst-case lower bound is `Ω(n log n)`. |
| **Adaptive** | Runs faster when input is already partially sorted. | Insertion Sort and flagged Bubble Sort achieve `O(n)` best case; Selection Sort is **not** adaptive (`Θ(n²)` always). |

---

## 3. Bubble Sort (Slides 14–22)

### Algorithm Steps
1. Run an outer pass loop `i` from `0` to `n - 2` (`n - 1` passes total).
2. Set `swapped = false` at the start of each pass.
3. Run an inner loop `j` from `0` to `n - i - 2` (skipping the last `i` elements already locked in place).
4. Compare adjacent elements `A[j]` and `A[j + 1]`. If `A[j] > A[j + 1]`, swap them and set `swapped = true`.
5. After the inner loop, if `!swapped`, break early (array is already sorted).

### Pseudocode (Slide 19)
```text
BubbleSort(A[0 ... n-1])
  n = length(A)
  for i = 0 to n - 2            // n - 1 passes
    swapped = false
    for j = 0 to n - i - 2      // last i elements already in place
      if A[j] > A[j + 1] then
        swap(A[j], A[j + 1])
        swapped = true
      end if
    end for
    if not swapped then break
  end for
end BubbleSort
```

### C++ Implementation (Slide 20)
```cpp
void bubbleSort(int arr[], int n) {
    for (int i = 0; i < n - 1; i++) {
        bool swapped = false; // Optimization: stop early
        for (int j = 0; j < n - i - 1; j++) {
            if (arr[j] > arr[j + 1]) {
                int temp = arr[j];
                arr[j] = arr[j + 1];
                arr[j + 1] = temp;
                swapped = true;
            }
        }
        if (!swapped) break;
    }
}
```

### Flowchart
```mermaid
flowchart TD
    Start(["Start BubbleSort(arr, n)"]) --> Outer{"i = 0; i < n - 1?"}
    Outer -- "No" --> End(["Array Sorted"])
    Outer -- "Yes" --> InitFlag["swapped = false; j = 0"]
    InitFlag --> Inner{"j < n - i - 1?"}
    Inner -- "Yes" --> Cmp{"arr[j] > arr[j + 1]?"}
    Cmp -- "Yes" --> Swap["Swap arr[j], arr[j + 1]<br/>swapped = true"]
    Cmp -- "No" --> IncJ["j++"]
    Swap --> IncJ
    IncJ --> Inner
    Inner -- "No" --> CheckFlag{"swapped == false?"}
    CheckFlag -- "Yes" --> End
    CheckFlag -- "No" --> IncI["i++"]
    IncI --> Outer
```

### Complexity & Example (`[5, 3, 8, 4, 2]`)
- **Pass 1 (`i=0`):** `[3, 5, 4, 2, 8]` (`8` locked)
- **Pass 2 (`i=1`):** `[3, 4, 2, 5, 8]` (`5` locked)
- **Pass 3 (`i=2`):** `[3, 2, 4, 5, 8]` (`4` locked)
- **Pass 4 (`i=3`):** `[2, 3, 4, 5, 8]` (`3` locked)
- **Complexity:** Best `O(n)` (with flag), Average `O(n²)`, Worst `O(n²)`, Space `O(1)`, Stable: **Yes**, Adaptive: **Yes**.

---

## 4. Selection Sort (Slides 23–30)

### Algorithm Steps
1. Move the boundary `i` of the unsorted subarray from `0` to `n - 2`.
2. Assume the first unsorted element is the minimum: `minIndex = i`.
3. Scan the remaining unsorted elements `j` from `i + 1` to `n - 1`. If `A[j] < A[minIndex]`, update `minIndex = j`.
4. After scanning, if `minIndex != i`, swap `A[i]` and `A[minIndex]`.
5. Repeat until the entire array is sorted.

### Pseudocode (Slide 26)
```text
SELECTION-SORT(A, n)
1.  for i <- 0 to n - 2 do
2.    minIndex <- i
3.    for j <- i + 1 to n - 1 do
4.      if A[j] < A[minIndex] then
5.        minIndex <- j
6.    end for
7.    if minIndex != i then
8.      swap A[i] and A[minIndex]
9.    end if
10. end for
```

### C++ Implementation (Slide 27)
```cpp
void selectionSort(int arr[], int n) {
    for (int i = 0; i < n - 1; i++) {
        int minIndex = i;
        for (int j = i + 1; j < n; j++) {
            if (arr[j] < arr[minIndex]) {
                minIndex = j;
            }
        }
        if (minIndex != i) {
            int temp = arr[i];
            arr[i] = arr[minIndex];
            arr[minIndex] = temp;
        }
    }
}
```

### Flowchart
```mermaid
flowchart TD
    Start(["Start SelectionSort(arr, n)"]) --> Outer{"i = 0; i < n - 1?"}
    Outer -- "No" --> End(["Array Sorted"])
    Outer -- "Yes" --> SetMin["minIndex = i; j = i + 1"]
    SetMin --> Inner{"j < n?"}
    Inner -- "Yes" --> Cmp{"arr[j] < arr[minIndex]?"}
    Cmp -- "Yes" --> Upd["minIndex = j"]
    Cmp -- "No" --> IncJ["j++"]
    Upd --> IncJ
    IncJ --> Inner
    Inner -- "No" --> NeedSwap{"minIndex != i?"}
    NeedSwap -- "Yes" --> Swap["Swap arr[i], arr[minIndex]"]
    NeedSwap -- "No" --> IncI["i++"]
    Swap --> IncI
    IncI --> Outer
```

### Complexity & Example (`[29, 10, 14, 37, 13]`)
- **Pass 0:** Min `10` → swap with `29` → `[10, 29, 14, 37, 13]`
- **Pass 1:** Min `13` → swap with `29` → `[10, 13, 14, 37, 29]`
- **Pass 2:** Min `14` → in place → `[10, 13, 14, 37, 29]`
- **Pass 3:** Min `29` → swap with `37` → `[10, 13, 14, 29, 37]`
- **Complexity:** Best `O(n²)`, Average `O(n²)`, Worst `O(n²)`, Space `O(1)`, Swaps: **At most `n - 1`**, Stable: **No**, Adaptive: **No**.

---

## 5. Insertion Sort (Slides 31–37)

### Algorithm Steps
1. Start from the second element (`i = 1`), treating `A[0]` as a sorted subarray of size 1.
2. Save `key = A[i]` and set `j = i - 1`.
3. While `j >= 0` and `A[j] > key`, shift `A[j]` one position to the right (`A[j + 1] = A[j]`) and decrement `j`.
4. Insert `key` into the opened slot: `A[j + 1] = key`.
5. Repeat until `i = n - 1`.

### Pseudocode (Slide 34)
```text
InsertionSort(A[0 .. n-1])
1. for i <- 1 to n - 1 do
2.   key <- A[i]
3.   j <- i - 1
4.   while j >= 0 and A[j] > key do
5.     A[j + 1] <- A[j]     // Shift right
6.     j <- j - 1           // Move left
7.   end while
8.   A[j + 1] <- key        // Insert key
9. end for
```

### C++ Implementation (Slide 35)
```cpp
void insertionSort(int arr[], int n) {
    for (int i = 1; i < n; ++i) {
        int key = arr[i];
        int j = i - 1;
        while (j >= 0 && arr[j] > key) {
            arr[j + 1] = arr[j];
            --j;
        }
        arr[j + 1] = key;
    }
}
```

### Flowchart
```mermaid
flowchart TD
    Start(["Start InsertionSort(arr, n)"]) --> Outer{"i = 1; i < n?"}
    Outer -- "No" --> End(["Array Sorted"])
    Outer -- "Yes" --> Pick["key = arr[i]; j = i - 1"]
    Pick --> While{"j >= 0 AND arr[j] > key?"}
    While -- "Yes" --> Shift["arr[j + 1] = arr[j]<br/>j = j - 1"]
    Shift --> While
    While -- "No" --> Insert["arr[j + 1] = key<br/>i++"]
    Insert --> Outer
```

### Complexity & Example (`[7, 3, 5, 2]`)
- **Pass 1 (`key = 3`):** `[3, 7, 5, 2]`
- **Pass 2 (`key = 5`):** `[3, 5, 7, 2]`
- **Pass 3 (`key = 2`):** `[2, 3, 5, 7]`
- **Complexity:** Best `O(n)`, Average `O(n²)`, Worst `O(n²)`, Space `O(1)`, Stable: **Yes**, Adaptive: **Yes**.

---

## 6. Quick Revision Memory Trick Table

| Algorithm | Memory Trick | Core Action | What Happens Each Pass |
| :--- | :--- | :--- | :--- |
| **Bubble Sort** | `Compare -> Swap -> Move -> Repeat` | Compare & Swap adjacent pairs | Largest unsorted element moves to the end |
| **Selection Sort** | `Find Minimum -> Swap -> Move -> Repeat` | Find Minimum & Swap once | Smallest unsorted element moves to the beginning |
| **Insertion Sort** | `Take -> Compare -> Shift -> Insert -> Repeat` | Take, Shift & Insert | Inserts each element into its correct position in the sorted prefix |

> **Exam Study Tip:** Write the **Pseudocode from memory first** before translating into C++. Once the loop bounds and sorted-partition invariant are clear, C++ syntax follows naturally.

---

## 7. Comparison & Which One to Choose? (Slides 38–40)

| Feature | Bubble Sort | Selection Sort | Insertion Sort |
| :--- | :--- | :--- | :--- |
| **Best Case** | `O(n)` (with flag) | `O(n²)` | `O(n)` |
| **Average / Worst Case** | `O(n²)` | `O(n²)` | `O(n²)` |
| **Space** | `O(1)` | `O(1)` | `O(1)` |
| **Stable?** | Yes | No | Yes |
| **Swaps / Writes** | Many (`O(n²)`) | Few (at most `n - 1`) | Shifts (`O(n²)` worst, `0` best) |
| **Best Use Case** | Teaching / visualization | Expensive writes (Flash / EEPROM) | Small or nearly sorted arrays (used inside **Timsort**) |

---

## 8. Dr. Tolba's 5 Common Mistakes (Slide 42)

1. **Wrong loop bounds:** `for (int j = 0; j <= n; j++)` causes out-of-bounds access → Fix: `j < n - 1`.
2. **Swapping incorrectly:** `arr[j] = arr[j+1]; arr[j+1] = arr[j];` overwrites the value → Fix: use `int temp = arr[j];`.
3. **Comparing wrong indices:** `if (arr[i] > arr[j+1])` compares non-adjacent items → Fix: `if (arr[j] > arr[j+1])`.
4. **Forgetting the last pass:** `for (int i = 0; i < n - 2; i++)` leaves the array unsorted → Fix: `i < n - 1`.
5. **Incorrect inner-loop termination:** `for (int j = 0; j < n - 1; j++)` does wasted comparisons on the already-sorted tail → Fix: `j < n - 1 - i`.
