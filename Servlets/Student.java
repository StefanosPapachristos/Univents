package Servlets;

public class Student {
    
    private String id;
    private String name;
    private String surname;
    private String email;
    private String username;
    private String password;

    /**
     * Constructor
     * 
     * @param am
     * @param firstName
     * @param lastName
     */
    public Student(String name, String surname, String email, String username, String password) {
        this.name = name;
        this.surname = surname;
        this.email = email;
        this.username = username;
        this.password = password;
    }

    

    /* Setterd & Getters */
 
    public void setName(String name) {
        this.name = name;
    }

    public void setSurnamae(String surname) {
        this.surname = surname;
    }

    public void setLastName(String email) {
        this.email = email;
    }

    public void setUsername(String username) {
        this.username = username;
    }
    public void setPassword(String password) {
        this.password = password ;
    }

    public String getName() {
        return name;
    }

    public String getSurname() {
        return surname;
    }

    public String getEmail() {
        return email;
    }
    public String getUsername() {
        return username;
    }
    public String getPassword() {
        return password;
    }
    
}
