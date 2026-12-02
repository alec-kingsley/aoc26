# Day 1

## How it Works

### Reading Input

I noticed that each input was a 3-digit number, and so I read the input file
4 bytes at a time (3 bytes for the number, 1 for the new line).

I then manually convert that to an integer (it's faster since I know the format)

### Storing Data

I create a 1000-element array initialized to all 0's, and for each number I read
I increment that index of the array.

### Processing

I use a function to grab the top-3 values from the array all at once. To prepare
for the "unknown" part 2, I allowed the function to change both the comparator
it used to sort, and the number of elements it was extracting. This worked out!

## Mistakes I Made

I kept trying to get the `@splat` builtin to work with the slices passed to
functions, but I realized `@memset` serves that purpose better.

This made me question the purpose of `@splat` in a language with a design goal
of reducing unnecessary complexity, but I realized the alternative

```zig
var foo: [10]u8 = undefined;
@memset(foo, 0);
```

would necessitate that `foo` not be `const`.

## What I Learned

I have minimal experience with zig, so this was my first time doing file IO.

I also learned to make use of `@memset` where appropriate.
