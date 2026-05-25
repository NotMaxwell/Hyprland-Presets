const std = @import("std");
const Io = std.Io;

const Hyprland_Presets = @import("Hyprland_Presets");

pub fn main(init: std.process.Init) !void {
    const home_dir = init.environ_map.get("HOME") orelse return error.HomeNotSet;
    const conf_dir = home_dir + "/.config/hypr";
}
