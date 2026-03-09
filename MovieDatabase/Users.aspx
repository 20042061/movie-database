<%@ Page Title="User Details" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Users.aspx.cs" Inherits="MovieDatabase.UsersPage" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server" />

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <!-- TOP HEADER -->
    <div class="top-header">
        <div class="page-title">
            <span class="title-icon">&#128101;</span> User Details
        </div>
        <div class="header-actions">
            <asp:Button ID="btnOpenAdd" runat="server" Text="+ Add User" CssClass="btn btn-primary"
                        OnClientClick="openModal('addModal'); return false;" />
        </div>
    </div>

    <div class="page-body">

        <!-- ALERTS -->
        <asp:Panel ID="pnlMsg" runat="server" Visible="false">
            <div class="alert <%=msgClass %>">
                <span><%=msgIcon %></span>
                <asp:Label ID="lblMsg" runat="server" />
            </div>
        </asp:Panel>

        <!-- SEARCH + TABLE CARD -->
        <div class="card">
            <div class="card-header">
                <div class="card-title">&#128101; All Users</div>
                <div class="search-bar">
                    <span class="search-icon">&#128269;</span>
                    <asp:TextBox ID="txtSearch" runat="server" placeholder="Search users..."
                                 AutoPostBack="true" OnTextChanged="txtSearch_TextChanged" />
                </div>
            </div>
            <div class="card-body" style="padding:0;">
                <div class="table-responsive">
                    <asp:GridView ID="gvUsers" runat="server"
                        AutoGenerateColumns="false"
                        CssClass="data-table"
                        DataKeyNames="UserId"
                        OnRowCommand="gvUsers_RowCommand"
                        GridLines="None">
                        <Columns>
                            <asp:BoundField DataField="UserId"   HeaderText="ID"       />
                            <asp:BoundField DataField="FullName" HeaderText="Full Name" />
                            <asp:BoundField DataField="Email"    HeaderText="Email"     />
                            <asp:BoundField DataField="Phone"    HeaderText="Phone"     />
                            <asp:BoundField DataField="Username" HeaderText="Username"  />
                            <asp:TemplateField HeaderText="Role">
                                <ItemTemplate>
                                    <span class='badge <%# GetRoleBadge(Eval("Role").ToString()) %>'>
                                        <%# Eval("Role") %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Actions">
                                <ItemTemplate>
                                    <asp:LinkButton ID="btnEdit" runat="server" CssClass="btn btn-warning btn-sm"
                                        CommandName="EditUser" CommandArgument='<%# Eval("UserId") %>'>&#9999; Edit</asp:LinkButton>
                                    <asp:LinkButton ID="btnDel" runat="server" CssClass="btn btn-danger btn-sm"
                                        CommandName="DeleteUser" CommandArgument='<%# Eval("UserId") %>'
                                        OnClientClick="return confirm('Delete this user?');">&#128465; Delete</asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </div>

    <!-- ====== ADD USER MODAL ====== -->
    <div id="addModal" class="modal-overlay <%=addModalClass %>">
        <div class="modal-box">
            <div class="modal-header">
                <div class="modal-title">&#10133; Add New User</div>
                <button class="modal-close" onclick="closeModal('addModal')">&times;</button>
            </div>
            <div class="modal-body">
                <div class="form-grid">
                    <div class="form-group">
                        <label class="form-label">Full Name *</label>
                        <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" placeholder="John Doe" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Email *</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="john@example.com" TextMode="Email" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Phone</label>
                        <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="+1 234 567 8900" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Username *</label>
                        <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="johndoe" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Password *</label>
                        <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="••••••••" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Role</label>
                        <select id="ddlRole" runat="server" class="form-control">
                            <option value="Customer">Customer</option>
                            <option value="Admin">Admin</option>
                            <option value="Staff">Staff</option>
                        </select>
                    </div>
                </div>
            </div>
            <div class="modal-footer">
                <button class="btn btn-secondary" onclick="closeModal('addModal')">Cancel</button>
                <asp:Button ID="btnAddUser" runat="server" Text="Save User" CssClass="btn btn-primary" OnClick="btnAddUser_Click" />
            </div>
        </div>
    </div>

    <!-- ====== EDIT USER MODAL ====== -->
    <div id="editModal" class="modal-overlay <%=editModalClass %>">
        <div class="modal-box">
            <div class="modal-header">
                <div class="modal-title">&#9999; Edit User</div>
                <button class="modal-close" onclick="closeModal('editModal')">&times;</button>
            </div>
            <div class="modal-body">
                <asp:HiddenField ID="hfEditUserId" runat="server" />
                <div class="form-grid">
                    <div class="form-group">
                        <label class="form-label">Full Name *</label>
                        <asp:TextBox ID="txtEditFullName" runat="server" CssClass="form-control" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Email *</label>
                        <asp:TextBox ID="txtEditEmail" runat="server" CssClass="form-control" TextMode="Email" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Phone</label>
                        <asp:TextBox ID="txtEditPhone" runat="server" CssClass="form-control" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Username *</label>
                        <asp:TextBox ID="txtEditUsername" runat="server" CssClass="form-control" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">New Password (leave blank to keep current)</label>
                        <asp:TextBox ID="txtEditPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="••••••••" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Role</label>
                        <select id="ddlEditRole" runat="server" class="form-control">
                            <option value="Customer">Customer</option>
                            <option value="Admin">Admin</option>
                            <option value="Staff">Staff</option>
                        </select>
                    </div>
                </div>
            </div>
            <div class="modal-footer">
                <button class="btn btn-secondary" onclick="closeModal('editModal')">Cancel</button>
                <asp:Button ID="btnUpdateUser" runat="server" Text="&#9989; Update User" CssClass="btn btn-success" OnClick="btnUpdateUser_Click" />
            </div>
        </div>
    </div>

    <script>
        function openModal(id)  { document.getElementById(id).classList.add('show'); }
        function closeModal(id) { document.getElementById(id).classList.remove('show'); }
    </script>
</asp:Content>
