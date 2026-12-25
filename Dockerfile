#Pull a base image which gives all required tools and libraries
FROM eclipse-temurin:17-jdk

#Create a folder where the app code will be stored
WORKDIR /app

#Copy the source code from your HOST machine to your container
COPY Main.java .

#Compile the application code
RUN javac Main.java

#Run the application
CMD ["java", "Main"]
