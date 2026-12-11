package com.quizapp.model;

public class Badge {

    private int id;
    private String name;
    private String description;
    private String icon;
    private int minPercentage;

    public Badge() {
    }

    public Badge(String name, String description, String icon, int minPercentage) {
        this.name = name;
        this.description = description;
        this.icon = icon;
        this.minPercentage = minPercentage;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getIcon() {
        return icon;
    }

    public void setIcon(String icon) {
        this.icon = icon;
    }

    public int getMinPercentage() {
        return minPercentage;
    }

    public void setMinPercentage(int minPercentage) {
        this.minPercentage = minPercentage;
    }
}
