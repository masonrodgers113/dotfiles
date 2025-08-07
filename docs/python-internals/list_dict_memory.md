=== Size of list vs. dict with varying elements ===
empty list: 56
empty dict: 64
 0 elements → list:    56 bytes, dict:    64 bytes
 1 elements → list:    64 bytes, dict:   232 bytes
 2 elements → list:    72 bytes, dict:   232 bytes
 4 elements → list:    88 bytes, dict:   232 bytes
 8 elements → list:   120 bytes, dict:   360 bytes
16 elements → list:   184 bytes, dict:   640 bytes
32 elements → list:   312 bytes, dict:  1176 bytes

=== C struct sizes for PyObject_HEAD and PyListObject ===
PyObject_HEAD (2 pointers): 16 bytes
sizeof(PyListObject): 40 bytes

Q1: How does sys.getsizeof jump when you increase list lenfth by one?
When you append into a full list, CPython roughly doubles its allocated slots.
Extra slots = the old capacity. Geometric growth gives O(1) appends.

Q2: For each n, what is the ratio of dict size to its entry count?

Q3: Based on your data and the C struct overhead, what is the approximate per-element
memory overhead for lists vs. dicts?
For lists its roughly 9.75 bytes per element. For dicts its roughly 34 bytes per 
element. 

Explains why lists are extremeley compact but grow chunks, whereas dicts trade higher
per-entry overhead for low collision rates and very fast lookups.

