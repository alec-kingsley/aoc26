const std = @import("std");

const rainbow = "roygbv";
const roygbv_to_values = blk: {
    var values: [128]u8 = undefined;
    for (rainbow, 0..) |c, i| {
        values[c] = @intCast(i);
    }
    break :blk values;
};

fn part1(reader: *std.Io.Reader) u64 {
    var last_letter: u8 = 0;
    var letter: u8 = undefined;
    var waypoint_sets_seen: u16 = 0;
    while (1 == reader.readSliceShort((&letter)[0..1]) catch 0) {
        letter = roygbv_to_values[letter];
        if (letter <= last_letter) waypoint_sets_seen += 1;
        last_letter = letter;
    }

    return waypoint_sets_seen * rainbow.len + last_letter;
}

fn part2(reader: *std.Io.Reader) u64 {
    var letter: u8 = undefined;
    var roygbv_to_counts: [rainbow.len]u16 = @splat(0);
    while (1 == reader.readSliceShort((&letter)[0..1]) catch 0) {
        roygbv_to_counts[roygbv_to_values[letter]] += 1;
    }

    var most_waypoint_sets_possible: u16 = roygbv_to_counts[0];

    // red then backwards order
    var last_letter: u8 = 0;
    for (0..rainbow.len - 1) |i| {
        const color = rainbow.len - 1 - i;
        const color_ct = roygbv_to_counts[color];
        if (color_ct != 0) last_letter = @intCast(color);
        most_waypoint_sets_possible += color_ct;
    }
    if (last_letter != 0 and roygbv_to_counts[0] != 0) most_waypoint_sets_possible -= 1;

    return most_waypoint_sets_possible * rainbow.len + last_letter;
}

pub fn main(init: std.process.Init) !void {
    const cwd = std.Io.Dir.cwd();
    const input_file = try cwd.openFile(init.io, "input.txt", .{ .mode = .read_only });
    defer input_file.close(init.io);

    var read_buffer: [1024]u8 = undefined;
    var file = input_file.reader(init.io, &read_buffer);
    const reader = &file.interface;

    var stdout_buffer: [128]u8 = undefined;
    var stdout_writer = std.Io.File.stdout().writer(init.io, &stdout_buffer);
    const stdout = &stdout_writer.interface;
    try stdout.print("Part 1: {}\n", .{part1(reader)});
    try file.seekTo(0);
    try stdout.print("Part 2: {}\n", .{part2(reader)});
    try stdout.flush();
}

test "part1 example 1" {
    var reader = std.Io.Reader.fixed("obbvb");
    try std.testing.expectEqual(16, part1(&reader));
}

test "part1 example 2" {
    var reader = std.Io.Reader.fixed("roygbv");
    try std.testing.expectEqual(11, part1(&reader));
}

test "part1 example 3" {
    var reader = std.Io.Reader.fixed("vbgyor");
    try std.testing.expectEqual(30, part1(&reader));
}

test "part1 example 4" {
    var reader = std.Io.Reader.fixed("vvvvvv");
    try std.testing.expectEqual(35, part1(&reader));
}

test "part2 example 1" {
    var reader = std.Io.Reader.fixed("rybryb");
    try std.testing.expectEqual(32, part2(&reader));
}

test "part2 example 2" {
    var reader = std.Io.Reader.fixed("vrvbvg");
    try std.testing.expectEqual(33, part2(&reader));
}

test "part2 example 3" {
    var reader = std.Io.Reader.fixed("groovyyoyo");
    try std.testing.expectEqual(55, part2(&reader));
}

test "part2 example 4" {
    var reader = std.Io.Reader.fixed("roygbvroygbvroygbv");
    try std.testing.expectEqual(103, part2(&reader));
}
