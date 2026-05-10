<%
    // end sesson
    if (session != null) {
        session.invalidate();
    }

    // back to login
    response.sendRedirect("login.jsp");
%>
