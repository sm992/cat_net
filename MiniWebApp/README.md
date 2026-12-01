# Student Records — ASP.NET Web Forms Mini Application

A complete mini web application built with **ASP.NET Web Forms (.NET Framework 4.7.2)**
that demonstrates server controls, database connectivity and full **CRUD** operations.

## Pages

| Page | Purpose | Concepts demonstrated |
|---|---|---|
| `Default.aspx` | Home – site stats, "say hello" | Literal, Panel, Image, HyperLink, Application & Session state |
| `Students.aspx` | List / search / delete students | GridView with **sorting, paging, delete**, search panel, RequiredFieldValidator |
| `StudentForm.aspx` | **Create** & **Update** a student | TextBox, DropDownList, RadioButtonList, CheckBox, RequiredFieldValidator, RegularExpressionValidator, RangeValidator, CompareValidator, ValidationSummary |
| `StudentDetails.aspx` | **Read** one student | DetailsView data binding |
| `About.aspx` | Info page | MultiView/View, LinkButton tabs, Calendar, programmatic Table, Literal |
| `Error.aspx` | Custom error page | `customErrors` in Web.config |
| `Site.Master` | Layout & navigation | Master Page, Menu control, theme switcher (Session), footer |

## Concepts checklist

- ✅ Server controls (GridView, DetailsView, Menu, Calendar, MultiView, validators, etc.)
- ✅ Master Page + content place holder
- ✅ ADO.NET database connectivity (`SqlConnection`, `SqlCommand`, `SqlDataReader`, parameterized queries)
- ✅ Full CRUD: Create, Read, Update, Delete
- ✅ Themes / Skins (Light = Blue, Dark) switched via Session in `PreInit` (`BasePage`)
- ✅ Session state & Application state (`Global.asax`)
- ✅ ViewState (sort expression) and Post/Redirect/Get pattern
- ✅ Client + server validation
- ✅ GridView sorting & paging
- ✅ Custom error handling (`customErrors` + `Application_Error`)

## Database

SQL Server **LocalDB** database `StudentDB` with table `Students`
(create it with `Database\setup.sql` — it also seeds 8 sample records).

Connection string lives in `Web.config`:

```
Data Source=(LocalDB)\MSSQLLocalDB;Initial Catalog=StudentDB;Integrated Security=True
```

## Build & run

```bat
:: 1. Create the database (once)
sqlcmd -S (LocalDB)\MSSQLLocalDB -i Database\setup.sql

:: 2. Build
msbuild MiniWebApp.csproj /p:Configuration=Debug

:: 3. Run with IIS Express
iisexpress.exe /path:"<this folder>" /port:51120
```

Or open **MiniWebApp.sln** in Visual Studio and press **F5**.
