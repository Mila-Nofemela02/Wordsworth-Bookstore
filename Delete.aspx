<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="Delete.aspx.cs" Inherits="WordsworthBookstore.Delete" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            height: 23px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <div>
        <table style="width: 100%;">
            <tr>
                <td>
                    <asp:Label ID="IblDelete" runat="server" Text="Search"></asp:Label>
                </td>
                <td>
                    <asp:TextBox ID="txtDelete" runat="server"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td>
                    <asp:Button ID="btnDelete" runat="server" OnClick="btnDelete_Click" Text="Submit" />
                </td>
            </tr>
            <tr>
                <td>
                    <asp:Label ID="IblConfirmation" runat="server" ForeColor="Red" Text="Are you sure you want to delete this content?" Visible="False"></asp:Label>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>
                    <asp:Button ID="btnConfirm" runat="server" OnClick="btnConfirm_Click" Text="Confirm" Visible="False" />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                    <asp:Button ID="btnCancel" runat="server" OnClick="btnCancel_Click" Text="Cancel" Visible="False" />
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style1">
                    <asp:Label ID="IblRecordDelete" runat="server" Text="Your record has been deleted" Visible="False"></asp:Label>
                </td>
                <td class="auto-style1"></td>
            </tr>
            <tr>
                <td>
                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="Id" DataSourceID="SqlDataSource1">
                        <Columns>
                            <asp:BoundField DataField="Id" HeaderText="Id" ReadOnly="True" SortExpression="Id" />
                            <asp:BoundField DataField="BookCode" HeaderText="BookCode" SortExpression="BookCode" />
                            <asp:BoundField DataField="Title" HeaderText="Title" SortExpression="Title" />
                            <asp:BoundField DataField="BookType" HeaderText="BookType" SortExpression="BookType" />
                            <asp:BoundField DataField="Author" HeaderText="Author" SortExpression="Author" />
                            <asp:BoundField DataField="Description" HeaderText="Description" SortExpression="Description" />
                            <asp:BoundField DataField="Genre" HeaderText="Genre" SortExpression="Genre" />
                            <asp:BoundField DataField="Classification" HeaderText="Classification" SortExpression="Classification" />
                            <asp:BoundField DataField="SellingPrice" HeaderText="SellingPrice" SortExpression="SellingPrice" />
                            <asp:BoundField DataField="Language" HeaderText="Language" SortExpression="Language" />
                            <asp:BoundField DataField="ProductInStock" HeaderText="ProductInStock" SortExpression="ProductInStock" />
                            <asp:BoundField DataField="CostPrice" HeaderText="CostPrice" SortExpression="CostPrice" />
                            <asp:BoundField DataField="ReOrderLevel" HeaderText="ReOrderLevel" SortExpression="ReOrderLevel" />
                        </Columns>
                    </asp:GridView>
                    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" DeleteCommand="DELETE FROM BooksGalore WHERE (BookCode = @BookCode)" InsertCommand="INSERT INTO [BooksGalore] ([Id], [BookCode], [Title], [BookType], [Author], [Description], [Genre], [Classification], [SellingPrice], [Language], [ProductInStock], [CostPrice], [ReOrderLevel]) VALUES (@Id, @BookCode, @Title, @BookType, @Author, @Description, @Genre, @Classification, @SellingPrice, @Language, @ProductInStock, @CostPrice, @ReOrderLevel)" SelectCommand="SELECT [Id], [BookCode], [Title], [BookType], [Author], [Description], [Genre], [Classification], [SellingPrice], [Language], [ProductInStock], [CostPrice], [ReOrderLevel] FROM [BooksGalore]" UpdateCommand="UPDATE [BooksGalore] SET [BookCode] = @BookCode, [Title] = @Title, [BookType] = @BookType, [Author] = @Author, [Description] = @Description, [Genre] = @Genre, [Classification] = @Classification, [SellingPrice] = @SellingPrice, [Language] = @Language, [ProductInStock] = @ProductInStock, [CostPrice] = @CostPrice, [ReOrderLevel] = @ReOrderLevel WHERE [Id] = @Id">
                        <DeleteParameters>
                            <asp:controlParameter ControlID="txtDelete" Name="BookCode" />
                        </DeleteParameters>
                        <InsertParameters>
                            <asp:Parameter Name="Id" Type="Int32" />
                            <asp:Parameter Name="BookCode" Type="String" />
                            <asp:Parameter Name="Title" Type="String" />
                            <asp:Parameter Name="BookType" Type="String" />
                            <asp:Parameter Name="Author" Type="String" />
                            <asp:Parameter Name="Description" Type="String" />
                            <asp:Parameter Name="Genre" Type="String" />
                            <asp:Parameter Name="Classification" Type="String" />
                            <asp:Parameter Name="SellingPrice" Type="Decimal" />
                            <asp:Parameter Name="Language" Type="String" />
                            <asp:Parameter Name="ProductInStock" Type="Int32" />
                            <asp:Parameter Name="CostPrice" Type="Decimal" />
                            <asp:Parameter Name="ReOrderLevel" Type="Int32" />
                        </InsertParameters>
                        <UpdateParameters>
                            <asp:Parameter Name="BookCode" Type="String" />
                            <asp:Parameter Name="Title" Type="String" />
                            <asp:Parameter Name="BookType" Type="String" />
                            <asp:Parameter Name="Author" Type="String" />
                            <asp:Parameter Name="Description" Type="String" />
                            <asp:Parameter Name="Genre" Type="String" />
                            <asp:Parameter Name="Classification" Type="String" />
                            <asp:Parameter Name="SellingPrice" Type="Decimal" />
                            <asp:Parameter Name="Language" Type="String" />
                            <asp:Parameter Name="ProductInStock" Type="Int32" />
                            <asp:Parameter Name="CostPrice" Type="Decimal" />
                            <asp:Parameter Name="ReOrderLevel" Type="Int32" />
                            <asp:Parameter Name="Id" Type="Int32" />
                        </UpdateParameters>
                    </asp:SqlDataSource>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
        </table>
    </div>
</asp:Content>
