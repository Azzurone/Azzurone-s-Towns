package com.brightforge.towns;

import net.kyori.adventure.text.Component;
import org.bukkit.Bukkit;
import org.bukkit.command.*;
import org.bukkit.entity.Player;

import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.stream.Collectors;

public final class TownCommand implements CommandExecutor, TabCompleter {
    private final BrightForgeTowns plugin;

    public TownCommand(BrightForgeTowns plugin) { this.plugin = plugin; }

    @Override
    public boolean onCommand(CommandSender sender, Command command, String label, String[] args) {
        if (!(sender instanceof Player player)) {
            sender.sendMessage("This command can only be used by a player.");
            return true;
        }
        if (args.length == 0) {
            help(player);
            return true;
        }
        switch (args[0].toLowerCase(Locale.ROOT)) {
            case "new" -> {
                if (args.length != 2 || !validName(args[1])) {
                    player.sendMessage(Component.text("Usage: /town new <name> (3-16 letters, numbers or underscores)."));
                } else if (plugin.createTown(player, args[1])) {
                    player.sendMessage(Component.text("Town " + args[1] + " created!", net.kyori.adventure.text.format.NamedTextColor.GREEN));
                } else player.sendMessage(Component.text("That town already exists, or you are already in a town."));
            }
            case "join" -> {
                if (args.length != 2) player.sendMessage(Component.text("Usage: /town join <town_name>"));
                else if (plugin.joinTown(player, args[1])) player.sendMessage(Component.text("You joined " + args[1] + "!"));
                else player.sendMessage(Component.text("Town not found, or you are already in a town."));
            }
            case "invite" -> {
                if (args.length != 3) {
                    player.sendMessage(Component.text("Usage: /town invite <town_name> <player_name>"));
                    break;
                }
                Player target = Bukkit.getPlayerExact(args[2]);
                if (target == null) player.sendMessage(Component.text("That player must be online."));
                else if (plugin.invite(player, args[1], target)) player.sendMessage(Component.text("Invitation sent to " + target.getName() + "."));
                else player.sendMessage(Component.text("Only the town owner can invite, and the player must not already belong to a town."));
            }
            case "accept" -> {
                String townName = args.length > 1 ? args[1] : null;
                if (plugin.acceptInvite(player, townName)) player.sendMessage(Component.text("You joined the town!", net.kyori.adventure.text.format.NamedTextColor.GREEN));
                else player.sendMessage(Component.text("No matching pending invitation was found."));
            }
            case "leave" -> {
                Town left = plugin.leaveTown(player);
                if (left == null) player.sendMessage(Component.text("You are not in a town."));
                else player.sendMessage(Component.text("You left " + left.name() + "."));
            }
            case "list" -> {
                if (plugin.towns().isEmpty()) player.sendMessage(Component.text("No towns have been created yet."));
                else player.sendMessage(Component.text("Towns: " + plugin.towns().stream().map(Town::name).collect(Collectors.joining(", "))));
            }
            case "info" -> {
                Town town = args.length > 1 ? plugin.town(args[1]) : plugin.townOf(player.getUniqueId());
                if (town == null) player.sendMessage(Component.text("Town not found."));
                else player.sendMessage(Component.text(town.name() + " | Members: " + town.members().size()
                        + " | Owner: " + Bukkit.getOfflinePlayer(town.owner()).getName(), town.color()));
            }
            default -> help(player);
        }
        return true;
    }

    private boolean validName(String name) {
        return name.matches("[A-Za-z0-9_]{3,16}") && plugin.town(name) == null;
    }

    private void help(Player player) {
        player.sendMessage(Component.text("BrightForge Towns commands:"));
        player.sendMessage(Component.text("/town new <name>"));
        player.sendMessage(Component.text("/town join <name>"));
        player.sendMessage(Component.text("/town invite <name> <player>"));
        player.sendMessage(Component.text("/town accept [name]"));
        player.sendMessage(Component.text("/town leave"));
        player.sendMessage(Component.text("/town list"));
        player.sendMessage(Component.text("/town info [name]"));
    }

    @Override
    public List<String> onTabComplete(CommandSender sender, Command command, String alias, String[] args) {
        if (args.length == 1) return filter(List.of("new", "join", "invite", "accept", "leave", "list", "info"), args[0]);
        if (args.length == 2 && List.of("join", "accept", "info").contains(args[0].toLowerCase(Locale.ROOT))) {
            return filter(plugin.towns().stream().map(Town::name).toList(), args[1]);
        }
        if (args.length == 3 && args[0].equalsIgnoreCase("invite")) {
            return filter(Bukkit.getOnlinePlayers().stream().map(Player::getName).toList(), args[2]);
        }
        return new ArrayList<>();
    }

    private List<String> filter(List<String> options, String prefix) {
        return options.stream().filter(s -> s.toLowerCase(Locale.ROOT).startsWith(prefix.toLowerCase(Locale.ROOT))).toList();
    }
}
