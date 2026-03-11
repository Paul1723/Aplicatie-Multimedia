<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="videouri.aspx.cs" Inherits="WebApplication1.videouri" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<title>Magazin Jucarii</title>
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
max-width: 900px;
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
transition: all 0.3s ease;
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

.form-group {
margin-bottom: 20px;
}

.form-group label {
display: block;
margin-bottom: 8px;
color: #333;
font-weight: 600;
font-size: 0.95em;
}

.form-group input[type="text"],
.form-group input[type="file"] {
width: 100%;
padding: 12px;
border: 2px solid #e0e0e0;
border-radius: 8px;
font-size: 1em;
transition: border-color 0.3s ease-in-out;
}

.form-group input[type="text"]:focus,
.form-group input[type="file"]:focus {
outline: none;
border-color: #667eea;
}

.button-group {
display: flex;
gap: 10px;
margin-bottom: 20px;
flex-wrap: wrap;
}

button, .btn {
padding: 12px 30px;
background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
color: white;
border: none;
border-radius: 8px;
cursor: pointer;
font-weight: 600;
transition: all 0.3s ease-in-out;
font-size: 0.95em;
}

button:hover, .btn:hover {
transform: translateY(-2px);
box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
background-color:midnightblue;
}

.video-display {
text-align: center;
margin: 30px 0;
padding: 20px;
background: #f5f5f5;
border-radius: 8px;
min-height: 300px;
}

.video-display video {
max-width: 100%;
max-height: 500px;
border-radius: 8px;
box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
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

.section {
margin-bottom: 40px;
padding-bottom: 20px;
border-bottom: 2px solid #e0e0e0;
}

.section:last-child {
border-bottom: none;
}

.section h2 {
color: #667eea;
margin-bottom: 20px;
font-size: 1.5em;
}

.info-box {
background: #f0f4ff;
border-left: 4px solid #667eea;
padding: 15px;
border-radius: 8px;
margin-bottom: 20px;
}

.info-box p {
color: #555;
line-height: 1.6;
}

</style>
</head>

<body>
 <form id="form1" runat="server">
   <div class="container">
  <header>
<h1>Recomandări Jucării</h1>
        <p>Trimite clipuri video cu jucării pe care vrei să le vezi la noi pe platforma</p>
            </header>

      <nav>
  <a href="galerie.aspx">Galerie</a>
    <a href="imagini.aspx">Căutare Rapidă</a>
     <a href="videouri.aspx">Recomandări Jucării</a>
 </nav>

  <div class="content">
     <div class="info-box">
       <p>Trimite-ne videoclipuri cu jucarii pe care le recomanzi. </p>
         </div>

        <div class="section">
  <h2>Încarca videoclipul</h2>
   
<div class="form-group">
<label>ID Video:</label>
     <asp:TextBox ID="tb_id" runat="server" placeholder="Introduceți ID-ul videoclipului"></asp:TextBox>
      </div>

      <div class="form-group">
        <label>Descriere:</label>
   <asp:TextBox ID="tb_desc" runat="server" placeholder="Descrierea jucăriei recomandate"></asp:TextBox>
    </div>

   <div class="form-group">
 <label>Selectari videoclipul:</label>
        <asp:FileUpload ID="FileUpload1" runat="server" accept="video/*" />
     </div>

    <div class="button-group">
 <asp:Button ID="IncarcaVideo" runat="server" OnClick="IncarcaVideo_Click" Text="Încarca video" CssClass="btn" />
      </div>
        </div>

         <div class="section">
             <h2>Vizualizare Videoclip</h2>
  
 <div class="form-group">
    <label>ID video afisat:</label>
   <asp:TextBox ID="tb_idafis" runat="server" placeholder="Introduceți ID-ul"></asp:TextBox>
         </div>

        <div class="button-group">
   <asp:Button ID="AfiseazaVideo" runat="server" OnClick="AfiseazaVideo_Click" Text="Afiseaza Video" CssClass="btn" />
 </div>

  <div class="video-display">
    <asp:Literal ID="myvideo_embed" runat="server"></asp:Literal>
   </div>
       </div>

<asp:Label ID="Ecou" runat="server" CssClass="message error-message" Visible="false"></asp:Label>
    </div>
    </div>
   </form>
</body>
</html>
