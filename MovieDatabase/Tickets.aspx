<%@ Page Title="Ticket Details" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Tickets.aspx.cs" Inherits="MovieDatabase.TicketsPage" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server" />

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="top-header">
        <div class="page-title">
            <span class="title-icon">&#127915;</span> Ticket Details
        </div>
        <div class="header-actions">
            <asp:Button runat="server" Text="+ Book Ticket" CssClass="btn btn-primary"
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
                <div class="card-title">&#127915; All Tickets</div>
                <div class="search-bar">
                    <span class="search-icon">&#128269;</span>
                    <asp:TextBox ID="txtSearch" runat="server" placeholder="Search by customer/movie..."
                                 AutoPostBack="true" OnTextChanged="txtSearch_TextChanged" />
                </div>
            </div>
            <div class="card-body" style="padding:0;">
                <div class="table-responsive">
                    <asp:GridView ID="gvTickets" runat="server"
                        AutoGenerateColumns="false"
                        CssClass="data-table"
                        DataKeyNames="TicketId"
                        OnRowCommand="gvTickets_RowCommand"
                        GridLines="None">
                        <Columns>
                            <asp:BoundField DataField="TicketId"    HeaderText="ID"           />
                            <asp:BoundField DataField="Customer"    HeaderText="Customer"     />
                            <asp:BoundField DataField="Movie"       HeaderText="Movie"        />
                            <asp:BoundField DataField="Theater"     HeaderText="Theater"      />
                            <asp:BoundField DataField="ShowDate"    HeaderText="Date"   DataFormatString="{0:yyyy-MM-dd}" />
                            <asp:BoundField DataField="ShowTime"    HeaderText="Time"         />
                            <asp:BoundField DataField="SeatNumber"  HeaderText="Seat"         />
                            <asp:BoundField DataField="TotalPrice"  HeaderText="Price"  DataFormatString="{0:C}" />
                            <asp:TemplateField HeaderText="Status">
                                <ItemTemplate>
                                    <span class='badge <%# GetStatusBadge(Eval("Status").ToString()) %>'>
                                        <%# Eval("Status") %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:BoundField DataField="BookingDate" HeaderText="Booked"  DataFormatString="{0:yyyy-MM-dd}" />
                            <asp:TemplateField HeaderText="Actions">
                                <ItemTemplate>
                                    <asp:LinkButton runat="server" CssClass="btn btn-warning btn-sm"
                                        CommandName="EditTicket" CommandArgument='<%# Eval("TicketId") %>'>&#9999; Edit</asp:LinkButton>
                                    <asp:LinkButton runat="server" CssClass="btn btn-danger btn-sm"
                                        CommandName="DeleteTicket" CommandArgument='<%# Eval("TicketId") %>'
                                        OnClientClick="return confirm('Cancel/delete this ticket?');">&#128465; Delete</asp:LinkButton>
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
                <div class="modal-title">&#127915; Book a Ticket</div>
                <button class="modal-close" onclick="closeModal('addModal')">&times;</button>
            </div>
            <div class="modal-body">
                <div class="form-grid">
                    <div class="form-group">
                        <label class="form-label">Customer (User) *</label>
                        <asp:DropDownList ID="ddlUser" runat="server" CssClass="form-control" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Showtime *</label>
                        <asp:DropDownList ID="ddlShowtime" runat="server" CssClass="form-control" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Seat Number *</label>
                        <asp:TextBox ID="txtSeat" runat="server" CssClass="form-control" placeholder="A1" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Total Price</label>
                        <asp:TextBox ID="txtTotalPrice" runat="server" CssClass="form-control" TextMode="Number" placeholder="Auto from showtime" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Status</label>
                        <select id="ddlStatus" runat="server" class="form-control">
                            <option value="Confirmed">Confirmed</option>
                            <option value="Pending">Pending</option>
                            <option value="Cancelled">Cancelled</option>
                        </select>
                    </div>
                </div>
            </div>
            <div class="modal-footer">
                <button class="btn btn-secondary" onclick="closeModal('addModal')">Cancel</button>
                <asp:Button ID="btnAdd" runat="server" Text="&#127915; Book Ticket" CssClass="btn btn-primary" OnClick="btnAdd_Click" />
            </div>
        </div>
    </div>

    <!-- EDIT MODAL -->
    <div id="editModal" class="modal-overlay <%=editModalClass %>">
        <div class="modal-box">
            <div class="modal-header">
                <div class="modal-title">&#9999; Edit Ticket</div>
                <button class="modal-close" onclick="closeModal('editModal')">&times;</button>
            </div>
            <div class="modal-body">
                <asp:HiddenField ID="hfEditId" runat="server" />
                <div class="form-grid">
                    <div class="form-group">
                        <label class="form-label">Customer (User) *</label>
                        <asp:DropDownList ID="ddlEditUser" runat="server" CssClass="form-control" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Showtime *</label>
                        <asp:DropDownList ID="ddlEditShowtime" runat="server" CssClass="form-control" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Seat Number *</label>
                        <asp:TextBox ID="txtEditSeat" runat="server" CssClass="form-control" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Total Price</label>
                        <asp:TextBox ID="txtEditTotalPrice" runat="server" CssClass="form-control" TextMode="Number" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Status</label>
                        <select id="ddlEditStatus" runat="server" class="form-control">
                            <option value="Confirmed">Confirmed</option>
                            <option value="Pending">Pending</option>
                            <option value="Cancelled">Cancelled</option>
                        </select>
                    </div>
                </div>
            </div>
            <div class="modal-footer">
                <button class="btn btn-secondary" onclick="closeModal('editModal')">Cancel</button>
                <asp:Button ID="btnUpdate" runat="server" Text="&#9989; Update Ticket" CssClass="btn btn-success" OnClick="btnUpdate_Click" />
            </div>
        </div>
    </div>

    <script>
        function openModal(id)  { document.getElementById(id).classList.add('show'); }
        function closeModal(id) { document.getElementById(id).classList.remove('show'); }
    </script>
</asp:Content>
