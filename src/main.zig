const std = @import("std");
const BA = @import("bump_allocator.zig");
const BumpAllocator = BA.BumpAllocator;

pub fn main() !void {
    // create a concrete bump allocator instance and call its alloc method
    var bump = BumpAllocator.init();

    const maybe = bump.alloc(1024, 1, 0);
    if (maybe) |slice| {
        std.debug.print("allocated {d} bytes\n", .{slice.len});
    } else {
        std.debug.print("alloc returned null\n", .{});
    }
}
