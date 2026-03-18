<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Dashboard.aspx.cs" Inherits="AkoufreApp.Pages.Dashboard" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8" />
    <title>Akoufre | Dashboard</title>
    <style>
        :root {
            --primary: #2e7d32; 
            --secondary: #2c3e50;
            --accent: #e67e22;
            --bg: #f4f7f6;
            --white: #ffffff;
            --purple: #8e44ad;
            --danger: #e74c3c;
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

        .main-content { width: 95%; max-width: 1400px; margin: 30px auto; }

        /* --- SECTION SIMULATEUR --- */
        .simulator-section {
            background: #fff;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
            margin-bottom: 30px;
            border: 1px solid #ddd;
        }

        .sim-grid-layout {
            display: flex;
            gap: 30px;
            flex-wrap: wrap;
        }

        .sim-inputs { flex: 1; min-width: 300px; }
        .sim-results { flex: 2; min-width: 600px; }

        .form-group { margin-bottom: 15px; display: flex; flex-direction: column; }
        .form-group label { font-weight: bold; margin-bottom: 8px; font-size: 13px; color: var(--secondary); }
        .form-group input, .form-group select { padding: 10px; border: 1px solid #ddd; border-radius: 5px; background: #fafafa; }

        /* Tableau Recap Simulation */
        .recap-table {
            width: 100%;
            border-collapse: collapse;
            background: #fff;
            border-radius: 8px;
            overflow: hidden;
            border: 1px solid #eee;
        }
        .recap-table th { background: #f8f9fa; color: #7f8c8d; font-size: 11px; text-transform: uppercase; padding: 12px; border-bottom: 2px solid #eee; text-align: center; }
        .recap-table td { padding: 15px; text-align: center; border-bottom: 1px solid #eee; font-weight: bold; font-size: 14px; }
        .val-highlight { color: var(--accent); font-size: 16px; }
        .val-benefice { color: var(--primary); }

        /* Grille principale */
        .grid-container {
            background: var(--white);
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
        }
        .btn-simul {
            background-color: var(--primary);
            color: white;
            border: none;
            padding: 12px 20px;
            border-radius: 5px;
            cursor: pointer;
            font-weight: bold;
            width: 100%;
            transition: 0.3s;
        }
        .btn-simul:hover { background-color: #1b5e20; }

        .grid-style { width: 100%; border-collapse: collapse; margin-top: 10px; }
        .grid-style th { background-color: var(--primary); color: white; padding: 15px; text-align: left; font-size: 12px; }
        .grid-style td { padding: 12px 15px; border-bottom: 1px solid #eee; font-size: 13px; }
        
        h2 { color: var(--secondary); margin-top: 0; font-size: 18px; border-left: 4px solid var(--accent); padding-left: 10px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        
        <nav class="navbar">
            <div class="logo">AKOUFRE</div>
            <div class="nav-links">
                <a href="Dashboard.aspx">Dashboard</a>
                <a href="Race.aspx">Races</a>
                <a href="Lot.aspx">Lots</a>
                <a href="SuiviQuotidien.aspx">Suivi</a>
            </div>
        </nav>

        <div class="main-content">

            <div class="simulator-section">
                <h2>Simulateur de projection de revenus</h2>
                <div class="sim-grid-layout">
                    
                    <div class="sim-inputs">
                        <div class="form-group">
                            <label>Lot a nalyser :</label>
                            <asp:DropDownList ID="ddlLotSimul" runat="server" CssClass="select-style"></asp:DropDownList>
                        </div>
                        <div class="form-group">
                            <label>Date de projection :</label>
                            <asp:TextBox ID="txtDateSimul" runat="server" TextMode="Date"></asp:TextBox>
                        </div>
                        <asp:Button ID="btnSimuler" runat="server" Text="Calculer la projection" 
                                    OnClick="SimulerValeur" CssClass="btn-simul" />
                    </div>

                    <div class="sim-results">

                        <div style="margin-bottom: 10px; font-size: 12px; color: #666;">
                            Prix : 
                            <strong>Vavy: </strong><asp:Label ID="lblPrixV" runat="server" Text="-"></asp:Label> | 
                            <strong>Lahy: </strong><asp:Label ID="lblPrixL" runat="server" Text="-"></asp:Label>
                        </div>

                        <table class="recap-table">
                            <thead>
                                <tr>
                                    <th>Age</th>
                                    <th>Poids (g)</th>
                                    <th>Consommation (g)</th>
                                    <th>Cout Aliment</th>
                                    <th>Valeur poulet</th>
                                    <th>Valeur oeufs</th>
                                    <th>Total Mivoaka</th>
                                    <th>Total Miditra</th>
                                    <th>Benefice</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td><asp:Label ID="lblAgeSimul" runat="server" Text="-"></asp:Label></td>
                                    <td><asp:Label ID="lblPoidsSimul" runat="server" Text="-"></asp:Label></td>
                                    <td><asp:Label ID="lblConsoSimul" runat="server" Text="-"></asp:Label></td>
                                    <td style="color: #e74c3c;">
                                        <asp:Label ID="lblCoutAlimentSimul" runat="server" Text="-"></asp:Label>
                                    </td>
                                    <td><asp:Label ID="lblValeurPouletSimul" runat="server" Text="-"></asp:Label></td>
                                    <td><asp:Label ID="lblValeurOeufsSimul" runat="server" Text="-"></asp:Label></td>
                                    <td><asp:Label ID="lblValeurMivoakaSimul" runat="server" Text="-"></asp:Label></td>
                                    <td><asp:Label ID="lblValeurMiditraSimul" runat="server" Text="-"></asp:Label></td>
                                    <td class="val-benefice">
                                        <asp:Label ID="lblBeneficeSimul" runat="server" Text="-"></asp:Label>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>

                </div>
            </div>

            <div class="grid-container">
                <h2>Situation des lots</h2>
                <asp:GridView 
                    ID="GridDashboard" 
                    runat="server" 
                    AutoGenerateColumns="false"
                    CssClass="grid-style"
                    GridLines="None"
                    ShowFooter="true"> 
                    <Columns>
                        <asp:BoundField DataField="ID_Lot" HeaderText="Lot" />
                        <asp:BoundField DataField="Nom_Race" HeaderText="Race" FooterText="TOTAL GENERAL :" FooterStyle-Font-Bold="true" />
                        <asp:BoundField DataField="AgeSemaine" HeaderText="Age" />
                        <asp:BoundField DataField="Morts" HeaderText="Morts" ItemStyle-ForeColor="#e74c3c" />
                        <asp:BoundField DataField="EffectifRestant" HeaderText="Restants" />
                        <asp:BoundField DataField="PoidsMoyen" HeaderText="Poids moyen" />
                        
                        <asp:TemplateField HeaderText="Cout aliment">
                            <ItemTemplate><%# Eval("CoutNourriture") %></ItemTemplate>
                            <FooterTemplate><asp:Label ID="lblTotalCoutAliment" runat="server" Font-Bold="true" /></FooterTemplate>
                        </asp:TemplateField>
                
                        <asp:TemplateField HeaderText="Valeur poulet">
                            <ItemTemplate><%# Eval("ValeurPoulet") %></ItemTemplate>
                            <FooterTemplate><asp:Label ID="lblTotalViande" runat="server" Font-Bold="true" /></FooterTemplate>
                        </asp:TemplateField>
                
                        <asp:TemplateField HeaderText="Valeur oeufs">
                            <ItemTemplate><%# Eval("ValeurOeufs") %></ItemTemplate>
                            <FooterTemplate><asp:Label ID="lblTotalOeufs" runat="server" Font-Bold="true" /></FooterTemplate>
                        </asp:TemplateField>
                
                        <asp:TemplateField HeaderText="Total Mivoaka">
                            <ItemTemplate><%# Eval("TotalMivoaka") %></ItemTemplate>
                            <FooterTemplate><asp:Label ID="lblTotalMivoaka" runat="server" Font-Bold="true" ForeColor="#e74c3c" /></FooterTemplate>
                        </asp:TemplateField>
                
                        <asp:TemplateField HeaderText="Total Miditra">
                            <ItemTemplate><%# Eval("TotalMiditra") %></ItemTemplate>
                            <FooterTemplate><asp:Label ID="lblTotalMiditra" runat="server" Font-Bold="true" ForeColor="#2e7d32" /></FooterTemplate>
                        </asp:TemplateField>
                
                        <asp:TemplateField HeaderText="Benefice">
                            <ItemTemplate><%# Eval("Benefice") %></ItemTemplate>
                            <FooterTemplate><asp:Label ID="lblTotalBenefice" runat="server" Font-Bold="true" /></FooterTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>

        </div>
    </form>
</body>
</html>