<%@ Page Language="C#" AutoEventWireup="true" CodeFile="LotDetail.aspx.cs" Inherits="AkoufreApp.Pages.LotDetail" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8" />
    <title>Akoufre | Fiche Détaillée</title>
    <style>
        :root {
            --primary: #2e7d32;
            --secondary: #2c3e50;
            --accent: #e67e22;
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

        /* Navigation */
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
        .nav-links a { color: white; text-decoration: none; margin-left: 20px; font-size: 14px; }

        .main-content { width: 90%; max-width: 1100px; margin: 30px auto; }

        /* En-tête de fiche */
        .header-lot {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
        }

        .btn-back {
            text-decoration: none;
            color: var(--secondary);
            font-weight: bold;
            font-size: 14px;
        }

        /* Cartes d'infos rapides */
        .info-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .info-card {
            background: var(--white);
            padding: 15px;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.05);
            text-align: center;
            border-top: 4px solid var(--accent);
        }

        .info-card label { display: block; font-size: 12px; color: #888; text-transform: uppercase; margin-bottom: 5px; }
        .info-card span { font-size: 18px; font-weight: bold; color: var(--secondary); }

        /* Grille de suivi */
        .grid-container {
            background: var(--white);
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
        }

        .grid-style { width: 100%; border-collapse: collapse; margin-top: 15px; }
        .grid-style th { background-color: var(--secondary); color: white; padding: 12px; text-align: left; font-size: 13px; }
        .grid-style td { padding: 12px; border-bottom: 1px solid #eee; font-size: 14px; }
        .grid-style tr:nth-child(even) { background-color: #fafafa; }

        h2 { color: var(--secondary); margin: 0; font-size: 22px; }
        h3 { color: var(--primary); margin-top: 0; font-size: 18px; border-bottom: 2px solid #eee; padding-bottom: 10px; }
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
            <div class="header-lot">
                <h2>Fiche detaillee du Lot</h2>
                <a href="Lot.aspx" class="btn-back"> Retour a la liste</a>
            </div>

            <div class="grid-container">
                <h3>Historique des suivis quotidiens</h3>
                <asp:GridView 
                    ID="GridLotDetail" 
                    runat="server" 
                    AutoGenerateColumns="true" 
                    CssClass="grid-style" 
                    GridLines="None">
                </asp:GridView>
            </div>
        </div>
    </form>
</body>
</html>