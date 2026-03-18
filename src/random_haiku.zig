// random_haiku.zig — Nintendo haiku picker (supports Ñ)
//
// Build & run:
//   zig build-exe src/random_haiku.zig -femit-bin=bin/random_haiku_zig
//   ./bin/random_haiku_zig

const std = @import("std");

const letters = [_][]const u8{
    "A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M",
    "N", "Ñ", "O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z",
};

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    // Seed RNG from current time
    var prng = std.Random.DefaultPrng.init(@intCast(std.time.timestamp()));
    const rand = prng.random();
    const letter = letters[rand.intRangeAtMost(usize, 0, letters.len - 1)];

    // Resolve executable directory
    var exe_buf: [std.fs.max_path_bytes]u8 = undefined;
    const exe_path = try std.fs.selfExePath(&exe_buf);
    const exe_dir = std.fs.path.dirname(exe_path) orelse ".";

    const filename = try std.fmt.allocPrint(allocator, "{s}.txt", .{letter});
    defer allocator.free(filename);
    const path = try std.fs.path.join(allocator, &.{ exe_dir, "..", "haikus", filename });
    defer allocator.free(path);

    const file = try std.fs.openFileAbsolute(path, .{});
    defer file.close();

    const contents = try file.readToEndAlloc(allocator, 4096);
    defer allocator.free(contents);

    const msg = try std.fmt.allocPrint(allocator, "--- {s} ---\n{s}\n", .{ letter, contents });
    defer allocator.free(msg);
    _ = try std.posix.write(1, msg);
}
