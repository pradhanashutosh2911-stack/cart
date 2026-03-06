<%@ page import="java.util.*" %>

<html>
<head>
<title>JSP Shopping Cart</title>
</head>

<body>

<h2>Shopping Cart</h2>

<form method="post">

Item:
<select name="item">
<option value="Laptop">Laptop</option>
<option value="Mobile">Mobile</option>
<option value="Headphones">Headphones</option>
<option value="Keyboard">Keyboard</option>
<option value="jersey">jersey</option>
<option value="speaker">speaker</option>
</select>

Quantity:
<input type="number" name="qty" min="1" required>

<input type="submit" value="Add to Cart">

</form>

<hr>

<%

HashMap<String,Integer> price = new HashMap<>();

price.put("Laptop",50000);
price.put("Mobile",20000);
price.put("Headphones",2000);
price.put("Keyboard",1000);
price.put("jersey",1000);
price.put("speaker",5000);

ArrayList<String[]> cart;

if(session.getAttribute("cart")==null)
{
    cart = new ArrayList<>();
}
else
{
    cart = (ArrayList<String[]>)session.getAttribute("cart");
}

String item = request.getParameter("item");
String qtyStr = request.getParameter("qty");

if(item!=null && qtyStr!=null)
{
    cart.add(new String[]{item,qtyStr});
}

session.setAttribute("cart",cart);

int grandTotal = 0;

%>

<h3>Items in Cart</h3>

<%

for(String[] c : cart)
{
    String i = c[0];
    int q = Integer.parseInt(c[1]);
    int p = price.get(i);
    int total = p * q;

    grandTotal += total;

%>

<p>

<b><%= i %></b> (Quantity: <%= q %>)<br>

Price per item: <%= p %><br>

Total price: <%= total %>

</p>

<hr>

<%
}
%>

<h3>Grand Total: <%= grandTotal %></h3>

</body>
</html>