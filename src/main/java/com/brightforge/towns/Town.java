package com.brightforge.towns;

import net.kyori.adventure.text.format.NamedTextColor;

import java.util.LinkedHashSet;
import java.util.Set;
import java.util.UUID;

public final class Town {
    private final UUID id;
    private final String name;
    private UUID owner;
    private final Set<UUID> members;
    private final NamedTextColor color;

    public Town(UUID id, String name, UUID owner, Set<UUID> members, NamedTextColor color) {
        this.id = id;
        this.name = name;
        this.owner = owner;
        this.members = new LinkedHashSet<>(members);
        this.color = color;
    }

    public UUID id() { return id; }
    public String name() { return name; }
    public UUID owner() { return owner; }
    public void setOwner(UUID owner) { this.owner = owner; }
    public Set<UUID> members() { return members; }
    public NamedTextColor color() { return color; }
}
