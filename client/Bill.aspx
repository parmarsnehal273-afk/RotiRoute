<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Bill.aspx.cs" Inherits="client_Bill" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Customer Bill</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: #f4f6f8;
        }

        .bill-box {
            max-width: 800px;
            margin: 30px auto;
            background: #fff;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }

        .bill-header {
            border-bottom: 2px dashed #ccc;
            padding-bottom: 15px;
            margin-bottom: 20px;
        }

        .bill-footer {
            border-top: 2px dashed #ccc;
            padding-top: 15px;
            margin-top: 20px;
        }

        .table th {
            background: #f1f1f1;
        }

        .total-row th, .total-row td {
            font-weight: bold;
        }

        @media print {
            button {
                display: none;
            }
        }
    </style>
</head>
<body>

    <div class="bill-box">

        <!-- Header -->
        <div class="bill-header text-center">
            <h3 class="mb-0">🧾 Tax Invoice</h3>
            <small>Order Bill</small>
        </div>

        <!-- Kitchen & Order Info -->
        <div class="row mb-3">
            <div class="col-md-6 text-start">
                <h5>Roti Route</h5>
                <p class="mb-0">Ahmedabad, India</p>
                <p class="mb-0">support@rotiroute.com</p>
                <p>+91 99999 88888</p>
            </div>
            <div class="col-md-6 text-md-end">
                <p>
                    <span>Order ID:</span>
                    <strong><span id="lblorderid" runat="server">0</span></strong><br />
                    <span>Date:</span> <span id="orderDate" runat="server"></span>
                    <br>
                    <strong>Payment Status:</strong>
                    <span class="badge bg-success" runat="server" id="paid">Paid</span>
                </p>
            </div>
        </div>

        <!-- Customer Info -->
        <div class="col-md-6">
            <h6><strong>Bill To:</strong></h6>

            <p class="mb-1"><span>Name:</span><span id="lblname" runat="server"></span></p>
            <p class="mb-1"><span>Mobile:</span><span id="lblmobile" runat="server"></span></p>
            <p><span>Address:</span><span id="lbladdress" runat="server"></span></p>
        </div>

        <!-- Order Items -->
        <div class="table-responsive">
            <table class="table table-bordered text-center">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Item</th>
                        <th>Qty</th>
                        <th>Price (₹)</th>
                        <th>Total (₹)</th>
                    </tr>
                </thead>
                <tbody id="billItems">
                    <asp:Repeater ID="Repeater1" runat="server">
                     <ItemTemplate>
                    <tr>
                        <td><%#Container.ItemIndex+1 %></td>
                        <td><%#Eval("FoodTitle") %></td>
                        <td class="qty"><%#Eval("Qty") %></td>
                        <td class="price"><%#Eval("Price") %></td>
                        <td class="item-total"><%#Eval("Totalamount") %></td>
                    </tr>
                     </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </div>

        <!-- Totals -->
        <div class="row justify-content-end">
            <div class="col-md-5">
                <table class="table">
                    <tr>
                        <th>Sub Total</th>
                        <td class="text-end">₹ <span id="subTotal" runat="server">0</span></td>
                    </tr>
                    <tr>
                        <th>Discount</th>
                        <td class="text-end"> <span id="gst" runat="server">0</span></td>
                    </tr>
                    <tr class="total-row">
                        <th>Grand Total</th>
                        <td class="text-end"> <span id="grandTotal" runat="server">0</span></td>
                    </tr>
                </table>
            </div>
        </div>

        <!-- Footer -->
        <div class="bill-footer text-center">
            <p class="mb-1"><strong>Thank you for your order!</strong></p>
            <small>This is a computer generated customer bill.</small><br>
            <button class="btn btn-success mt-2" onclick="window.print()">Print Bill</button>
        </div>

    </div>

    <!-- JavaScript 
    <script>
        document.getElementById("orderDate").innerText =
            new Date().toLocaleDateString('en-IN');

        let subTotal = 0;

        document.querySelectorAll("#billItems tr").forEach(row => {
            let qty = parseFloat(row.querySelector(".qty").innerText);
        let price = parseFloat(row.querySelector(".price").innerText);
        let total = qty * price;

        row.querySelector(".item-total").innerText = total.toFixed(2);
        subTotal += total;
        });

        let gst = subTotal * 0.05;
        let grandTotal = subTotal + gst;

        document.getElementById("subTotal").innerText = subTotal.toFixed(2);
        document.getElementById("gst").innerText = gst.toFixed(2);
        document.getElementById("grandTotal").innerText = grandTotal.toFixed(2);
    </script>-->
</body>
</html>
