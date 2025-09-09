
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.Date" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Hello JSP</title>
<script>
    // Client-side clock
    function updateClientClock() {
        let now = new Date();
        document.getElementById("clientClock").innerHTML = now.toLocaleString();
    }
    setInterval(updateClientClock, 1000);

    // AJAX to fetch server-side time dynamically
    function updateServerClock() {
        fetch("time.jsp")  // calls another JSP that just prints server time
            .then(response => response.text())
            .then(data => {
                document.getElementById("serverClockDynamic").innerHTML = data;
            });
    }
    setInterval(updateServerClock, 1000);
</script>
</head>
<body onload="updateClientClock(); updateServerClock();">

    <h2>Welcome to JSP...!!</h2>

    <!-- Server-side fixed time -->
   
    <p><%= new Date() %></p>

    <!-- Client-side clock -->
   
    <p id="clientClock"></p>

    <!-- AJAX server-side clock -->
    
    <p id="serverClockDynamic"></p>

    <hr>

    <!-- JSP Declarations -->
    <%! 
        static String name="xyz";
        int x=5,y=7;
        int sum(int num1, int num2){
            return num1+num2;
        }
    %>

    <p>The name is : <%=name%></p>
    <p>The sum of <%=x%> and <%=y%> is <%=sum(x,y)%></p>
    <p><% out.println("Hello world<br>"); %></p>

    <!-- Star Pattern -->
    
    <%
        for(int i=0; i<5; i++){
            for(int j=0; j<i+1; j++){
                out.print("*");
            }
            out.print("<br>");
        }
    %>
	<!-- To check whether the number is even or odd -->
	<%
		if(x%2==0)
			out.println("Even");
		else
			out.println("Odd");
	%>



</body>
</html>
