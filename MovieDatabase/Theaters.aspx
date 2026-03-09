<%@ Page Title="Theater / City Hall Details" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Theaters.aspx.cs" Inherits="MovieDatabase.TheatersPage" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server" />

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="top-header">
        <div class="page-title">
            <span class="title-icon">&#127963;</span> Theater / City Hall Details
        </div>
        <div class="header-actions">
            <asp:Button ID="btnOpenAdd" runat="server" Text="+ Add Theater" CssClass="btn btn-primary"
                        OnClientClick="openModal('addModal'); return false;" />
        </div>
    </div>

    <div class="page-body">

        <asp:Panel ID="pnlMsg" runat="server" Visible="false">
            <div class="alert <%=msgClass %>">
                <span><%=msgIcon %></span>
                <asp:Label ID="lblMsg" runat="server" />
            </div>
        </asp:Panel>

        <div class="card">
            <div class="card-header">
                <div class="card-title">&#127963; All Theaters</div>
                <div class="search-bar">
                    <span class="search-icon">&#128269;</span>
                    <asp:TextBox ID="txtSearch" runat="server" placeholder="Search theaters..."
                                 AutoPostBack="true" OnTextChanged="txtSearch_TextChanged" />
                </div>
            </div>
            <div class="card-body" style="padding:0;">
                <div class="table-responsive">
                    <asp:GridView ID="gvTheaters" runat="server"
                        AutoGenerateColumns="false"
                        CssClass="data-table"
                        DataKeyNames="TheaterId"
                        OnRowCommand="gvTheaters_RowCommand"
                        GridLines="None">
                        <Columns>
                            <asp:BoundField DataField="TheaterId"   HeaderText="ID"        />
                            <asp:BoundField DataField="TheaterName" HeaderText="Name"       />
                            <asp:BoundField DataField="City"        HeaderText="City"       />
                            <asp:BoundField DataField="Hall"        HeaderText="Hall"       />
                            <asp:BoundField DataField="Capacity"    HeaderText="Capacity"   />
                            <asp:BoundField DataField="Address"     HeaderText="Address"    />
                            <asp:BoundField DataField="ContactPhone" HeaderText="Contact"   />
                            <asp:TemplateField HeaderText="Actions">
                                <ItemTemplate>
                                    <asp:LinkButton runat="server" CssClass="btn btn-warning btn-sm"
                                        CommandName="EditTheater" CommandArgument='<%# Eval("TheaterId") %>'>&#9999; Edit</asp:LinkButton>
                                    <asp:LinkButton runat="server" CssClass="btn btn-danger btn-sm"
                                        CommandName="DeleteTheater" CommandArgument='<%# Eval("TheaterId") %>'
                                        OnClientClick="return confirm('Delete this theater?');">&#128465; Delete</asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </div>

    <!-- ADD MODAL -->
    <div id="addModal" class="modal-overlay <%=addModalClass %>">
        <div class="modal-box">
            <div class="modal-header">
                <div class="modal-title">&#10133; Add Theater / City Hall</div>
                <button class="modal-close" onclick="closeModal('addModal')">&times;</button>
            </div>
            <div class="modal-body">
                <div class="form-grid">
                    <div class="form-group">
                        <label class="form-label">Theater Name *</label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Grand Cinemas" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">City *</label>
                        <asp:TextBox ID="txtCity" runat="server" CssClass="form-control" placeholder="New York" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Hall *</label>
                        <asp:TextBox ID="txtHall" runat="server" CssClass="form-control" placeholder="Hall A" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Capacity *</label>
                        <asp:TextBox ID="txtCapacity" runat="server" CssClass="form-control" TextMode="Number" placeholder="200" />
                    </div>
                    <div class="form-group" style="grid-column: 1/-1;">
                        <label class="form-label">Address</label>
                        <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" placeholder="123 Main St, New York" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Contact Phone</label>
                        <asp:TextBox ID="txtContact" runat="server" CssClass="form-control" placeholder="+1 800 123 4567" />
                    </div>
                </div>
            </div>
            <div class="modal-footer">
                <button class="btn btn-secondary" onclick="closeModal('addModal')">Cancel</button>
                <asp:Button ID="btnAdd" runat="server" Text="Save Theater" CssClass="btn btn-primary" OnClick="btnAdd_Click" />
            </div>
        </div>
    </div>

    <!-- EDIT MODAL -->
    <div id="editModal" class="modal-overlay <%=editModalClass %>">
        <div class="modal-box">
            <div class="modal-header">
                <div class="modal-title">&#9999; Edit Theater</div>
                <button class="modal-close" onclick="closeModal('editModal')">&times;</button>
            </div>
            <div class="modal-body">
                <asp:HiddenField ID="hfEditId" runat="server" />
                <div class="form-grid">
                    <div class="form-group">
                        <label class="form-label">Theater Name *</label>
                        <asp:TextBox ID="txtEditName" runat="server" CssClass="form-control" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">City *</label>
                        <asp:TextBox ID="txtEditCity" runat="server" CssClass="form-control" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Hall *</label>
                        <asp:TextBox ID="txtEditHall" runat="server" CssClass="form-control" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Capacity *</label>
                        <asp:TextBox ID="txtEditCapacity" runat="server" CssClass="form-control" TextMode="Number" />
                    </div>
                    <div class="form-group" style="grid-column: 1/-1;">
                        <label class="form-label">Address</label>
                        <asp:TextBox ID="txtEditAddress" runat="server" CssClass="form-control" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Contact Phone</label>
                        <asp:TextBox ID="txtEditContact" runat="server" CssClass="form-control" />
                    </div>
                </div>
            </div>
            <div class="modal-footer">
                <button class="btn btn-secondary" onclick="closeModal('editModal')">Cancel</button>
                <asp:Button ID="btnUpdate" runat="server" Text="&#9989; Update Theater" CssClass="btn btn-success" OnClick="btnUpdate_Click" />
            </div>
        </div>
    </div>

    <script>
        function openModal(id)  { document.getElementById(id).classList.add('show'); }
        function closeModal(id) { document.getElementById(id).classList.remove('show'); }
    </script>
</asp:Content>
