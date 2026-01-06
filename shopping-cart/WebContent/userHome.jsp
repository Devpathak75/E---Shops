<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page
	import="com.dev.service.impl.*, com.dev.service.*,com.dev.beans.*,java.util.*,javax.servlet.ServletOutputStream,java.io.*"%>
<!DOCTYPE html>
<html>
<head>
<title>E-Shop</title>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="stylesheet"
	href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
<link rel="stylesheet" href="css/changes.css">
<script
	src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
<script
	src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>
</head>
<body style="background-color: #F0FFF0;">

	<%
	/* Checking the user credentials */
	String userName = (String) session.getAttribute("username");
	String password = (String) session.getAttribute("password");

	if (userName == null || password == null) {

		response.sendRedirect("login.jsp?message=Session Expired, Login Again!!");
	}

	ProductServiceImpl prodDao = new ProductServiceImpl();
	List<ProductBean> products = new ArrayList<ProductBean>();

	String search = request.getParameter("search");
	String type = request.getParameter("type");
	String message = "All Products";
	if (search != null) {
		products = prodDao.searchAllProducts(search);
		message = "Showing Results for '" + search + "'";
	} else if (type != null) {
		products = prodDao.getAllProductsByType(type);
		message = "Showing Results for '" + type + "'";
	} else {
		products = prodDao.getAllProducts();
	}
	if (products.isEmpty()) {
		message = "No items found for the search '" + (search != null ? search : type) + "'";
		products = prodDao.getAllProducts();
	}
	%>

	<jsp:include page="header.jsp" />

	<div class="text-center"
		style="color: black; font-size: 14px; font-weight: bold;"><%=message%></div>
	<!-- <script>document.getElementById('mycart').innerHTML='<i data-count="20" class="fa fa-shopping-cart fa-3x icon-white badge" style="background-color:#333;margin:0px;padding:0px; margin-top:5px;"></i>'</script>
 -->
	<!-- Start of Product Items List -->
	<div class="container">
		<div class="row text-center">

			<%
			for (ProductBean product : products) {
				int cartQty = new CartServiceImpl().getCartItemCount(userName, product.getProdId());
			%>
			<div class="col-sm-4" style='height: 350px;'>
				<div class="thumbnail">
					<img src="./ShowImage?pid=<%=product.getProdId()%>" alt="Product"
						style="height: 150px; max-width: 180px">
					<p class="productname"><%=product.getProdName()%>
					</p>
					<%
					String description = product.getProdInfo();
					description = description.substring(0, Math.min(description.length(), 100));
					%>
					<p class="productinfo"><%=description%>..
					</p>
					<p class="price">
						Rs
						<%=product.getProdPrice()%>
					</p>
					<form method="post">
						<%
						if (cartQty == 0) {
						%>
						<button type="submit"
							formaction="./AddtoCart?uid=<%=userName%>&pid=<%=product.getProdId()%>&pqty=1"
							class="btn btn-success">Add to Cart</button>
						&nbsp;&nbsp;&nbsp;
						<button type="submit"
							formaction="./AddtoCart?uid=<%=userName%>&pid=<%=product.getProdId()%>&pqty=1"
							class="btn btn-primary">Buy Now</button>
						<%
						} else {
						%>
						<button type="submit"
							formaction="./AddtoCart?uid=<%=userName%>&pid=<%=product.getProdId()%>&pqty=0"
							class="btn btn-danger">Remove From Cart</button>
						&nbsp;&nbsp;&nbsp;
						<button type="submit" formaction="cartDetails.jsp"
							class="btn btn-success">Checkout</button>
						<%
						}
						%>
					</form>
					<br />
				</div>
			</div>

			<%
			}
			%>

		</div>
	</div>
	<!-- ENd of Product Items List -->

<!-- Chatbot section -->
<div id="chatbot" style="width:100%;max-width:600px;margin:30px auto;border:1px solid #ccc;background:#fff;z-index:1;padding:10px;border-radius:10px;box-shadow:0 0 10px rgba(0,0,0,0.1);">
  <h4 style="margin-top:0;">Need Help?</h4>
  <div id="chatlog" style="height:280px;overflow:auto;border:1px solid #ddd;padding:5px;margin-bottom:5px;font-size:14px;"></div>
  <input type="text" id="chatInput" placeholder="Ask something..." style="width:75%;padding:5px;" />
  <button onclick="sendChat()" style="width:20%;padding:5px;">Send</button>
</div>

