<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="galerie.aspx.cs" Inherits="WebApplication1.galerie" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<title>Magazin Jucarii</title>  
<meta charset="utf-8" />
<style>
* {
margin: 0;
padding: 0;
box-sizing: border-box;
}

body {
font-family: 'Segoe UI';
background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
min-height: 100vh;
padding: 20px;
}

.container {
max-width: 1200px;
margin: 0 auto;
}

header {
text-align: center;
color: white;
margin-bottom: 40px;
padding: 20px;
}

header h1 {
font-size: 2.5em;
margin-bottom: 10px;
text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
}

header p {
font-size: 1.1em;
opacity: 0.9;
}

nav {
display: flex;
gap: 15px;
justify-content: center;
margin-bottom: 40px;
flex-wrap: wrap;
}

nav a {
display: inline-block;
padding: 12px 30px;
background-color: rgba(255, 255, 255, 0.2);
color: white;
text-decoration: none;
border-radius: 25px;
border: 2px solid white;
transition: all 0.3s ease-in-out;
font-weight: 600;
font-size: 0.95em;
}

nav a:hover {
background-color: white;
color: #667eea;
transform: translateY(-2px);
box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
}

.content {
background: white;
border-radius: 15px;
padding: 30px;
box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
}

#galleryContainer {
display: grid;
grid-template-columns: repeat(3, 1fr);
gap: 25px;
margin-bottom: 40px;
}

.gallery-item {
background: white;
border-radius: 15px;
overflow: hidden;
box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
transition: all 0.3s ease-in-out;
cursor: pointer;
}

.gallery-item:hover {
transform: translateY(-10px);
box-shadow: 0 15px 40px rgba(0, 0, 0, 0.25);
}

.gallery-item img {
width: 100%;
height: 250px;
object-fit: cover;
display: block;
}

.gallery-item-info {
padding: 20px;
background: white;
}

.gallery-item-info h3 {
 color: #333;
 margin-bottom: 8px;
font-size: 1.1em;
}

.gallery-item-id {
display: inline-block;
margin-top: 10px;
padding: 5px 12px;
background: #667eea;
color: white;
border-radius: 20px;
font-size: 0.85em;
font-weight: 600;
}

.gallery-type {
display: inline-block;
margin-left: 10px;
padding: 5px 12px;
background: #51cf66;
color: white;
border-radius: 20px;
font-size: 0.85em;
font-weight: 600;
}

.message {
padding: 15px;
border-radius: 8px;
margin-bottom: 20px;
font-weight: 600;
}

.error-message {
background-color: #ff6b6b;
color: white;
}

 .success-message {
background-color: #51cf66;
color: white;
}
</style>
</head>

<body>
    <form id="form1" runat="server">
  <div class="container">
       <header>
 <h1>Galerie Jucarii</h1>   
    <p>Exploreaza colectia noastra minunata de jucarii</p>
     </header>

            <nav>
            <a href="galerie.aspx">Galerie</a>
            <a href="imagini.aspx">Cautare Rapida</a>
            <a href="videouri.aspx">Recomandari Jucarii</a>
            </nav>

            <div class="content">
             <asp:Label ID="Ecou" runat="server" CssClass="message error-message" Visible="false"></asp:Label>

      <div id="galleryContainer">
         <asp:Literal ID="ltGallery" runat="server"></asp:Literal>
      </div>
      </div>
      </div>
   </form>
</body>
</html>
