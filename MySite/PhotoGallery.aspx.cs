using System;
using System.Collections.Generic;

/// <summary>
/// A single photo shown in the gallery.
/// </summary>
public class PhotoItem
{
    public string Title { get; set; }
    public string FilePath { get; set; }
    public string Caption { get; set; }
}

/// <summary>
/// Photo Gallery page. The photos live in the Images\gallery folder and are
/// described by a simple in-memory list (no database required).
/// </summary>
public partial class PhotoGalleryPage : BasePage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindGallery();
        }
    }

    /// <summary>
    /// Binds the DataList to the list of photos.
    /// To add your own pictures, drop them into Images\gallery and add a row below.
    /// </summary>
    private void BindGallery()
    {
        List<PhotoItem> photos = new List<PhotoItem>
        {
            new PhotoItem { Title = "Sunrise",        FilePath = "Images/gallery/g1.svg", Caption = "Early morning light" },
            new PhotoItem { Title = "Mountains",      FilePath = "Images/gallery/g2.svg", Caption = "Hill trek" },
            new PhotoItem { Title = "City Lights",    FilePath = "Images/gallery/g3.svg", Caption = "Downtown at night" },
            new PhotoItem { Title = "Sea View",       FilePath = "Images/gallery/g4.svg", Caption = "Beach evening" },
            new PhotoItem { Title = "Forest Trail",   FilePath = "Images/gallery/g5.svg", Caption = "Weekend hike" },
            new PhotoItem { Title = "Golden Field",   FilePath = "Images/gallery/g6.svg", Caption = "Harvest season" },
            new PhotoItem { Title = "Rainy Day",      FilePath = "Images/gallery/g7.svg", Caption = "Monsoon mood" },
            new PhotoItem { Title = "Snow Peak",      FilePath = "Images/gallery/g8.svg", Caption = "Winter trip" }
        };

        dlGallery.DataSource = photos;
        dlGallery.DataBind();
    }
}
