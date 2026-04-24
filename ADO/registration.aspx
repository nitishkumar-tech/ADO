<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="registration.aspx.cs" Inherits="ADO.registration" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>  
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table align="center">
                <tr>
                    <td>
                        REGISTRATION FORM
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">
                        Enter Your Name :
                        <asp:TextBox ID="txtname" runat="server" />
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtname" ErrorMessage="Name is required" ForeColor="Red" />
                 </td>
                </tr>
                <tr>
                    <td class="auto-style1">
                        Enter Your Email :
                        <asp:TextBox ID="txtemail" runat="server" />
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtemail" ErrorMessage="Invalid email format" ForeColor="Red" ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$" />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">
                        Mobile Number :
                        <asp:TextBox ID="txtmobile" runat="server" />
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="txtmobile" ErrorMessage="Invalid mobile number" ForeColor="Red" ValidationExpression="^\d{10}$" />
                    </td>
                </tr>
                
                <tr>
                    <td>
                        Enter password :
                        <asp:TextBox ID="txtpassword" runat="server"  />
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtpassword" ErrorMessage="Password is required" ForeColor="Red" />
                    </td>
                    </tr>
                <tr>
                    <td>
                    Confirm password :
                        <asp:TextBox ID="txtconfirmpassword" runat="server"  />
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtconfirmpassword" ErrorMessage="Confirm password is required" ForeColor="Red" />
                        <asp:CompareValidator ID="CompareValidator1" runat="server" ControlToCompare="txtpassword" ControlToValidate="txtconfirmpassword" ErrorMessage="Passwords do not match" ForeColor="Red" />
                        </td>
                </tr>
                <tr>
                    <td>
                        gender :
                        <asp:RadioButton ID="rbtnmale" runat="server" GroupName="gender" Text="Male" />
                        <asp:RadioButton ID="rbtnfemale" runat="server" GroupName="gender" Text="Female" />
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Button ID="btnsubmit" runat="server" Text="Submit" OnClick="btnsubmit_Click" />
                    </td>
                </tr>
                        </table>

        </div>
    </form>
</body>

</html>
