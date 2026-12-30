<%@page import="action.Dbconnection"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%

    try{
    String infra = request.getParameter("infra");
    String fname = request.getParameter("fname");
    String name = request.getParameter("name");
    
    
    Connection con = Dbconnection.getcon();
    Statement st = con.createStatement();
    //int i = st.executeUpdate("insert into package (pack,cost,policy) values ('"+pack+"','"+cost+"','"+policy+"') where file_owner = '"+user+"'");
    st.executeUpdate("update tblfile set cloud='"+infra+"' where file_name = '"+fname+"' and file_owner='"+name+"'");
    con.close();
        response.sendRedirect("bsp.jsp?Request_Sent_to_Server#!/page_INFRAPOLICY");
    }
    catch(Exception e){
        e.printStackTrace();
        response.sendRedirect("bsp.jsp?Error#!/page_INFRAPOLICY");
    }
    
%>