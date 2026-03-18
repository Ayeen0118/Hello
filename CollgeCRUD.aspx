<%@ Page Title="" Language="C#" MasterPageFile="~/MySite.Master" AutoEventWireup="true" CodeBehind="CollgeCRUD.aspx.cs" Inherits="Obedoza_SoftDev225262.CollgeCRUD" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="collegeID" DataSourceID="SqlDataSource1" class="table table-hover" ForeColor="Black" BackColor="#CCFF66" OnRowDeleted="GridView1_RowDeleted" OnSelectedIndexChanged="GridView1_SelectedIndexChanged">
        <Columns>
            <asp:TemplateField HeaderText="No.">
                <ItemTemplate>
                    <%#Container.DataItemIndex +1 %>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:BoundField DataField="collegeID" HeaderText="collegeID" InsertVisible="False" ReadOnly="True" SortExpression="collegeID" Visible="False" />
            <asp:BoundField DataField="description" HeaderText="Name" SortExpression="description" />
            <asp:BoundField DataField="code" HeaderText="Code" SortExpression="code" />
            <asp:BoundField DataField="deleted" HeaderText="deleted" SortExpression="deleted" Visible="False" />
            <asp:TemplateField HeaderText="Action" ShowHeader="False">
                <ItemTemplate>
                    <asp:LinkButton ID="lbtnEdit" runat="server" CausesValidation="False" CommandName="Select" Text="Edit" OnClick="lbtnEdit_Click"></asp:LinkButton>
                    &nbsp;<asp:LinkButton ID="lbtnDelete" runat="server" 
                        CausesValidation="False" CommandName="Delete" Text="Delete"
                        OnClientClick="return confirm('Are you sure you want to delete this record?')">
                        </asp:LinkButton>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>

    <asp:LinkButton ID="lbtAddNewrecord" runat="server" OnClick="lbtAddNewrecord_Click" BackColor="White">Add New Record</asp:LinkButton>

    <asp:Panel ID="Panel1" runat="server" Visible="False">

        <table style="width: 30%;">
            <tr>
                <td>
                    <asp:Label ID="Label1" runat="server" Text="Description:" ForeColor="#9900CC"></asp:Label> <br />
                    <asp:TextBox ID="txtDescription" runat="server"></asp:TextBox> <br />
                </td>
                <td>    
                    <asp:Button ID="btnUpdate" runat="server" 
                            CssClass="form-control" 
                            Text="Update"
                            OnClick="btnUpdate_Click" BorderColor="#CC33FF" Font-Bold="True" Font-Italic="True" Font-Names="Times New Roman" ForeColor="Red"/>
                    <asp:Button ID="btnSave" runat="server" 
                            Text="Save" class="form-control" 
                           OnClick="btnSave_Click" BorderColor="#CC33FF" Font-Bold="True" Font-Italic="True" Font-Names="Times New Roman" ForeColor="Red" Width="64px" />
                </td>
            </tr>
            <tr>
                <td> 
                    <asp:Label ID="Label2" runat="server" Text="Code:" BackColor="White" ForeColor="#9900CC"></asp:Label> <br />
                    <asp:TextBox ID="txtCode" runat="server"></asp:TextBox>
                </td>
                <td>    
                    <asp:Button ID="btnCancel" runat="server" 
                         CssClass ="form-control"  
                         Text="Cancel" 
                         OnClick="btnCancel_Click" BorderColor="#CC33FF" Font-Bold="True" Font-Italic="True" Font-Names="Times New Roman" ForeColor="Red" />
                </td>
            </tr>
                    </table>    
    </asp:Panel>

    <br />
    <br />

    <asp:Label ID="lblMessage" runat="server" Text="" class="form-control btn btn-success"></asp:Label>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT collegeID, description, code, deleted FROM tbl_College WHERE (deleted = 0)"
        InsertCommand="INSERT INTO tbl_College(description, code, deleted) VALUES (?, ?, ?)" DeleteCommand="UPDATE       tbl_College
SET                deleted = ?
WHERE        (collegeID = ?)" OnInserted="SqlDataSource1_Inserted" OnUpdated="SqlDataSource1_Updated" UpdateCommand="UPDATE tbl_College SET description = ?, code = ? WHERE (collegeID = ?)">
        <DeleteParameters>
            <asp:Parameter DefaultValue="1" Name="?" />
        </DeleteParameters>
        <InsertParameters>
            <asp:ControlParameter ControlID="txtDescription" Name="?" PropertyName="Text" />
            <asp:ControlParameter ControlID="txtCode" Name="?" PropertyName="Text" />
            <asp:Parameter DefaultValue="0" Name="?" />
        </InsertParameters>
        <UpdateParameters>
            <asp:ControlParameter ControlID="txtDescription" Name="?" PropertyName="Text" />
            <asp:ControlParameter ControlID="txtCode" Name="?" PropertyName="Text" />
            <asp:ControlParameter ControlID="GridView1" Name="?" PropertyName="SelectedValue" />
        </UpdateParameters>
    </asp:SqlDataSource>
</asp:Content>
