package com.brightforge.towns;

import net.kyori.adventure.text.Component;
import net.kyori.adventure.text.format.NamedTextColor;
import org.bukkit.Bukkit;
import org.bukkit.ChatColor;
import org.bukkit.OfflinePlayer;
import org.bukkit.configuration.ConfigurationSection;
import org.bukkit.configuration.file.YamlConfiguration;
import org.bukkit.entity.Player;
import org.bukkit.event.EventHandler;
import org.bukkit.event.Listener;
import org.bukkit.event.player.PlayerJoinEvent;
import org.bukkit.scoreboard.Scoreboard;
import org.bukkit.scoreboard.Team;
import org.bukkit.plugin.java.JavaPlugin;

import java.io.File;
import java.io.IOException;
import java.util.*;

public final class BrightForgeTowns extends JavaPlugin implements Listener {
    private final Map<String, Town> towns = new LinkedHashMap<>();
    private final Map<UUID, UUID> invitations = new HashMap<>();
    private final List<NamedTextColor> palette = List.of(
            NamedTextColor.RED, NamedTextColor.BLUE, NamedTextColor.GREEN,
            NamedTextColor.YELLOW, NamedTextColor.LIGHT_PURPLE, NamedTextColor.AQUA,
            NamedTextColor.GOLD, NamedTextColor.DARK_AQUA, NamedTextColor.WHITE,
            NamedTextColor.GRAY
    );
    private File dataFile;

    @Override
    public void onEnable() {
        dataFile = new File(getDataFolder(), "towns.yml");
        loadTowns();
        Objects.requireNonNull(getCommand("town"), "town command missing")
                .setExecutor(new TownCommand(this));
        Objects.requireNonNull(getCommand("town")).setTabCompleter(new TownCommand(this));
        Bukkit.getPluginManager().registerEvents(this, this);
        Bukkit.getOnlinePlayers().forEach(this::refreshPlayerTag);
        getLogger().info("BrightForge Towns enabled. Loaded " + towns.size() + " towns.");
    }

    @Override
    public void onDisable() {
        saveTowns();
        Bukkit.getScoreboardManager().getMainScoreboard().getTeams().stream()
                .filter(team -> team.getName().startsWith("bft"))
                .toList().forEach(Team::unregister);
    }

    @EventHandler
    public void onJoin(PlayerJoinEvent event) {
        Bukkit.getScheduler().runTask(this, () -> refreshPlayerTag(event.getPlayer()));
    }

    public Collection<Town> towns() { return Collections.unmodifiableCollection(towns.values()); }
    public Town town(String name) { return towns.get(key(name)); }

    public Town townOf(UUID playerId) {
        return towns.values().stream().filter(t -> t.members().contains(playerId)).findFirst().orElse(null);
    }

    public boolean createTown(Player owner, String name) {
        String key = key(name);
        if (towns.containsKey(key) || townOf(owner.getUniqueId()) != null) return false;
        NamedTextColor color = palette.get(new Random().nextInt(palette.size()));
        Town town = new Town(UUID.randomUUID(), name, owner.getUniqueId(),
                Set.of(owner.getUniqueId()), color);
        towns.put(key, town);
        saveTowns();
        refreshAllTags();
        return true;
    }

    public boolean joinTown(Player player, String name) {
        Town town = town(name);
        if (town == null || townOf(player.getUniqueId()) != null) return false;
        town.members().add(player.getUniqueId());
        invitations.remove(player.getUniqueId());
        saveTowns();
        refreshAllTags();
        return true;
    }

    public boolean invite(Player owner, String townName, Player target) {
        Town town = town(townName);
        if (town == null || !town.owner().equals(owner.getUniqueId())
                || townOf(target.getUniqueId()) != null) return false;
        invitations.put(target.getUniqueId(), town.id());
        target.sendMessage(Component.text("You have been invited to join " + town.name()
                + ". Use /town accept " + town.name() + ".", town.color()));
        return true;
    }

