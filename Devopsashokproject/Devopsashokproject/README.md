# Devopsashokproject

A simple Java JSP web application packaged as a WAR with Maven. It is intended for Git, Jenkins, Maven and Apache Tomcat DevOps practice.

## Project structure

```text
Devopsashokproject/
├── Jenkinsfile
├── pom.xml
├── README.md
└── src/
    └── main/
        └── webapp/
            ├── index.jsp
            └── WEB-INF/
                └── web.xml
```

> The standard Maven location is `src/main/webapp/WEB-INF/web.xml` (`src`, not `scr`). The `index.jsp` file is in `src/main/webapp/`.

## Requirements

- JDK 8 or later
- Apache Maven 3.6 or later
- Apache Tomcat 9.x (this project uses the `javax.servlet` API)

## Build

Run these commands from the project root:

```bash
mvn clean package
```

The deployable WAR will be created at:

```text
target/Devopsashokproject.war
```

## Deploy to Tomcat 9

Copy the WAR into Tomcat's `webapps` directory and start/restart Tomcat:

```bash
cp target/Devopsashokproject.war "$CATALINA_HOME/webapps/"
"$CATALINA_HOME/bin/catalina.sh" start
```

Open:

```text
http://localhost:8080/Devopsashokproject/
```

## Jenkins practice

1. Install/configure JDK and Maven in Jenkins.
2. Add a Maven installation named `Maven3` under **Manage Jenkins → Tools** (or change the name in the `Jenkinsfile` to match your installation).
3. Push this project to a Git repository and create a Pipeline job using **Pipeline script from SCM**.
4. Run the job. Jenkins checks out the repository, builds the WAR with Maven and archives the artifact.

The included pipeline builds and archives the WAR; it does not automatically deploy to Tomcat.
