<%@ Page Title="Movie Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MovieDetails.aspx.cs" Inherits="CinemaBookingSystem.MovieDetails" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server"></asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="page-header">
        <div>
            <h1>Movie Details</h1>
            <div class="breadcrumb">Management &rsaquo; Movies</div>
        </div>
        <asp:Button ID="btnShowForm" runat="server" Text="&#43; Add New Movie"
            CssClass="btn btn-primary" OnClick="btnShowForm_Click" />
    </div>

    <asp:Panel ID="pnlMessage" runat="server" Visible="false">
        <asp:Label ID="lblMessage" runat="server" CssClass="alert" />
    </asp:Panel>

    <!-- ======= FORM ======= -->
    <asp:Panel ID="pnlForm" runat="server" Visible="false" CssClass="form-section">
        <div class="form-section-title">
            <asp:Label ID="lblFormTitle" runat="server" Text="Add New Movie" />
        </div>
        <asp:HiddenField ID="hfMovieID" runat="server" Value="0" />

        <div class="form-row">
            <div class="form-group">
                <label>Movie Title *</label>
                <asp:TextBox ID="txtMovieTitle" runat="server" CssClass="form-control" MaxLength="200" placeholder="e.g. Galactic Odyssey" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="txtMovieTitle"
                    ErrorMessage="Title is required." CssClass="field-validator" ValidationGroup="MovieForm" Display="Dynamic" />
            </div>
            <div class="form-group">
                <label>Genre</label>
                <asp:DropDownList ID="ddlGenre" runat="server" CssClass="form-control">
                    <asp:ListItem Value="">-- Select Genre --</asp:ListItem>
                    <asp:ListItem>Action</asp:ListItem>
                    <asp:ListItem>Comedy</asp:ListItem>
                    <asp:ListItem>Drama</asp:ListItem>
                    <asp:ListItem>Horror</asp:ListItem>
                    <asp:ListItem>Romance</asp:ListItem>
                    <asp:ListItem>Sci-Fi</asp:ListItem>
                    <asp:ListItem>Thriller</asp:ListItem>
                    <asp:ListItem>Animation</asp:ListItem>
                    <asp:ListItem>Documentary</asp:ListItem>
                    <asp:ListItem>Other</asp:ListItem>
                </asp:DropDownList>
            </div>
            <div class="form-group">
                <label>Rating</label>
                <asp:DropDownList ID="ddlRating" runat="server" CssClass="form-control">
                    <asp:ListItem Value="">-- Select Rating --</asp:ListItem>
                    <asp:ListItem>G</asp:ListItem>
                    <asp:ListItem>PG</asp:ListItem>
                    <asp:ListItem>PG-13</asp:ListItem>
                    <asp:ListItem>R</asp:ListItem>
                    <asp:ListItem>NC-17</asp:ListItem>
                </asp:DropDownList>
            </div>
        </div>
        <div class="form-row-2">
            <div class="form-group">
                <label>Release Date</label>
                <asp:TextBox ID="txtReleaseDate" runat="server" CssClass="form-control" TextMode="Date" />
            </div>
        </div>

        <div class="form-actions">
            <asp:Button ID="btnSave" runat="server" Text="Save Movie" CssClass="btn btn-primary"
                OnClick="btnSave_Click" ValidationGroup="MovieForm" />
            <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-secondary"
                OnClick="btnCancel_Click" CausesValidation="false" />
        </div>
    </asp:Panel>

    <!-- ======= GRID ======= -->
    <div class="card">
        <div class="card-title">
            All Movies
            <span style="font-size:12px;font-weight:500;color:#6c757d;">
                Total: <asp:Label ID="lblCount" runat="server" Text="0" />
            </span>
        </div>
        <div class="grid-wrapper">
            <asp:GridView ID="gvMovies" runat="server"
                AutoGenerateColumns="False"
                DataKeyNames="MOVIEID"
                CssClass="grid-table"
                GridLines="None"
                ShowHeaderWhenEmpty="True"
                EmptyDataText="No movies found."
                OnRowEditing="gvMovies_RowEditing"
                OnRowDeleting="gvMovies_RowDeleting"
                OnRowCancelingEdit="gvMovies_RowCancelingEdit">
                <Columns>
                    <asp:BoundField DataField="MOVIEID"    HeaderText="#"            ReadOnly="True" ItemStyle-Width="50" />
                    <asp:BoundField DataField="MOVIETITLE" HeaderText="Title"        />
                    <asp:BoundField DataField="GENRE"      HeaderText="Genre"        ItemStyle-Width="110" />
                    <asp:BoundField DataField="RELEASEDATE" HeaderText="Release Date" DataFormatString="{0:dd MMM yyyy}" ItemStyle-Width="120" />
                    <asp:TemplateField HeaderText="Rating" ItemStyle-Width="80">
                        <ItemTemplate>
                            <span class="badge badge-info"><%# Eval("RATING") %></span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Actions" ItemStyle-Width="130">
                        <ItemTemplate>
                            <asp:Button runat="server" Text="Edit" CssClass="btn btn-warning btn-sm"
                                CommandName="Edit" CausesValidation="false" />
                            <asp:Button runat="server" Text="Delete" CssClass="btn btn-danger btn-sm"
                                CommandName="Delete" CausesValidation="false"
                                OnClientClick="return confirm('Delete this movie?');" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>

</asp:Content>
