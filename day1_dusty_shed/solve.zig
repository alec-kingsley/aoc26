const std = @import("std");

// return true iff `a` > `b`
const Comparator = fn (a: anytype, b: anytype) bool;

fn getLargest(comptime compare: Comparator, counts: [1000]u16, largest: []u16) void {
    var largest_counts: [10]u16 = undefined;
    const max_u16 = std.math.maxInt(u16);
    const default_value: u16 = if (compare(0, max_u16)) max_u16 else 0;
    @memset(largest_counts[0..largest.len], default_value);
    for (counts, 0..) |count, value| {
        if (count == 0) continue;
        if (compare(largest_counts[largest.len - 1], count)) continue;
        for (largest_counts[0..largest.len], 0..) |largest_count, i| {
            if (compare(count, largest_count)) {
                if (i + 1 != largest.len) {
                    @memmove(largest[i + 1 ..], largest[i .. largest.len - 1]);
                    @memmove(largest_counts[i + 1 .. largest.len], largest_counts[i .. largest.len - 1]);
                }
                largest[i] = @intCast(value);
                largest_counts[i] = @intCast(count);
                break;
            }
        }
    }
}

fn readDigit(c: u8) u16 {
    return c - '0';
}

pub fn getCounts(io: std.Io, counts: *[1000]u16) !void {
    @memset(counts, 0);

    const cwd = std.Io.Dir.cwd();
    const input_file = try cwd.openFile(io, "input.txt", .{ .mode = .read_only });
    defer input_file.close(io);

    var read_buffer: [1024]u8 = undefined;
    var fr = input_file.reader(io, &read_buffer);
    var reader = &fr.interface;

    var int_buffer: [4]u8 = undefined;
    while (4 == reader.readSliceShort(&int_buffer) catch 0) {
        const val: u16 = readDigit(int_buffer[0]) * 100 +
            readDigit(int_buffer[1]) * 10 + readDigit(int_buffer[2]);
        counts[val] += 1;
    }
}

fn isGreater(a: anytype, b: anytype) bool {
    return a > b;
}

fn part1(stdout: *std.Io.Writer, counts: [1000]u16) !void {
    var values: [3]u16 = undefined;
    getLargest(isGreater, counts, &values);
    const product: u32 = @as(u32, values[0]) * @as(u32, values[1]) * @as(u32, values[2]);
    try stdout.print("Part 1: {} * {} * {} = {}\n", .{ values[0], values[1], values[2], product });
    try stdout.flush();
}

fn isLess(a: anytype, b: anytype) bool {
    return a < b;
}

fn part2(stdout: *std.Io.Writer, counts: [1000]u16) !void {
    var values: [3]u16 = undefined;
    getLargest(isLess, counts, &values);
    const product: u32 = @as(u32, values[0]) * @as(u32, values[1]) * @as(u32, values[2]);
    try stdout.print("Part 2: {} * {} * {} = {}\n", .{ values[0], values[1], values[2], product });
    try stdout.flush();
}

pub fn main(init: std.process.Init) !void {
    var counts: [1000]u16 = undefined;
    try getCounts(init.io, &counts);

    var stdout_buffer: [128]u8 = undefined;
    var stdout_writer = std.Io.File.stdout().writer(init.io, &stdout_buffer);
    const stdout = &stdout_writer.interface;

    try part1(stdout, counts);
    try part2(stdout, counts);
}
