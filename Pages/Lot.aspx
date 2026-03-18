<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Lot.aspx.cs" Inherits="AkoufreApp.Pages.Lot" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8" />
    <title>Akoufre | Gestion des Lots</title>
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
        .nav-links a { color: white; text-decoration: none; margin-left: 20px; font-size: 14px; transition: 0.3s; }
        .nav-links a:hover { color: var(--accent); }

        .main-content { width: 90%; max-width: 1100px; margin: 30px auto; }

        /* Formulaire */
        .card-form {
            background: var(--white);
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            margin-bottom: 30px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .form-group { display: flex; flex-direction: column; }
        .form-group label { font-weight: bold; margin-bottom: 8px; font-size: 14px; color: var(--secondary); }
        
        .form-group input, .form-group select {
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
        }

        .btn-save {
            background-color: var(--primary);
            color: white;
            padding: 12px 25px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-weight: bold;
            margin-top: 20px;
            transition: 0.3s;
        }
        .btn-save:hover { background-color: #1b5e20; transform: translateY(-2px); }

        /* Grille */
        .grid-container {
            background: var(--white);
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
        }

        .grid-style { width: 100%; border-collapse: collapse; margin-top: 10px; }
        .grid-style th { background-color: var(--primary); color: white; padding: 12px; text-align: left; font-size: 13px; }
        .grid-style td { padding: 12px; border-bottom: 1px solid #eee; font-size: 14px; }
        .grid-style tr:hover { background-color: #f9f9f9; }

        .link-detail { color: var(--accent); text-decoration: none; font-weight: bold; }
        
        h2 { color: var(--secondary); margin-bottom: 20px; font-weight: 600; font-size: 20px; }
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
                <h2>Ajouter un nouveau lot</h2>
                <div class="form-grid">
                    <div class="form-group">
                        <label>Race concernee</label>
                        <asp:DropDownList ID="ddlRace" runat="server"></asp:DropDownList>
                    </div>
                    <div class="form-group">
                        <label>Effectif initial</label>
                        <asp:TextBox ID="txtNombre" runat="server" TextMode="Number" placeholder="Ex: 100"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label>Date d'entree dans l'elevage</label>
                        <asp:TextBox ID="txtDate" runat="server" TextMode="Date"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label>Prix d'achat global (Ar)</label>
                        <asp:TextBox ID="txtPrix" runat="server" placeholder="Ex: 250000"></asp:TextBox>
                    </div>
                    <div class="form-group" style="flex-direction: row; align-items: center; gap: 10px; padding-top: 15px;">
                        <asp:CheckBox ID="chkInterne" runat="server" />
                        <label style="margin: 0;">Issu d'une eclosion interne ?</label>
                    </div>
                    <div class="form-group">
                        <asp:Label ID="lblErreur" runat="server" ForeColor="Red"></asp:Label>
                    </div>
                </div>
                <asp:Button ID="btnEnregistrer" runat="server" Text="Enregistrer le Lot" CssClass="btn-save" OnClick="btnEnregistrer_Click" />
            </div>

            <div class="grid-container">
                <h2>Historique des lots</h2>
                <asp:GridView ID="GridLot" runat="server" AutoGenerateColumns="false" CssClass="grid-style" GridLines="None">
                    <Columns>
                        <asp:BoundField DataField="ID_Lot" HeaderText="ID" />
                        <asp:BoundField DataField="ID_Race" HeaderText="Race ID" />
                        <asp:BoundField DataField="Nombre_initial" HeaderText="Quantite" />
                        <asp:BoundField DataField="Prix_achat_total" HeaderText="Prix d'achat" DataFormatString="{0:N0} Ar" />
                        <asp:BoundField DataField="Date_entree" HeaderText="Date d'entrer" DataFormatString="{0:dd MMM yyyy}" />
                        <asp:TemplateField HeaderText="Production d'oeufs">
                            <ItemTemplate>
                                <span style='<%# (bool)Eval("EstEpuise") ? "color:red; font-weight:bold;" : "" %>'> <%# Eval("SuiviPonte") %> </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="FemellesEstimees" HeaderText="Femelles estimees" />
                
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:HyperLink ID="lnkView" runat="server" 
                                    NavigateUrl='<%# "LotDetail.aspx?idLot=" + Eval("ID_Lot") %>' 
                                    Text="Voir details" CssClass="link-detail" />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </form>
</body>
</html>