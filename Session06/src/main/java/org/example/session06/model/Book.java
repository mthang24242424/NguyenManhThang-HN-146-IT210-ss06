package org.example.session06.model;

public class Book {
    protected int Id;
    protected String name;
    protected String author;
    protected double price;

    public Book(int Id, String name, String author, double price){
        this.Id = Id;
        this.name = name;
        this.author = author;
        this.price = price;
    }

    public int getId() {
        return Id;
    }

    public void setId(int id) {
        Id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getAuthor() {
        return author;
    }

    public void setAuthor(String author) {
        this.author = author;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }
}
