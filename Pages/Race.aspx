<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Race.aspx.cs" Inherits="AkoufreApp.Pages.Race" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8" />
    <title>Akoufre | Paramétrage des Races</title>
    <style>
        :root {
            --primary: #2e7d32; /* Vert forêt */
            --secondary: #2c3e50; /* Bleu nuit */
            --accent: #e67e22; /* Orange */
            --bg: #f4f7f6;
            --white: #ffffff;
        }

        body {
            font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;
            background-color: var(--bg);
            margin: 0;
            padding: 0;
            color: #444;
        }

        /* Barre de Navigation */
        .navbar {
            background: var(--secondary);
            padding: 15px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            color: white;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .navbar .logo { font-size: 22px; font-weight: bold; color: var(--accent); }
        .nav-links a { color: white; text-decoration: none; margin-left: 20px; font-size: 14px; transition: 0.3s; }
        .nav-links a:hover { color: var(--accent); }

        .main-content {
            width: 90%;
            max-width: 1100px;
            margin: 30px auto;
        }

        /* Carte du Formulaire */
        .card-form {
            background: var(--white);
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            margin-bottom: 30px;
        }

        h2 { color: var(--secondary); margin-bottom: 25px; font-weight: 600; font-size: 22px; }
        h3 { color: var(--primary); font-size: 18px; margin-bottom: 20px; border-bottom: 1px solid #eee; padding-bottom: 10px; }

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .form-group { display: flex; flex-direction: column; }
        .form-group label { font-weight: bold; margin-bottom: 8px; font-size: 13px; color: var(--secondary); }
        
        .form-group input {
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
            transition: border-color 0.3s;
        }

        .form-group input:focus { border-color: var(--primary); outline: none; }

        .btn-add {
            background-color: var(--primary);
            color: white;
            padding: 12px 25px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-weight: bold;
            margin-top: 25px;
            transition: background 0.3s, transform 0.2s;
        }
        .btn-add:hover { background-color: #1b5e20; transform: translateY(-2px); }

        /* Grille des données */
        .grid-container {
            background: var(--white);
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
        }

        .grid-style { width: 100%; border-collapse: collapse; margin-top: 10px; }
        .grid-style th { background-color: var(--secondary); color: white; padding: 12px; text-align: center; font-size: 13px; }
        .grid-style td { padding: 12px; border-bottom: 1px solid #eee; text-align: center; font-size: 14px; }
        .grid-style tr:hover { background-color: #f9f9f9; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <nav class="navbar">
            <div class="logo">AKOUFRE</div>
            <div class="nav-links">
                <a href="/Pages/Dashboard.aspx">Dashboard</a>
                <a href="/Pages/Race.aspx">Races</a>
                <a href="/Pages/Lot.aspx">Lots</a>
                <a href="/Pages/SuiviQuotidien.aspx">Suivi</a>
            </div>
        </nav>

        <div class="main-content">
            <div class="card-form">
                <h2> Parametrage des Races</h2>
                
                <div class="form-grid">
                    <div class="form-group">
                        <label>Nom de la Race :</label>
                        <asp:TextBox ID="txtNom" runat="server" placeholder="ex: Gasy"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label>Poids Initial (g) :</label>
                        <asp:TextBox ID="txtPoidsInit" runat="server" TextMode="Number" placeholder="Poids de depart"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label>Prix Vente / gramme (Ar) :</label>
                        <asp:TextBox ID="txtPrixVente" runat="server" placeholder="ex: 12.5"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label>Prix Nourriture / gramme (Ar) :</label>
                        <asp:TextBox ID="txtPrixNourriture" runat="server" placeholder="ex: 3.2"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label>Duree d'incubation (jours) :</label>
                        <asp:TextBox ID="txtDuree" runat="server" TextMode="Number" placeholder="ex: 21"></asp:TextBox> 
                    </div>
                    <div class="form-group">
                        <label>Taux d'eclosion attendu (%) :</label>
                        <asp:TextBox ID="txtTauxEclosion" runat="server" placeholder="ex: 85"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label>Capacite de pondaison :</label>
                        <asp:TextBox ID="txtTauxCapacitePondaison" runat="server" placeholder="ex: 85"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label>Taux de Femelles :</label>
                        <asp:TextBox ID="txtTauxFemelle" runat="server" placeholder="ex: 85"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label>Prix de vente d'oeufs :</label>
                        <asp:TextBox ID="txtPrixVenteOeufs" runat="server" placeholder="ex: 85"></asp:TextBox>
                    </div>
                </div>

                <asp:Button ID="btnAjouter" runat="server" Text="Enregistrer la Race" CssClass="btn-add" OnClick="btnAjouter_Click" />
            </div>

            <div class="grid-container">
                <h3>Catalogue des Races</h3>
                <asp:GridView ID="GridRace" runat="server" 
                    AutoGenerateColumns="false" 
                    CssClass="grid-style" 
                    GridLines="None"
                    HeaderStyle-HorizontalAlign="Center">
                    <Columns>
                        <asp:BoundField DataField="Nom_Race" HeaderText="Nom" />
                        
                        <asp:BoundField DataField="Poids_initial" HeaderText="Poids Initial (g)" />
                        
                        <asp:BoundField DataField="Prix_Vente_Gramme" HeaderText="Prix Vente/g" 
                            DataFormatString="{0:0.###}" />
                        
                        <asp:BoundField DataField="Prix_Nourriture_Gramme" HeaderText="Prix Alim/g" 
                            DataFormatString="{0:0.###}" />
                        
                        <asp:BoundField DataField="Duree_Incubation" HeaderText="Incubation (j)" />
                        
                        <asp:BoundField DataField="Taux_Eclosion" HeaderText="Eclosion (%)" 
                            DataFormatString="{0:0.##}" />

                        <asp:BoundField DataField="Capacite_Pondaison" HeaderText="Pondaison" 
                            DataFormatString="{0:0.##}" />
            
                        <asp:BoundField DataField="Taux_Femelle" HeaderText="Femelles" 
                            DataFormatString="{0:0.##}" />
            
                        <asp:BoundField DataField="Prix_Vente_Oeuf" HeaderText="Prix Oeuf" 
                            DataFormatString="{0:0.##}" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </form>
</body>
</html>