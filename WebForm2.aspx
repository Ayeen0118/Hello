<%@ Page Title="" Language="C#" MasterPageFile="~/MySite.Master" AutoEventWireup="true" CodeBehind="WebForm2.aspx.cs" Inherits="Obedoza_SoftDev225262.WebForm2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <main> 
        <div>
            <hr />
            <h1>Prelim Activity for ASP.Net Web Form Development </h1>
        </div>
            <div class="row">
            <div class="col-mid-4">
                <hr />
                <h3 id="LabelTextButton">Label/Text/Button</h3>

                <table class="w-auto">
                    <tr>
                        <td class="w-25">
                            <asp:Label ID="Label2" runat="server" Text="Username:"></asp:Label>
                            <asp:TextBox ID="txtUsername" runat="server" ToolTip='"Enter Username:"'></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="w-100">
                            <asp:Button ID="btnSubmit" runat="server" Text="Submit" OnClientClick="btnSubmit_Click" />
                            <asp:Button ID="btnCancel" runat="server" Text="Cancel" />
                        </td>
                    </tr>
                    </table>
            </div>
        </div>
        <div class="col-md-4">
            <hr />
            <h3 id="hyperlink">Hyperlink</h3>
               <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="https://github.com/">HyperLink</asp:HyperLink>
        </div>

        <div class="col-md-4">
            <hr />
            <h3 id="radiobutton">Radio Button</h3>
            <asp:RadioButton ID="rdbtn1" runat="server" GroupName="Yearlevel" Text="1st Year" /> <br />
            <asp:RadioButton ID="rdbtn2" runat="server" GroupName="Yearlevel" Text="2nd Year" /> <br />
            <asp:RadioButton ID="rdbtn3" runat="server" GroupName="Yearlevel" Text="3rd Year" /> <br />
            <asp:RadioButton ID="rdbtn4" runat="server" GroupName="Yearlevel" Text="4th Year" /> <br />
            <asp:Button ID="btnRadioButton" runat="server" Text="Select" OnClick="Page_Load" />
            <asp:Label ID="LblRadioButton" runat="server" Text="The year level selected is 3rd Year"></asp:Label>
        </div>
    </main>

</asp:Content>