<script>
  function sendChat() {
    const input = document.getElementById("chatInput");
    const log = document.getElementById("chatlog");
    const msg = input.value.trim();
    if (!msg) return;

    log.innerHTML += "<div><b>User:</b> " + msg + "</div>";

    let reply = "I'm here to assist!";
    const q = msg.toLowerCase();

    if (q.includes("price")) reply = "Prices are shown under each product.";
    else if (q.includes("hello")) reply = "Hello, how can I help you today?";
    else if (q.includes("products")) reply = "You can check the products above and from category options.";
    else if (q.includes("Product")) reply = "You can check the product above and from category options.";
    else if (q.includes("recommended")) reply = "You can check the recommended products in the category section.";
    else if (q.includes("buy")) reply = "Use 'Add to Cart' or 'Buy Now' to purchase.";
    else if (q.includes("remove")) reply = "Use 'Remove From Cart' to delete items.";
    else if (q.includes("checkout")) reply = "Click the 'Checkout' button to place your order.";
    else if (q.includes("help")) reply = "You can ask me about shopping, cart, or orders.";
    else if (q.includes("cart")) reply = "View your cart by clicking on the cart icon in the header.";
    else if (q.includes("offers")) reply = "Currently, all products are listed at discounted prices.";
    else if (q.includes("discount")) reply = "Special discounts are shown on the product card.";
    else if (q.includes("contact")) reply = "You can reach support at pdev7169@gmail.com.";
    else if (q.includes("login")) reply = "Already logged in! You’re in your dashboard now.";
    else if (q.includes("register")) reply = "New users can register using the Register option.";
    else if (q.includes("track")) reply = "Tracking is available after placing your order.";
    else if (q.includes("order")) reply = "Go to your profile to view past orders.";
    else if (q.includes("profile")) reply = "Click on the profile icon in the top menu to view or edit your details.";
    else if (q.includes("payment")) reply = "Payments are handled securely at checkout using various options.";
    else if (q.includes("thankyou")) reply = "You're welcome!";
    else if (q.includes("thank you")) reply = "You're welcome!";
    else if (q.includes("thanks")) reply = "You're welcome!";
    else if (q.includes("by")) reply = "Bye bye, have a nice day!";
    else if (q.includes("hi")) reply = "Hi there! How can I assist you today?";
    else if (q.includes("hey")) reply = "Hey! Welcome to our shop.";
    else if (q.includes("shop")) reply = "This is your one-stop shop for all products.";
    else if (q.includes("store")) reply = "Our store has a wide range of products.";
    else if (q.includes("available")) reply = "Yes, availability is shown under each product.";
    else if (q.includes("stock")) reply = "Stock details are updated in real time.";
    else if (q.includes("out of stock")) reply = "If something is out of stock, it will be marked on the product page.";
    else if (q.includes("categories")) reply = "You can browse products by categories listed on top.";
    else if (q.includes("category")) reply = "Choose a category to filter products easily.";
    else if (q.includes("electronics")) reply = "Electronics are available in the electronics category.";
    else if (q.includes("clothes")) reply = "We have a wide range of clothes available in fashion category.";
    else if (q.includes("fashion")) reply = "Check our fashion category for the latest styles.";
    else if (q.includes("men")) reply = "Men’s fashion is available in the fashion category.";
    else if (q.includes("women")) reply = "Women’s fashion is available in the fashion category.";
    else if (q.includes("kids")) reply = "We have toys and clothes for kids too.";
    else if (q.includes("new")) reply = "Check the 'New Arrivals' section for the latest products.";
    else if (q.includes("latest")) reply = "Latest products are listed in 'New Arrivals'.";
    else if (q.includes("trending")) reply = "Trending products are shown in the homepage section.";
    else if (q.includes("popular")) reply = "Popular products are shown in the recommendations.";
    else if (q.includes("bestseller")) reply = "Bestsellers are tagged on the product cards.";
    else if (q.includes("hot")) reply = "Hot deals are displayed in the deals section.";
    else if (q.includes("deal")) reply = "You can find ongoing deals under the 'Deals' section.";
    else if (q.includes("sale")) reply = "Ongoing sales are displayed on the homepage.";
    else if (q.includes("delivery")) reply = "Delivery details are available during checkout.";
    else if (q.includes("shipping")) reply = "We offer fast and secure shipping.";
    else if (q.includes("return")) reply = "You can return products within 7 days of delivery.";
    else if (q.includes("refund")) reply = "Refunds are processed within 5–7 working days.";
    else if (q.includes("replace")) reply = "Replacement is available if the product is damaged or defective.";
    else if (q.includes("exchange")) reply = "Exchange options are available for selected products.";
    else if (q.includes("support")) reply = "Our support team is available 24/7 via email.";
    else if (q.includes("service")) reply = "Customer service is always here to help.";
    else if (q.includes("complaint")) reply = "You can raise complaints via the contact form.";
    else if (q.includes("feedback")) reply = "We value your feedback. Please share it through your profile.";
    else if (q.includes("review")) reply = "You can add reviews after purchasing products.";
    else if (q.includes("ratings")) reply = "Product ratings are shown below the product name.";
    else if (q.includes("gift")) reply = "Gift options are available during checkout.";
    else if (q.includes("voucher")) reply = "Apply vouchers in the checkout page.";
    else if (q.includes("coupon")) reply = "Coupons can be applied in your cart.";
    else if (q.includes("wishlist")) reply = "You can add products to your wishlist to buy later.";
    else if (q.includes("save")) reply = "Saved products are stored in your wishlist.";
    else if (q.includes("offers today")) reply = "Today’s offers are available on the homepage.";
    else if (q.includes("today deal")) reply = "Today’s special deals are highlighted in red tags.";
    else if (q.includes("emi")) reply = "EMI options are available for some products at checkout.";
    else if (q.includes("credit card")) reply = "We accept payments through credit cards.";
    else if (q.includes("debit card")) reply = "We accept payments through debit cards.";
    else if (q.includes("upi")) reply = "UPI payments are accepted securely.";
    else if (q.includes("net banking")) reply = "We accept all net banking options.";
    else if (q.includes("cod")) reply = "Cash on delivery is available on selected products.";
    else if (q.includes("secure")) reply = "All payments are completely secure and encrypted.";
    else if (q.includes("safe")) reply = "Your data and payments are safe with us.";
    else if (q.includes("location")) reply = "We deliver to most locations in India.";
    else if (q.includes("international")) reply = "International shipping is available on selected products.";
    else if (q.includes("delivery time")) reply = "Delivery time is shown before placing the order.";
    else if (q.includes("fast")) reply = "We provide express delivery on selected items.";
    else if (q.includes("slow")) reply = "If delivery is slow, you can track your order status.";
    else if (q.includes("track order")) reply = "Use the tracking option in your profile to track orders.";
    else if (q.includes("order status")) reply = "Your order status is available in your profile.";
    else if (q.includes("cancel order")) reply = "Orders can be canceled within 24 hours of placing.";
    else if (q.includes("change address")) reply = "You can update your address before checkout.";
    else if (q.includes("update details")) reply = "Profile details can be updated in your account.";
    else if (q.includes("logout")) reply = "You can log out using the logout option in the menu.";
    else if (q.includes("account")) reply = "Manage your account details from the profile page.";
    else if (q.includes("register problem")) reply = "If you face issues in registration, contact support.";
    else if (q.includes("password")) reply = "You can reset your password using the 'Forgot Password' option.";
    else if (q.includes("forgot")) reply = "If you forgot your password, use 'Forgot Password'.";
    else if (q.includes("login problem")) reply = "If login fails, check your credentials or reset password.";
    else if (q.includes("security")) reply = "We follow strict security policies to protect your data.";
    else if (q.includes("policy")) reply = "Our privacy policy is available at the bottom of the page.";
    else if (q.includes("terms")) reply = "Terms and conditions are available on our website.";
    else if (q.includes("legal")) reply = "You can find legal information in our policy section.";
    else if (q.includes("about")) reply = "We are an online shopping platform providing the best deals.";
    else if (q.includes("company")) reply = "Our company is committed to customer satisfaction.";
    else if (q.includes("mission")) reply = "Our mission is to make shopping easy and affordable.";
    else if (q.includes("vision")) reply = "Our vision is to be the leading online shopping platform.";
    else if (q.includes("team")) reply = "We are a team of passionate people working for you.";
    else if (q.includes("owner")) reply = "The company is managed by a dedicated team of professionals.";
    else if (q.includes("founder")) reply = "Our founders built this platform to make shopping better.";
    else if (q.includes("history")) reply = "We started with a vision to serve customers better.";
    else if (q.includes("story")) reply = "Our story began with a small shop, now a big platform.";
    else if (q.includes("happy")) reply = "We’re happy to serve you anytime.";
    else if (q.includes("good morning")) reply = "Good morning! Have a great day shopping.";
    else if (q.includes("good night")) reply = "Good night! Come back tomorrow for more shopping.";
    else if (q.includes("good evening")) reply = "Good evening! Check out our latest deals.";
    else if (q.includes("good afternoon")) reply = "Good afternoon! Hope you’re having a good day.";
    else if (q.includes("morning")) reply = "Good morning! How can I assist you?";
    else if (q.includes("bye")) reply = "Goodbye! Come back soon.";
    else if (q.includes("ok")) reply = "Okay! Let me know if you need more help.";
    else if (q.includes("fine")) reply = "Great! Glad to hear you’re doing fine.";
    else if (q.includes("how are you")) reply = "I’m doing great! How about you?";
    else if (q.includes("who are you")) reply = "I’m your shopping assistant chatbot.";
    else if (q.includes("what is your name")) reply = "I am your E-Shop assistant.";
    else if (q.includes("nice")) reply = "Thank you! Happy shopping!";
    else if (q.includes("great")) reply = "Awesome! Glad you think so.";
    else if (q.includes("cool")) reply = "Cool! Let me know what you’re looking for.";
    else if (q.includes("love")) reply = "We love having you here!";
    else if (q.includes("like")) reply = "Glad you like it!";
    else if (q.includes("id")) reply = "Your customer ID is shown in your profile.";
    else if (q.includes("membership")) reply = "Membership benefits are coming soon.";
    else if (q.includes("premium")) reply = "Premium users enjoy extra discounts.";
    else if (q.includes("loyalty")) reply = "We offer loyalty rewards for repeat customers.";
    else if (q.includes("points")) reply = "You can earn and redeem reward points.";


    log.innerHTML += "<div><b>Dev:</b> " + reply + "</div>";
    input.value = "";
    log.scrollTop = log.scrollHeight;
  }
</script>

	<%@ include file="footer.html"%>

</body>
</html>

<!-- Dev Deepak Pathak-->