    public boolean acceptInvite(Player player, String optionalTownName) {
        UUID invitedTownId = invitations.get(player.getUniqueId());
        if (invitedTownId == null || townOf(player.getUniqueId()) != null) return false;
        Town town = towns.values().stream().filter(t -> t.id().equals(invitedTownId)).findFirst().orElse(null);
        if (town == null || (optionalTownName != null && !key(town.name()).equals(key(optionalTownName)))) return false;
        town.members().add(player.getUniqueId());
        invitations.remove(player.getUniqueId());
        saveTowns();
        refreshAllTags();
        return true;
    }

    public Town leaveTown(Player player) {
        Town town = townOf(player.getUniqueId());
        if (town == null) return null;
        town.members().remove(player.getUniqueId());
        if (town.members().isEmpty()) {
            towns.remove(key(town.name()));
        } else if (town.owner().equals(player.getUniqueId())) {
            town.setOwner(town.members().iterator().next());
            OfflinePlayer newOwner = Bukkit.getOfflinePlayer(town.owner());
            if (newOwner.isOnline() && newOwner.getPlayer() != null) {
                newOwner.getPlayer().sendMessage(Component.text("You are now the owner of " + town.name() + ".", town.color()));
            }
        }
        saveTowns();
        refreshAllTags();
        return town;
    }

    public void refreshAllTags() {
        Bukkit.getOnlinePlayers().forEach(this::refreshPlayerTag);
    }

    private void refreshPlayerTag(Player player) {
        Scoreboard scoreboard = Bukkit.getScoreboardManager().getMainScoreboard();
        for (Team team : scoreboard.getTeams()) {
            if (team.getName().startsWith("bft")) team.removeEntry(player.getName());
        }
        Town town = townOf(player.getUniqueId());
        if (town == null) {
            player.playerListName(Component.text(player.getName()));
            return;
        }
        String teamName = "bft" + town.id().toString().replace("-", "").substring(0, 13);
        Team team = scoreboard.getTeam(teamName);
        if (team == null) team = scoreboard.registerNewTeam(teamName);
        team.prefix(Component.text("[" + town.name() + "] ").color(town.color()));
        team.color(ChatColor.valueOf(town.color().toString().toUpperCase(Locale.ROOT)));
        team.addEntry(player.getName());
        player.playerListName(Component.text("[" + town.name() + "] ", town.color())
                .append(Component.text(player.getName())));
    }

    private void loadTowns() {
        if (!dataFile.exists()) return;
        YamlConfiguration yaml = YamlConfiguration.loadConfiguration(dataFile);
        ConfigurationSection section = yaml.getConfigurationSection("towns");
        if (section == null) return;
        for (String idText : section.getKeys(false)) {
            ConfigurationSection s = section.getConfigurationSection(idText);
            if (s == null) continue;
            try {
                UUID id = UUID.fromString(idText);
                UUID owner = UUID.fromString(Objects.requireNonNull(s.getString("owner")));
                Set<UUID> members = new LinkedHashSet<>();
                for (String member : s.getStringList("members")) members.add(UUID.fromString(member));
                NamedTextColor color = NamedTextColor.NAMES.value(s.getString("color", "white").toLowerCase(Locale.ROOT));
                if (color == null) color = NamedTextColor.WHITE;
                String name = s.getString("name");
                if (name != null && !members.isEmpty()) towns.put(key(name), new Town(id, name, owner, members, color));
            } catch (Exception ex) {
                getLogger().warning("Skipping invalid town entry " + idText + ": " + ex.getMessage());
            }
        }
    }

    private void saveTowns() {
        if (dataFile == null) return;
        YamlConfiguration yaml = new YamlConfiguration();
        for (Town town : towns.values()) {
            String path = "towns." + town.id();
            yaml.set(path + ".name", town.name());
            yaml.set(path + ".owner", town.owner().toString());
            yaml.set(path + ".members", town.members().stream().map(UUID::toString).toList());
            yaml.set(path + ".color", town.color().toString());
        }
        try {
            if (!getDataFolder().exists() && !getDataFolder().mkdirs()) {
                getLogger().severe("Could not create plugin data folder.");
                return;
            }
            yaml.save(dataFile);
        } catch (IOException ex) {
            getLogger().severe("Could not save towns.yml: " + ex.getMessage());
        }
    }

    public static String key(String name) { return name.toLowerCase(Locale.ROOT); }
}
