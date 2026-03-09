<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="MovieDatabase.DefaultPage" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server" />

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <!-- TOP HEADER -->
    <div class="top-header">
        <div class="page-title">
            <span class="title-icon">&#127968;</span> Dashboard
        </div>
        <div class="header-actions">
            <span style="color:var(--text-secondary);font-size:13px;">Movie Database Management System</span>
        </div>
    </div>

    <div class="page-body">
        <!-- STAT CARDS -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-icon purple">&#128101;</div>
                <div class="stat-info">
                    <div class="stat-value"><asp:Label ID="lblUsers" runat="server">0</asp:Label></div>
                    <div class="stat-label">Total Users</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon pink">&#127963;</div>
                <div class="stat-info">
                    <div class="stat-value"><asp:Label ID="lblTheaters" runat="server">0</asp:Label></div>
                    <div class="stat-label">Theaters</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon blue">&#127909;</div>
                <div class="stat-info">
                    <div class="stat-value"><asp:Label ID="lblMovies" runat="server">0</asp:Label></div>
                    <div class="stat-label">Movies</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon green">&#128336;</div>
                <div class="stat-info">
                    <div class="stat-value"><asp:Label ID="lblShowtimes" runat="server">0</asp:Label></div>
                    <div class="stat-label">Showtimes</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon yellow">&#127915;</div>
                <div class="stat-info">
                    <div class="stat-value"><asp:Label ID="lblTickets" runat="server">0</asp:Label></div>
                    <div class="stat-label">Tickets Sold</div>
                </div>
            </div>
        </div>

        <!-- QUICK LINKS -->
        <div class="card">
            <div class="card-header">
                <div class="card-title">&#9889; Quick Access</div>
            </div>
            <div class="card-body">
                <div class="btn-group">
                    <a href="Users.aspx"     class="btn btn-primary"  >&#128101; Manage Users</a>
                    <a href="Theaters.aspx"  class="btn btn-success"  >&#127963; Manage Theaters</a>
                    <a href="Movies.aspx"    class="btn btn-warning"  >&#127909; Manage Movies</a>
                    <a href="Showtimes.aspx" class="btn btn-secondary">&#128336; Manage Showtimes</a>
                    <a href="Tickets.aspx"   class="btn btn-danger"   >&#127915; Manage Tickets</a>
                </div>
            </div>
        </div>

        <!-- RECENT TICKETS -->
        <div class="card">
            <div class="card-header">
                <div class="card-title">&#127915; Recent Bookings</div>
            </div>
            <div class="card-body" style="padding:0;">
                <div class="table-responsive">
                    <asp:GridView ID="gvRecentTickets" runat="server"
                        AutoGenerateColumns="false"
                        CssClass="data-table"
                        EmptyDataText="No bookings yet"
                        GridLines="None">
                        <Columns>
                            <asp:BoundField DataField="TicketId"    HeaderText="#"         />
                            <asp:BoundField DataField="Customer"    HeaderText="Customer"  />
                            <asp:BoundField DataField="Movie"       HeaderText="Movie"     />
                            <asp:BoundField DataField="ShowDate"    HeaderText="Show Date" />
                            <asp:BoundField DataField="SeatNumber"  HeaderText="Seat"      />
                            <asp:BoundField DataField="TotalPrice"  HeaderText="Price"  DataFormatString="{0:C}"   />
                            <asp:BoundField DataField="Status"      HeaderText="Status"    />
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
