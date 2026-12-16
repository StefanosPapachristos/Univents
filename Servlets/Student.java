package Servlets;

public class Student {

    private int id;
    private String name;
    private String surname;
    private String email;
    private String username;
    private String password;

    // 1. Constructor ΧΩΡΙΣ id (για το Register, πριν μπει στη βάση)
    public Student(String name, String surname, String email, String username, String password) {
        this.id = 0;
        this.name = name;
        this.surname = surname;
        this.email = email;
        this.username = username;
        this.password = password;
    }

    // 2. Constructor ΜΕ id (όταν τον διαβάζεις από τη βάση με SELECT)
    public Student(int id, String name, String surname, String email, String username, String password) {
        this.id = id;
        this.name = name;
        this.surname = surname;
        this.email = email;
        this.username = username;
        this.password = password;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getSurname() { return surname; }
    public void setSurname(String surname) { this.surname = surname; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
}