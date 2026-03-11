<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="imagini.aspx.cs" Inherits="WebApplication1.imagini" %>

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
}

.image-display {
text-align: center;
margin: 30px 0;
padding: 20px;
background: #f5f5f5;
border-radius: 8px;
min-height: 200px;
}

.image-display img {
max-width: 100%;
max-height: 400px;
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
</style>
</head>

<body>
    <form id="form1" runat="server">
        <div class="container">
         <header>
         <h1>Căutare Rapidă</h1>
       <p>Găsește jucăria pe care o cauți</p>
            </header>

         <nav>
        <a href="galerie.aspx">Galerie</a>
       <a href="imagini.aspx">Căutare Rapidă</a>
                <a href="videouri.aspx">Recomandări Jucării</a>
 </nav>

       <div class="content">
           <div class="section">
               <h2>Adaugă Imagine</h2>
       
   <div class="form-group">
           <label>ID Imagine:</label>
       <asp:TextBox ID="tb_id" runat="server" placeholder="Introduceți ID-ul imaginii"></asp:TextBox>
  </div>

                <div class="form-group">
   <label>Descriere:</label>
       <asp:TextBox ID="tb_desc" runat="server" placeholder="Descrierea imaginii"></asp:TextBox>
        </div>

             <div class="form-group">
     <label>Selectați Fișierul:</label>
              <asp:FileUpload ID="FileUpload1" runat="server" />
    </div>

         <div class="button-group">
   <asp:Button ID="IncarcaImaginea" runat="server" OnClick="IncarcaImaginea_Click" Text="Încarcă Imaginea" CssClass="btn" />
      </div>
                </div>

<div class="section">
   <h2>Vizualizare Imagine</h2>
     
   <div class="form-group">
   <label>ID Imagine de Afișat:</label>
    <asp:TextBox ID="tb_idafis" runat="server" placeholder="Introduceți ID-ul"></asp:TextBox>
    </div>

        <div class="button-group">
      <asp:Button ID="AfiseazaImaginea" runat="server" OnClick="AfiseazaImaginea_Click" Text="Afișează imaginea" CssClass="btn" />
         </div>

      <div class="image-display">
     <asp:Image ID="myimg" runat="server" />
 </div>
     </div>

<div class="section">
   <h2>Generare Semnături Imagini</h2>
   <p style="color: #666; margin-bottom: 15px; font-size: 0.95em;">Generați semnăturile pentru toate imaginile înainte de a efectua o căutare.</p>
   
   <div class="button-group">
  <asp:Button ID="GenerareSemnaturi" runat="server" OnClick="GenerareSemnaturi_Click" Text="Generează Semnături" CssClass="btn" />
         </div>
    </div>

<div class="section">
   <h2>Cauta Imagine Similara</h2>
   
   <div class="form-group">
     <label>Selectați Fișierul pentru Căutare:</label>
   <asp:FileUpload ID="FileUpload2" runat="server" />
    </div>

   <div class="form-group">
           <label>Coeficient Culoare (0-1):</label>
<asp:TextBox ID="tb_culoare" runat="server" placeholder="0.5" Text="0.5"></asp:TextBox>
  </div>

  <div class="form-group">
   <label>Coeficient Textura (0-1):</label>
       <asp:TextBox ID="tb_textura" runat="server" placeholder="0.5" Text="0.5"></asp:TextBox>
        </div>

        <div class="form-group">
     <label>Coeficient Forma (0-1):</label>
              <asp:TextBox ID="tb_forma" runat="server" placeholder="0.5" Text="0.5"></asp:TextBox>
    </div>

   <div class="form-group">
   <label>Coeficient Locatie (0-1):</label>
       <asp:TextBox ID="tb_locatie" runat="server" placeholder="0.5" Text="0.5"></asp:TextBox>
  </div>

         <div class="button-group">
   <asp:Button ID="CautareImagine" runat="server" OnClick="CautareImagine_Click" Text="Caută imaginea" CssClass="btn" />
      </div>

   <div class="form-group">
   <label>Rezultat Cautare:</label>
        <asp:TextBox ID="tb_rezultat" runat="server" placeholder="ID-ul imaginii gasit" ReadOnly="true"></asp:TextBox>
          </div>
   </div>

  <asp:Label ID="Ecou" runat="server" CssClass="message error-message" Visible="false"></asp:Label>
            </div>
   </div>
    </form>
</body>
</html>
