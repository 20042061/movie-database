<%@ Page Title="Showtimes Details" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Showtimes.aspx.cs" Inherits="MovieDatabase.ShowtimesPage" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server" />

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="top-header">
        <div class="page-title">
            <span class="title-icon">&#128336;</span> Showtimes Details
        </div>
        <div class="header-actions">
            <asp:Button runat="server" Text="+ Add Showtime" CssClass="btn btn-primary"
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
                <div class="card-title">&#128336; All Showtimes</div>
                <div class="search-bar">
                    <span class="search-icon">&#128269;</span>
                    <asp:TextBox ID="txtSearch" runat="server" placeholder="Search by movie/theater..."
                                 AutoPostBack="true" OnTextChanged="txtSearch_TextChanged" />
                </div>
            </div>
            <div class="card-body" style="padding:0;">
                <div class="table-responsive">
                    <asp:GridView ID="gvShowtimes" runat="server"
                        AutoGenerateColumns="false"
                        CssClass="data-table"
                        DataKeyNames="ShowtimeId"
                        OnRowCommand="gvShowtimes_RowCommand"
                        GridLines="None">
                        <Columns>
                            <asp:BoundField DataField="ShowtimeId"    HeaderText="ID"              />
                            <asp:BoundField DataField="MovieTitle"    HeaderText="Movie"           />
                            <asp:BoundField DataField="TheaterName"   HeaderText="Theater"         />
                            <asp:BoundField DataField="City"          HeaderText="City"            />
                            <asp:BoundField DataField="Hall"          HeaderText="Hall"            />
                            <asp:BoundField DataField="ShowDate"      HeaderText="Date"  DataFormatString="{0:yyyy-MM-dd}" />
                            <asp:BoundField DataField="ShowTime"      HeaderText="Time"            />
                            <asp:BoundField DataField="AvailableSeats" HeaderText="Seats"          />
                            <asp:BoundField DataField="Price"         HeaderText="Price"  DataFormatString="{0:C}" />
                            <asp:TemplateField HeaderText="Actions">
                                <ItemTemplate>
                                    <asp:LinkButton runat="server" CssClass="btn btn-warning btn-sm"
                                        CommandName="EditShow" CommandArgument='<%# Eval("ShowtimeId") %>'>&#9999; Edit</asp:LinkButton>
                                    <asp:LinkButton runat="server" CssClass="btn btn-danger btn-sm"
                                        CommandName="DeleteShow" CommandArgument='<%# Eval("ShowtimeId") %>'
                                        OnClientClick="return confirm('Delete this showtime?');">&#128465; Delete</asp:LinkButton>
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
                <div class="modal-title">&#10133; Add Showtime</div>
                <button class="modal-close" onclick="closeModal('addModal')">&times;</button>
            </div>
            <div class="modal-body">
                <div class="form-grid">
                    <div class="form-group">
                        <label class="form-label">Movie *</label>
                        <asp:DropDownList ID="ddlMovie" runat="server" CssClass="form-control" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Theater *</label>
                        <asp:DropDownList ID="ddlTheater" runat="server" CssClass="form-control" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Show Date *</label>
                        <asp:TextBox ID="txtShowDate" runat="server" CssClass="form-control" TextMode="Date" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Show Time *</label>
                        <asp:TextBox ID="txtShowTime" runat="server" CssClass="form-control" TextMode="Time" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Available Seats *</label>
                        <asp:TextBox ID="txtSeats" runat="server" CssClass="form-control" TextMode="Number" placeholder="150" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Ticket Price *</label>
                        <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control" TextMode="Number" placeholder="12.50" />
                    </div>
                </div>
            </div>
            <div class="modal-footer">
                <button class="btn btn-secondary" onclick="closeModal('addModal')">Cancel</button>
                <asp:Button ID="btnAdd" runat="server" Text="Save Showtime" CssClass="btn btn-primary" OnClick="btnAdd_Click" />
            </div>
        </div>
    </div>

    <!-- EDIT MODAL -->
    <div id="editModal" class="modal-overlay <%=editModalClass %>">
        <div class="modal-box">
            <div class="modal-header">
                <div class="modal-title">&#9999; Edit Showtime</div>
                <button class="modal-close" onclick="closeModal('editModal')">&times;</button>
            </div>
            <div class="modal-body">
                <asp:HiddenField ID="hfEditId" runat="server" />
                <div class="form-grid">
                    <div class="form-group">
                        <label class="form-label">Movie *</label>
                        <asp:DropDownList ID="ddlEditMovie" runat="server" CssClass="form-control" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Theater *</label>
                        <asp:DropDownList ID="ddlEditTheater" runat="server" CssClass="form-control" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Show Date *</label>
                        <asp:TextBox ID="txtEditShowDate" runat="server" CssClass="form-control" TextMode="Date" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Show Time *</label>
                        <asp:TextBox ID="txtEditShowTime" runat="server" CssClass="form-control" TextMode="Time" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Available Seats *</label>
                        <asp:TextBox ID="txtEditSeats" runat="server" CssClass="form-control" TextMode="Number" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Ticket Price *</label>
                        <asp:TextBox ID="txtEditPrice" runat="server" CssClass="form-control" TextMode="Number" />
                    </div>
                </div>
            </div>
            <div class="modal-footer">
                <button class="btn btn-secondary" onclick="closeModal('editModal')">Cancel</button>
                <asp:Button ID="btnUpdate" runat="server" Text="&#9989; Update Showtime" CssClass="btn btn-success" OnClick="btnUpdate_Click" />
            </div>
        </div>
    </div>

    <script>
        function openModal(id)  { document.getElementById(id).classList.add('show'); }
        function closeModal(id) { document.getElementById(id).classList.remove('show'); }
    </script>
</asp:Content>
