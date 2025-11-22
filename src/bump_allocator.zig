const std = @import("std");

//interface for a custom memory allocator
const Allocator = std.mem.Allocator;
pub const Alignment = std.mem.Alignment;

const BUF_SIZE: usize = 64 * 1024; // 64 KiB backing buffer
var global_buf: [BUF_SIZE]u8 = undefined;

pub const BumpAllocator = struct {
    const Self = @This();

    bump_index: usize,

    pub fn alloc(self: *Self, len: usize, alignment: usize, ret_addr: usize) ?[]u8 {
        _ = ret_addr;
        // normalize alignment
        const a = if (alignment == 0) 1 else alignment;
        const mask = a - 1;
        if ((a & mask) != 0) return null; // alignment must be power of two

        const aligned = (self.bump_index + mask) & ~mask;
        if (aligned + len > global_buf.len) return null;

        const slice = global_buf[aligned .. aligned + len];
        self.bump_index = aligned + len;
        return slice;
    }

    pub fn init() Self {
        return Self{ .bump_index = 0 };
    }

    pub fn deinit(self: *Self) void {
        self.bump_index = 0;
    }
};
