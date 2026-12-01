<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
         CodeBehind="PhotoGallery.aspx.cs" Inherits="PhotoGalleryPage"
         Title="MySite - Photo Gallery" %>

<asp:Content ID="HeadExtra" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <h1 class="page-title">Photo Gallery</h1>
    <p class="section-note">Click a thumbnail to view the full photo.</p>

    <!-- Photos are bound from PhotoGallery.aspx.cs (a List of PhotoItem) -->
    <asp:DataList ID="dlGallery" runat="server"
                  RepeatLayout="Table"
                  RepeatColumns="3"
                  RepeatDirection="Horizontal"
                  CellPadding="0"
                  CellSpacing="0"
                  CssClass="gallery-grid">

        <ItemTemplate>
            <div class="gallery-item">
                <a href="javascript:void(0)"
                   onclick="openLightbox('<%# Eval("FilePath") %>', '<%# Eval("Title") %>');">
                    <img class="thumb"
                         src='<%# Eval("FilePath") %>'
                         alt='<%# Eval("Title") %>'
                         loading="lazy" />
                </a>
                <span class="caption"><%# Eval("Title") %></span>
            </div>
        </ItemTemplate>

    </asp:DataList>

    <!-- ============================
         LIGHTBOX (client side)
         ============================ -->
    <div class="lightbox" id="lightbox" onclick="closeLightbox();">
        <div class="lightbox-inner" onclick="event.stopPropagation();">
            <img id="lightboxImg" src="" alt="" />
            <div class="lightbox-caption" id="lightboxCaption"></div>
            <button type="button" class="lightbox-close" onclick="closeLightbox();">Close</button>
        </div>
    </div>

</asp:Content>

<asp:Content ID="ScriptsExtra" ContentPlaceHolderID="ScriptsContent" runat="server">
    <script>
        function openLightbox(src, caption) {
            var box = document.getElementById('lightbox');
            document.getElementById('lightboxImg').src = src;
            document.getElementById('lightboxCaption').innerHTML = caption || '';
            box.className = 'lightbox open';
        }
        function closeLightbox() {
            document.getElementById('lightbox').className = 'lightbox';
        }
        document.addEventListener('keydown', function (e) {
            if (e.key === 'Escape') { closeLightbox(); }
        });
    </script>
</asp:Content>
