# MySite – Personal Website (Resume + Photo Gallery)

A classic **ASP.NET Web Forms** assignment: a personal website with a **Master Page**
and **Theme functionality**, laid out like the reference design (header with the
*MySite* logo + name/e-mail, a left navigation bar, a content area and a boxed footer).

It is a self-contained Web Application project (.NET Framework 4.7.2) and does **not**
need a database.

---

## How to run it

1. Open **`MySite.csproj`** in Visual Studio (or open the `MySite` folder).
2. Press **F5** (IIS Express, `http://localhost:52200/`).
3. The site opens on **Resume.aspx**. Use the left links to move between pages and
   the **Theme** drop-down (top-right) to switch the look.

> No MSBuild/.NET Framework on this machine? The source is standard Web Forms – it
> compiles and runs inside Visual Studio / IIS Express.

---

## What it demonstrates

| Requirement | Where it lives |
|-------------|----------------|
| **Master Page** (shared header, left nav, footer) | `Site.Master` + `Site.Master.cs` |
| Content pages using the master | `Resume.aspx`, `PhotoGallery.aspx`, `ContactUs.aspx` |
| **Themes** (skins + style sheets) | `App_Themes\Blue\` and `App_Themes\Dark\` |
| Default theme selection | `Web.config` → `<pages theme="Blue">` |
| Runtime theme switching | `Site.Master` drop-down + `BasePage.cs` (`OnPreInit`) |
| Data-bound control | `PhotoGallery.aspx` → `DataList` bound from `PhotoGallery.aspx.cs` |
| Validation controls | `ContactUs.aspx` (`RequiredFieldValidator`, `RegularExpressionValidator`, `ValidationSummary`) |

### How the theme functionality works

* Each theme folder contains two things:
  * **`*.skin`** – control skins (colours for `Button`, `TextBox`, `DropDownList`, validators…).
  * **`Theme.css`** – colour variables for the whole layout.
* ASP.NET applies **both automatically** to every page that uses the theme
  (that is why `Theme.css` does not need a `<link>` tag).
* `Web.config` sets `theme="Blue"` as the default.
* Picking a theme in the header saves it in `Session["SiteTheme"]` and reloads the page.
  Every content page inherits **`BasePage`**, which sets `Page.Theme` during **`OnPreInit`**
  — the correct stage to override Web.config's default theme.

---

## Folder layout

```
MySite/
├── Site.Master (+ .cs, .designer.cs)      ← Master Page (header/nav/footer)
├── BasePage.cs                             ← applies the chosen theme in OnPreInit
├── Default.aspx                            ← forwards to Resume.aspx
├── Resume.aspx                             ← Personal / Academic / Professional detail
├── PhotoGallery.aspx                       ← DataList gallery + lightbox
├── ContactUs.aspx                          ← validated contact form
├── Global.asax(.cs)                        ← standard application events
├── Web.config                              ← <pages theme="Blue">, appSettings
├── css/site.css                            ← layout (uses theme variables)
├── App_Themes/
│   ├── Blue/  Blue.skin + Theme.css
│   └── Dark/  Dark.skin + Theme.css
└── Images/gallery/g1.svg … g8.svg          ← gallery photos (placeholders)
```

---

## Make it your own

* **Header name/e-mail** – edit `Web.config` → `appSettings` (`OwnerName`, `OwnerEmail`).
* **Resume details** – edit the text inside `Resume.aspx`.
* **Photos** – drop your own images into `Images\gallery`, then add a row to the list in
  `PhotoGallery.aspx.cs` (`BindGallery`).
* **New theme** – copy `App_Themes\Blue` to `App_Themes\YourName`, change the colours,
  and add one line to the list in `Site.Master.cs` → `BindThemeList()`.
* **Send real e-mail** – extend `ContactUs.aspx.cs` with `System.Net.Mail.SmtpClient`.
