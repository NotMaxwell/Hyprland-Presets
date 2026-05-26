const std = @import("std");
const Io = std.Io;

const Hyprland_Presets = @import("Hyprland_Presets");

pub fn main(init: std.process.Init) !void {
    const allocator = init.gpa;
    const home_dir = init.environ_map.get("HOME") orelse return error.HomeNotSet;
    const conf_dir = try std.fs.path.join(allocator, &.{
        home_dir,
        ".config",
        "hypr",
    });
    defer allocator.free(conf_dir);

    std.debug.print("hyperland config: {s}\n", .{conf_dir});
}
