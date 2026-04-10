package org.example.session06.controller;

import org.example.session06.model.Book;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.ArrayList;
import java.util.List;

@Controller
@RequestMapping("/books")
public class BookController {

    private List<Book> books = new ArrayList<>();

    public BookController() {
        books.add(new Book(1, "JavaWeb", "Nguyễn Văn A", 250000));
        books.add(new Book(2, "Spring MVC", "Trần Thị B", 320000));
        books.add(new Book(3, "CTDL-GT", "Phạm Văn C", 450000));
        books.add(new Book(4, "CSDL", "Lê Thị D", 280000));
    }

    @GetMapping
    public String listBooks(Model model) {
        model.addAttribute("books", books);
        return "book-list";
    }

    @GetMapping("/{id}")
    public String bookDetail(@PathVariable("id") int id, Model model) {
        Book found = null;
        for (Book b : books) {
            if (b.getId() == id) {
                found = b;
                break;
            }
        }
        model.addAttribute("book", found);
        return "book-detail";
    }
}