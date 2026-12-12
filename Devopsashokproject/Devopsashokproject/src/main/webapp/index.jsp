<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String projectName = "Devopsashokproject";
    String currentYear = String.valueOf(java.time.Year.now().getValue());
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= projectName %> | DevOps Practice</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: Arial, Helvetica, sans-serif;
            background: #f3f6fb;
            color: #172033;
            line-height: 1.6;
        }
        header {
            background: #101b35;
            color: #fff;
            padding: 20px 7%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 16px;
            flex-wrap: wrap;
        }
        .brand { font-size: 1.25rem; font-weight: 700; letter-spacing: .3px; }
        .brand span { color: #55d6be; }
        nav a {
            color: #e7edf8;
            text-decoration: none;
            margin-left: 18px;
            font-size: .95rem;
        }
        nav a:hover { color: #55d6be; }
        .hero {
            padding: 76px 7% 68px;
            color: #fff;
            background: linear-gradient(120deg, #142449, #245c82);
        }
        .hero-content { max-width: 850px; }
        .tag {
            display: inline-block;
            padding: 6px 12px;
            margin-bottom: 18px;
            border: 1px solid rgba(255,255,255,.35);
            border-radius: 20px;
            color: #baf8e9;
            font-size: .85rem;
        }
        h1 { font-size: clamp(2.1rem, 5vw, 3.7rem); line-height: 1.12; margin-bottom: 18px; }
        .hero p { max-width: 680px; color: #e3ebf7; font-size: 1.08rem; }
        .button {
            display: inline-block;
            margin-top: 26px;
            padding: 12px 20px;
            background: #55d6be;
            color: #102039;
            border-radius: 7px;
            text-decoration: none;
            font-weight: 700;
        }
        .button:hover { background: #8cebd9; }
        main { width: min(1100px, 86%); margin: 48px auto; }
        .section-title { margin-bottom: 22px; font-size: 1.7rem; }
        .cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(210px, 1fr));
            gap: 18px;
        }
        .card {
            background: #fff;
            padding: 23px;
            border: 1px solid #e4eaf3;
            border-radius: 12px;
            box-shadow: 0 8px 22px rgba(20, 36, 73, .06);
        }
        .card h3 { color: #1d5078; margin-bottom: 8px; }
        .card p { color: #5b6679; font-size: .95rem; }
        .workflow {
            margin-top: 42px;
            padding: 26px;
            background: #e8f4f4;
            border-radius: 12px;
        }
        .workflow p { margin-top: 8px; color: #3d5664; }
        footer {
            margin-top: 55px;
            padding: 22px 7%;
            text-align: center;
            background: #101b35;
            color: #d9e2f0;
            font-size: .9rem;
        }
        @media (max-width: 600px) {
            header { justify-content: center; text-align: center; }
            nav a { margin: 0 8px; }
            .hero { padding-top: 55px; }
            main { width: 90%; }
        }
    </style>
</head>
<body>
    <header>
        <div class="brand">DevOps<span>Ashok</span></div>
        <nav aria-label="Main navigation">
            <a href="#home">Home</a>
            <a href="#tools">Tools</a>
            <a href="#workflow">Workflow</a>
        </nav>
    </header>

    <section class="hero" id="home">
        <div class="hero-content">
            <span class="tag">Java · JSP · Maven · Tomcat</span>
            <h1>Welcome to <%= projectName %></h1>
            <p>A starter Java web application built to practise the DevOps delivery process—from source control and Maven builds to Jenkins automation and deployment on Apache Tomcat.</p>
            <a class="button" href="#tools">Explore the DevOps tools</a>
        </div>
    </section>

    <main>
        <section id="tools">
            <h2 class="section-title">DevOps toolchain</h2>
            <div class="cards">
                <article class="card">
                    <h3>Git &amp; GitHub</h3>
                    <p>Track source-code changes and collaborate through a shared repository.</p>
                </article>
                <article class="card">
                    <h3>Maven</h3>
                    <p>Manage dependencies and package this JSP application as a WAR file.</p>
                </article>
                <article class="card">
                    <h3>Jenkins</h3>
                    <p>Automate checkout, build, test and artifact archiving in a pipeline.</p>
                </article>
                <article class="card">
                    <h3>Apache Tomcat</h3>
                    <p>Run the generated WAR file as a Java web application.</p>
                </article>
            </div>
        </section>

        <section class="workflow" id="workflow">
            <h2>Sample CI/CD workflow</h2>
            <p>Developer → GitHub → Jenkins → Maven build → WAR artifact → Tomcat deployment</p>
        </section>
    </main>

    <footer>
        &copy; <%= currentYear %> <%= projectName %> | Created for DevOps learning and practice.
    </footer>
</body>
</html>
