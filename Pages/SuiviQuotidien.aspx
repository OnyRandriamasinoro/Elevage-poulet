<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SuiviQuotidien.aspx.cs" Inherits="AkoufreApp.Pages.SuiviQuotidien" %>

<!DOCTYPE html>
<html>
<head>
    <title>Akoufre | Suivi Quotidien</title>
    <style>
        :root {
            --primary: #2e7d32;
            --secondary: #2c3e50;
            --accent: #e67e22;
            --bg: #f4f7f6;
            --white: #ffffff;
            --danger: #c0392b;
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
        .nav-links a { color: white; text-decoration: none; margin-left: 20px; font-size: 14px; transition: 0.3s; }
        .nav-links a:hover { color: var(--accent); }

        .main-content { width: 90%; max-width: 900px; margin: 30px auto; }

        /* Carte de Saisie */
        .card-entry {
            background: var(--white);
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            margin-bottom: 30px;
            border-top: 5px solid var(--primary);
        }

        h2 { color: var(--secondary); margin-bottom: 25px; font-weight: 600; text-align: center; }

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .form-group { display: flex; flex-direction: column; }
        .form-group label { font-weight: bold; margin-bottom: 8px; font-size: 14px; color: var(--secondary); }
        
        .form-group input, .form-group select {
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 15px;
        }

        .btn-submit {
            background-color: var(--primary);
            color: white;
            padding: 15px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
            width: 100%;
            margin-top: 25px;
            font-size: 16px;
            transition: 0.3s;
        }
        .btn-submit:hover { background-color: #1b5e20; box-shadow: 0 4px 8px rgba(0,0,0,0.2); }

        /* Liste des derniers relevés */
        .grid-container {
            background: var(--white);
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
        }

        .grid-style { width: 100%; border-collapse: collapse; margin-top: 10px; }
        .grid-style th { background-color: #f8f9fa; color: var(--secondary); padding: 12px; text-align: center; border-bottom: 2px solid #eee; font-size: 13px; }
        .grid-style td { padding: 12px; border-bottom: 1px solid #eee; text-align: center; font-size: 14px; }
        
        .badge-morts { color: var(--danger); font-weight: bold; }

        h3 { color: var(--secondary); font-size: 18px; margin-bottom: 15px; }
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
            <div class="card-entry">
                <h2>Inventaire journalier</h2>
                
                <div class="form-grid">
                    <div class="form-group">
                        <label>Selectionner le Lot</label>
                        <asp:DropDownList ID="ddlLot" runat="server"></asp:DropDownList>
                    </div>
                    <div class="form-group">
                        <label>Date du jour</label>
                        <asp:TextBox ID="txtDate" runat="server" TextMode="Date"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label>Nombre de morts</label>
                        <asp:TextBox ID="txtMorts" runat="server" TextMode="Number" Text="0" min="0"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label>Nombre d'oeufs recoltes</label>
                        <asp:TextBox ID="txtOeufs" runat="server" TextMode="Number" Text="0" min="0"></asp:TextBox>
                    </div>
                </div>

                <asp:Button ID="btnEnregistrer" runat="server" Text="Valider" CssClass="btn-submit" OnClick="btnEnregistrer_Click" />
            </div>

            <div class="grid-container">
                <h3>Historique recent</h3>
                <asp:GridView ID="GridSuivi" runat="server" AutoGenerateColumns="true" CssClass="grid-style" GridLines="None">
                    <%-- Note: On peut aussi utiliser des BoundFields ici pour plus de contrôle --%>
                </asp:GridView>
            </div>
        </div>
    </form>
</body>
</html>