
public class Main {
  public static void main(String[] args) {
  // Problem 1: Student class
  Student s = new Student("Arif Hossain", 27);
  System.out.println("Student: " + s);

  //  Problem 2: Person & Teacher (inheritance)
  Teacher t = new Teacher("Mrs. Rahman", "Mathematics");
  System.out.println("Teacher: " + t.getName() + ", Subject: " + t.getSubject());

  // Problem 3: Abstract Shape & Circle
  Circle c = new Circle(3.5);
  System.out.printf("Circle radius: %.2f, area: %.4f%n", c.getRadius(), c.area());
  }
}

// Problem 1
class Student {
  private String name;
  private int roll;

  public Student(String name, int roll) {
    this.name = name;
    this.roll = roll;
  }

  public String getName() { return name; }
  public int getRoll() { return roll; }

  @Override
  public String toString() {
    return "Name = " + name + ", Roll = " + roll;
  }
}

//  Problem 2
class Person {
  private String name;

  public Person(String name) { this.name = name; }
  public String getName() { return name; }

  public void setName(String name) { this.name = name; }
}

class Teacher extends Person {
  private String subject;

  public Teacher(String name, String subject) {
    super(name);
    this.subject = subject;
  }

  public String getSubject() { return subject; }
  public void setSubject(String subject) { this.subject = subject; }
}

// Problem 3
abstract class Shape {

  public abstract double area();
}

class Circle extends Shape {
  private double radius;

  public Circle(double radius) {
    if (radius < 0) throw new IllegalArgumentException("radius must be non-negative");
    this.radius = radius;
  }

  public double getRadius() { return radius; }
  public void setRadius(double radius) {
    if (radius < 0) throw new IllegalArgumentException("radius must be non-negative");
    this.radius = radius;
  }

  @Override
  public double area() {
    return Math.PI * radius * radius;
  }
}
