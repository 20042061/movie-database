<%@ Page Title="Movie Details" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Movies.aspx.cs" Inherits="MovieDatabase.MoviesPage" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server" />

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="top-header">
        <div class="page-title">
            <span class="title-icon">&#127909;</span> Movie Details
        </div>
        <div class="header-actions">
            <asp:Button runat="server" Text="+ Add Movie" CssClass="btn btn-primary"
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
                <div class="card-title">&#127909; All Movies</div>
                <div class="search-bar">
                    <span class="search-icon">&#128269;</span>
                    <asp:TextBox ID="txtSearch" runat="server" placeholder="Search movies..."
                                 AutoPostBack="true" OnTextChanged="txtSearch_TextChanged" />
                </div>
            </div>
            <div class="card-body" style="padding:0;">
                <div class="table-responsive">
                    <asp:GridView ID="gvMovies" runat="server"
                        AutoGenerateColumns="false"
                        CssClass="data-table"
                        DataKeyNames="MovieId"
                        OnRowCommand="gvMovies_RowCommand"
                        GridLines="None">
                        <Columns>
                            <asp:BoundField DataField="MovieId"     HeaderText="ID"         />
                            <asp:BoundField DataField="Title"       HeaderText="Title"       />
                            <asp:BoundField DataField="Genre"       HeaderText="Genre"       />
                            <asp:BoundField DataField="Director"    HeaderText="Director"    />
                            <asp:BoundField DataField="Duration"    HeaderText="Duration(m)" />
                            <asp:BoundField DataField="Rating"      HeaderText="Rating"      />
                            <asp:BoundField DataField="Language"    HeaderText="Language"    />
                            <asp:BoundField DataField="ReleaseDate" HeaderText="Release"     DataFormatString="{0:yyyy-MM-dd}" />
                            <asp:TemplateField HeaderText="Actions">
                                <ItemTemplate>
                                    <asp:LinkButton runat="server" CssClass="btn btn-warning btn-sm"
                                        CommandName="EditMovie" CommandArgument='<%# Eval("MovieId") %>'>&#9999; Edit</asp:LinkButton>
                                    <asp:LinkButton runat="server" CssClass="btn btn-danger btn-sm"
                                        CommandName="DeleteMovie" CommandArgument='<%# Eval("MovieId") %>'
                                        OnClientClick="return confirm('Delete this movie?');">&#128465; Delete</asp:LinkButton>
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
                <div class="modal-title">&#10133; Add New Movie</div>
                <button class="modal-close" onclick="closeModal('addModal')">&times;</button>
            </div>
            <div class="modal-body">
                <div class="form-grid">
                    <div class="form-group" style="grid-column:1/-1;">
                        <label class="form-label">Title *</label>
                        <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" placeholder="Movie Title" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Genre</label>
                        <select id="ddlGenre" runat="server" class="form-control">
                            <option value="Action">Action</option>
                            <option value="Comedy">Comedy</option>
                            <option value="Drama">Drama</option>
                            <option value="Horror">Horror</option>
                            <option value="Romance">Romance</option>
                            <option value="Sci-Fi">Sci-Fi</option>
                            <option value="Thriller">Thriller</option>
                            <option value="Animation">Animation</option>
                            <option value="Documentary">Documentary</option>
                            <option value="Other">Other</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label class="form-label">Director</label>
                        <asp:TextBox ID="txtDirector" runat="server" CssClass="form-control" placeholder="Christopher Nolan" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Duration (minutes)</label>
                        <asp:TextBox ID="txtDuration" runat="server" CssClass="form-control" TextMode="Number" placeholder="120" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Rating</label>
                        <select id="ddlRating" runat="server" class="form-control">
                            <option value="G">G</option>
                            <option value="PG">PG</option>
                            <option value="PG-13">PG-13</option>
                            <option value="R">R</option>
                            <option value="NC-17">NC-17</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label class="form-label">Release Date</label>
                        <asp:TextBox ID="txtReleaseDate" runat="server" CssClass="form-control" TextMode="Date" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Language</label>
                        <asp:TextBox ID="txtLanguage" runat="server" CssClass="form-control" placeholder="English" />
                    </div>
                    <div class="form-group" style="grid-column:1/-1;">
                        <label class="form-label">Description</label>
                        <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" TextMode="MultiLine" placeholder="Brief description of the movie..." />
                    </div>
                </div>
            </div>
            <div class="modal-footer">
                <button class="btn btn-secondary" onclick="closeModal('addModal')">Cancel</button>
                <asp:Button ID="btnAdd" runat="server" Text="Save Movie" CssClass="btn btn-primary" OnClick="btnAdd_Click" />
            </div>
        </div>
    </div>

    <!-- EDIT MODAL -->
    <div id="editModal" class="modal-overlay <%=editModalClass %>">
        <div class="modal-box">
            <div class="modal-header">
                <div class="modal-title">&#9999; Edit Movie</div>
                <button class="modal-close" onclick="closeModal('editModal')">&times;</button>
            </div>
            <div class="modal-body">
                <asp:HiddenField ID="hfEditId" runat="server" />
                <div class="form-grid">
                    <div class="form-group" style="grid-column:1/-1;">
                        <label class="form-label">Title *</label>
                        <asp:TextBox ID="txtEditTitle" runat="server" CssClass="form-control" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Genre</label>
                        <select id="ddlEditGenre" runat="server" class="form-control">
                            <option value="Action">Action</option>
                            <option value="Comedy">Comedy</option>
                            <option value="Drama">Drama</option>
                            <option value="Horror">Horror</option>
                            <option value="Romance">Romance</option>
                            <option value="Sci-Fi">Sci-Fi</option>
                            <option value="Thriller">Thriller</option>
                            <option value="Animation">Animation</option>
                            <option value="Documentary">Documentary</option>
                            <option value="Other">Other</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label class="form-label">Director</label>
                        <asp:TextBox ID="txtEditDirector" runat="server" CssClass="form-control" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Duration (minutes)</label>
                        <asp:TextBox ID="txtEditDuration" runat="server" CssClass="form-control" TextMode="Number" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Rating</label>
                        <select id="ddlEditRating" runat="server" class="form-control">
                            <option value="G">G</option>
                            <option value="PG">PG</option>
                            <option value="PG-13">PG-13</option>
                            <option value="R">R</option>
                            <option value="NC-17">NC-17</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label class="form-label">Release Date</label>
                        <asp:TextBox ID="txtEditReleaseDate" runat="server" CssClass="form-control" TextMode="Date" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Language</label>
                        <asp:TextBox ID="txtEditLanguage" runat="server" CssClass="form-control" />
                    </div>
                    <div class="form-group" style="grid-column:1/-1;">
                        <label class="form-label">Description</label>
                        <asp:TextBox ID="txtEditDescription" runat="server" CssClass="form-control" TextMode="MultiLine" />
                    </div>
                </div>
            </div>
            <div class="modal-footer">
                <button class="btn btn-secondary" onclick="closeModal('editModal')">Cancel</button>
                <asp:Button ID="btnUpdate" runat="server" Text="&#9989; Update Movie" CssClass="btn btn-success" OnClick="btnUpdate_Click" />
            </div>
        </div>
    </div>

    <script>
        function openModal(id)  { document.getElementById(id).classList.add('show'); }
        function closeModal(id) { document.getElementById(id).classList.remove('show'); }
    </script>
</asp:Content>
