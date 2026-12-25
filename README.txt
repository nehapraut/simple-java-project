Let's create a very simple Java + Docker project. We'll build a Java application, create a Docker image, and run it inside a Docker container.

1. Project structure
Create a folder named java-docker-demo.

text
java-docker-demo/
│
├── Main.java
└── Dockerfile

2. Create Main.java
This Java program prints a welcome message.

public class Main {
    public static void main(String[] args) {
        System.out.println("Hello from Java Docker Container!");
        System.out.println("Docker is running successfully!");
    }
}


3. Create Dockerfile
Create a file named exactly Dockerfile (without an extension).
dockerfile

FROM eclipse-temurin:17-jdk

WORKDIR /app

COPY Main.java .

RUN javac Main.java

CMD ["java", "Main"]



What each command does:

FROM – Downloads a Java 17 base image.
WORKDIR – Creates and selects the working directory.
COPY – Copies your Java file into the container.
RUN – Compiles the Java program.
CMD – Runs your Java application when the container starts.

4. Build Docker image
Open the terminal inside your project folder and execute:
bash
docker build -t java-demo .
This creates a Docker image named java-demo.

5. Run Docker container
Execute:
bash
docker run java-demo

Expected output
text
Hello from Java Docker Container!
Docker is running successfully!

6. Check running containers
bash
docker ps -a
You should see your java-demo container listed. It will show as exited because this example prints a message and finishes.

7. Useful Docker commands
Command  --------------  Purpose
docker images  --------------  Show Docker images
docker ps  --------------  Show running containers
docker ps -a  --------------  Show all containers
docker run java-demo  --------------  Run Java container
docker rmi java-demo  --------------  Delete image
docker rm CONTAINER_ID  --------------  Delete container

How the project works
Main.java
Java source code
|
Dockerfile
Instructions to build the image
|
Docker Image
java-demo
|
Docker Container
Running Java application


8. If you are using AWS EC2
Once Docker is installed on your Ubuntu EC2 instance, you can run the same project there.

First check Docker:
bash
docker --version

If Docker is installed, build and run your project using the commands above.
My suggestion: First run this project on your local Ubuntu/WSL terminal. Once it works, we can deploy the same Java Docker project on your AWS EC2 instance.


