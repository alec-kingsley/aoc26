# Day 1

## How it Works

I first created a comptime array where the indeces corresponding to the ascii
characters in "roygbv" represented 0-8.

With this, I read input differently in each part:

For part 1, I check each letter to see if it is <= the previous one. If so, I
increment a counter representing the # of total sets seen (r through v).

At the end, all I need to store is the total # of sets seen and the last letter
seen. With this, the result is just
`(set_size) * (#_sets_seen) + (last_letter)`

For part 2, as I read the input, I store each value in an array representing
the # seen of each.
I notice that the optimal ordering is red followed by the remaining colors in
reverse order (red is first since we start on red, and reverse order allows for
each color switch after red to jump a segment)
I then just calculate the same 3 values for part 1 based on the counts and
expected best ordering.

## Mistakes I Made

Looking for a `seek` function, I attempted to type `reader.seek` and ZLS
auto-completed it, only for it to be a constant  field of the reader, not a
variable.

My one issue with Zig so far is its lack of encapsulation... This is a good
example of why. I really think fields should only be exposed if they're meant
to be accessed, and private should be default.

In C I tend to use the pattern

`my_struct.h`:
```c
typedef struct MyStruct MyStruct;
```

`my_struct.c`:
```c
struct MyStruct {
  /* contents... */
};
```

But I'm not sure if there's anything like that for Zig...

## What I Learned

This is my first time using Zig's `test` feature! I put all of the examples
from the description into their own unit tests, and used a reader on the
strings to provide a similar interface as with the file.

This is incredibly nice and something I wish C had. Too many times I have had
to implement my own `iostream` in C for similar purposes, or simply wouldn't
bother to attempt to re-use code meant to work on a file with a string.
