<%@page import="action.Dbconnection"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <title>Profit Maximisation</title>
        <meta charset="utf-8">

        <link rel="stylesheet" href="css/style.css" type="text/css" media="all">
        <link rel="icon" href="images/services04.jpg" type="image/x-icon">


    </head>
    <body>

        <style>



        </style>    
        <div class="spinner"></div>

        <div id="bgStretch"><img src="images/bg1.jpg" alt=""></div>

        <div class="extra">

            <div class="main1"></div>
            <div class="main2">

                <header>
                    <div class="txt1">A Profit Maximization Scheme</div>
                    <div class="txt2">with Guaranteed Quality of Service in Cloud Computing</div>
                </header>

                <div class="menu_splash">
                    <ul id="menu_splash">
                        <li class="nav1"><a href="bsp.jsp#!/page_BSPHOME"><span class="txt1">Home</span><span class="txt2">BSP</span><div class="over1"></div><span class="over2"></span></a></li>
                        <li class="nav2"><a href="bsp.jsp#!/page_INFRAPOLICY"><span class="txt1">Infrastructure</span><span class="txt2">Resource Access</span><div class="over1"></div><span class="over2"></span></a></li>
                        <li class="nav3"><a href="bsp.jsp#!/page_CLIENTTERMS"><span class="txt1">Customer</span><span class="txt2">Policy Terms</span><div class="over1"></div><span class="over2"></span></a></li>
                        <li class="nav4"><a href="bsp.jsp#!/page_CLIENTREQUEST"><span class="txt1">Customer</span><span class="txt2">Request Access</span><div class="over1"></div><span class="over2"></span></a></li>
                        <li class="nav6"><a href="index.jsp#!/page_BSPLOGIN"><span class="txt1">Log out</span><span class="txt2">BSP</span><div class="over1"></div><span class="over2"></span></a></li>    
                    </ul>
                </div>

                <!--content -->
                <article id="content">

                    <ul>
                        <li id="page_SPLASH"></li>

                        <li id="page_ABSTRACT">
                            <a href="#!/page_SPLASH" class="close"><span class="over"></span><span class="txt1">back</span><span class="x1"></span></a>    
                            <div class="box">

                                <br><h2>Abstract</h2>

                                <div class="scroll-pane"><div>
                                        <br><br><br>
                                        <p class="text" style="font-size: medium;text-align: justify">
                                            As an effective and efficient way to provide computing resources and services to customers on demand, cloud computing
                                            has become more and more popular. From cloud service providers? perspective, profit is one of the most important considerations, and
                                            it is mainly determined by the configuration of a cloud service platform under given market demand. However, a single long-term
                                            renting scheme is usually adopted to configure a cloud platform, which cannot guarantee the service quality but leads to serious
                                            resource waste. In this paper, a double resource renting scheme is designed firstly in which short-term renting and long-term renting
                                            are combined aiming at the existing issues. This double renting scheme can effectively guarantee the quality of service of all requests
                                            and reduce the resource waste greatly. Secondly, a service system is considered as an M/M/m+D queuing model and the performance
                                            indicators that affect the profit of our double renting scheme are analyzed, e.g., the average charge, the ratio of requests that need
                                            temporary servers, and so forth. Thirdly, a profit maximization problem is formulated for the double renting scheme and the optimized
                                            configuration of a cloud platform is obtained by solving the profit maximization problem. Finally, a series of calculations are conducted
                                            to compare the profit of our proposed scheme with that of the single renting scheme. The results show that our scheme can not only
                                            guarantee the service quality of all requests, but also obtain more profit than the latter
                                        </p>
                                    </div></div>
                            </div>
                        </li>

                        <li id="page_BSPHOME">
                            <a href="#!/page_SPLASH" class="close"><span class="over"></span><span class="txt1">Exit</span><span class="x1"></span></a>  
                            <div class="box">
                                <div class="col1">

                                    <h2>Services List</h2>

                                    <div class="col3">
                                        <ul class="ul1">
                                            <li><a href="bsp.jsp?#!/page_CLIENTREQUEST">Access Customer Request</a></li>
                                            <li><a href="bsp.jsp#!/page_INFRAPOLICY">Infrastructure Resources</a></li>
                                            <li><a href="bsp.jsp#!/page_CLIENTTERMS">Customer Policy Terms</a></li>
                                            <li><a href="index.jsp#!/page_BSPLOGIN">Log Out</a></li>                                                                        
                                        </ul> 
                                    </div>

                                    <div class="clear"></div>
                                    
                                    <div class="clear"></div>

                                </div>
                                <div class="col0"></div>
                                <div class="col2">

                                    <h2 style="margin-left: 250px">Bsp Home</h2>

                                    <div style="background-image: url('images/bsphome.jpg');margin-left: 80px;height: 425px;width: 424px"></div>


                                </div>
                                <div class="clear"></div>
                            </div>
                        </li>


                        <li id="page_CLIENTREQUEST">
                            <a href="#!/page_BSPHOME" class="close"><span class="over"></span><span class="txt1">back</span><span class="x1"></span></a>  
                            <div class="box">

                                <div class="col2" style="margin-left: 60px">

                                    <h2 style="margin-left: 250px;font-weight: bold">BSP Access for Client Request</h2><br>

                                    <div style="margin-left: 40px;height: 300px;width: 820px;">
                                        <table style="margin-left: -130px;width: 960px">
                                            <tr style="border: solid 1px;font-size: 20px;color: white;font-family: monospace;font-weight: bold;">
                                                <td style="text-align: center;height: 40px">UserName</td>
                                                <td style="text-align: center;">FileName</td>
                                                <td style="text-align: center;">Id</td>
                                                <td style="text-align: center;">Size</td>
                                                <td style="text-align: center;">File_key</td>
                                                <td style="text-align: center;">Date</td>
                                                <td style="text-align: center;">BSP</td>
                                                <td style="text-align: center;">ISP</td>
                                                <td style="text-align: center;">Request</td></tr>
                                                <%

                                                    //String name = session.getAttribute("UID").toString();
                                                    String id,name, filename, date, size, file_key, broker, server = null;
                                                    String sql1 = "select * from tblfile ";
                                                    Connection con1 = Dbconnection.getcon();
                                                    Statement st1 = con1.createStatement();
                                                    ResultSet rs1 = st1.executeQuery(sql1);
                                                    while (rs1.next()) {
                                                        name = rs1.getString("file_owner");
                                                        filename = rs1.getString("file_name");
                                                        file_key = rs1.getString("file_key");
                                                        date = rs1.getString("date");
                                                        size = rs1.getString("size");
                                                        id = rs1.getString("id");
                                                        broker = rs1.getString("broker");
                                                        server = rs1.getString("server");
                                                %>
                                            <tr style="border: solid 1px;font-size: 15px;color: white;font-family: monospace;font-weight: bold;">
                                                <td style="height: 20px;text-align: center"><%=name%></td>
                                                <td style="text-align: center"><%=filename%></td>
                                                <td style="text-align: center;"><%=id%></td>
                                                <td style="text-align: center;"><%=size%></td>
                                                <td style="text-align: center;"><%=file_key%></td>
                                                <td style="text-align: center;"><%=date%></td>
                                                <td style="text-align: center;"><%=broker%></td>
                                                <td style="text-align: center;"><%=server%></td>
                                                <td style="text-align: center;"><a href="updatebroker.jsp?<%=filename%>,<%=name%>">Send</a></td></tr>
                                                <%
                                                    }
                                                %>

                                        </table>
                                    </div>
                                </div>
                                <div class="clear"></div>
                            </div>
                        </li>


                        <li id="page_INFRAPOLICY">
                            <a href="#!/page_BSPHOME" class="close"><span class="over"></span><span class="txt1">back</span><span class="x1"></span></a>  
                            <div class="box">

                                <div class="col2" style="margin-left: 60px;width: 820px;">

                                    <h2 style="margin-left: 270px;font-weight: bold;color: white">BSP Access Gateway </h2><br>

                                    <div style="margin-left: 40px;height: 300px;width: 820px;">
                                        <div style="height: 400px;width: 820px;overflow: auto">
                                        <table style="margin-left: -130px;width: 960px">
                                            <tr style="border: solid 1px;font-size: 20px;color: white;font-family: monospace;font-weight: bold;">
                                                <td style="text-align: center;height: 40px">UserName</td>
                                                <td style="text-align: center;">FileName</td>
                                                <td style="text-align: center;">Id</td>
                                                <td style="text-align: center;">Size</td>
                                                <td style="text-align: center;">File_key</td>
                                                <td style="text-align: center;">Date</td>
                                                <td style="text-align: center;">Pack</td>
                                                <td style="text-align: center;">Cost</td>
                                                <td style="text-align: center;">Policy</td>
                                                <td style="text-align: center;">BSP</td>
                                                <td style="text-align: center;">ISP</td>
                                                <td style="text-align: center;">Trigger</td></tr>
                                                <%

                                                    //String name = session.getAttribute("UID").toString();
                                                    String id1,name1, filename1, date1, size1, file_key1, broker1, server1,pack1,cost1,policy1 = null;
                                                    String sql = "select * from tblfile where broker='Permitted' and pack!='Null'";
                                                    Connection con = Dbconnection.getcon();
                                                    Statement st = con.createStatement();
                                                    ResultSet rs = st.executeQuery(sql);
                                                    while (rs.next()) {
                                                        name1 = rs.getString("file_owner");
                                                        filename1 = rs.getString("file_name");
                                                        file_key1 = rs.getString("file_key");
                                                        date1 = rs.getString("date");
                                                        size1 = rs.getString("size");
                                                        pack1 = rs.getString("pack");
                                                        cost1 = rs.getString("cost");
                                                        policy1 = rs.getString("policy");
                                                        id1 = rs.getString("id");
                                                        broker1 = rs.getString("broker");
                                                        server1 = rs.getString("server");
                                                %>
                                            <tr style="border: solid 1px;font-size: 15px;color: white;font-family: monospace;font-weight: bold;">
                                                <td style="height: 20px;text-align: center"><%=name1%></td>
                                                <td style="text-align: center" width='10%'><%=filename1%></td>
                                                <td style="text-align: center;" width='5%'><%=id1%></td>
                                                <td style="text-align: center;"><%=size1%></td>
                                                <td style="text-align: center;" width='15%'><%=file_key1%></td>
                                                <td style="text-align: center;" width='9%'><%=date1%></td>
                                                <td style="text-align: center;" width='9%'><%=pack1%></td>
                                                <td style="text-align: center;" width='9%'><%=cost1%></td>
                                                <td style="text-align: center;" width='9%'><%=policy1%></td>
                                                <td style="text-align: center;"><%=broker1%></td>
                                                <td style="text-align: center;"><%=server1%></td>
                                                <td style="text-align: center;"><a href="setinfra.jsp?<%=filename1%>,<%=name1%>,<%=id1%>,<%=pack1%>,<%=cost1%>,<%=policy1%>#!/page_CHECK">Request</a></td></tr>
                                                <%
                                                    }
                                                %>
</div>
                                        </table>
                                    </div>
                                </div>
                                <div class="clear"></div>
                            </div>
                        </li>
                        
                        
                        <li id="page_CLIENTTERMS">
                            <a href="#!/page_BSPHOME" class="close"><span class="over"></span><span class="txt1">back</span><span class="x1"></span></a>  
                            <div class="box">
                                 <div class="col1">

                                    <h2>Services List</h2>

                                    <div class="col3">
                                        <ul class="ul1">
                                            <li><a href="bsp.jsp?#!/page_CLIENTREQUEST">Access Customer Request</a></li>
                                            <li><a href="bsp.jsp#!/page_INFRAPOLICY">Infrastructure Resources</a></li>
                                            <li><a href="bsp.jsp#!/page_CLIENTTERMS">Customer Policy Terms</a></li>
                                            <li><a href="index.jsp#!/page_BSPLOGIN">Log Out</a></li>                                                                        
                                        </ul> 
                                    </div>

                                    <div class="clear"></div>
                                    
                                    <div class="clear"></div>

                                </div>
                                <div class="col0"></div>
                                <div class="col2">

                                    <h2>Infrastructure Storage for Customer Policy Terms</h2>

                                    <div class="scroll-pane"><div>

                                            <p class="h3">Amazon Web Services</p>

                                            <img src="images/amazon.jpg" alt="" class="left img1">
                                            <p class="h3">Total Storage</p>
                                            <p class="text">500TB</p>
                                            <p class="h3">Available Storage</p>
                                            <p class="text">450TB</p>
                                            <div class="clear"></div>
                                            <p class="text">
                                                Amazon Web Services, a collection of remote computing services, also called web services, make up a cloud-computing platform offered by Amazon.com. These services operate from 11 geographical regions across the world.
                                                Amazon Web Services offers reliable, scalable, and inexpensive cloud computing services. Free to join, pay only for what you use.
                                                Amazon Web Services offers a complete set of infrastructure and application services that enable you to run virtually everything in the cloud.</p>
                                            
                                            <br><br><p class="h3">Widows Azure</p>

                                            <img src="images/azure1.jpg" alt="" class="left img1">
                                            <p class="h3">Total Storage</p>
                                            <p class="text">800TB</p>
                                            <p class="h3">Available Storage</p>
                                            <p class="text">600TB</p>
                                            <div class="clear"></div>
                                            <p class="text">
                                                Microsoft Azure is an open, flexible, enterprise-grade cloud computing platform. Move faster, do ... Deploy Windows client apps in the cloud, run on any device.
                                                Windows Azure Virtual Machines comprise the Infrastructure as a Service (IaaS) offering from Microsoft for their public cloud.
                                                Microsoft Azure for DreamSpark gets you started with the services you need to ... NET services and mobile applications for Windows Phone, iOS and Android.</p>
                                            
                                            <br><br><p class="h3">RackSpace</p>

                                            <img src="images/rackspace.jpg" alt="" class="left img1">
                                            <p class="h3">Total Storage</p>
                                            <p class="text">1000TB</p>
                                            <p class="h3">Available Storage</p>
                                            <p class="text">835TB</p>
                                            <div class="clear"></div>
                                            <p class="text">
                                                Rackspace Inc. is a managed cloud computing company based in Windcrest, Texas, USA, a suburb of San Antonio, Texas.
                                                At Rackspace, a love for startups is part of our DNA. Let the Rackspace Startup Program help you make your dent in the universe.
                                                VMware Inc. and Rackspace Inc. have teamed up together to create a new, interoperable OpenStack cloud platform that was unveiled at #VMworld 2015 yesterday.
                                                </p>



                                        </div></div>
                                </div>
                                <div class="clear"></div>
                            </div>
                        </li>
                        
                    </ul>
                </article>
                <!--content end -->

            </div>

            <footer>
                <nav class="menu">
                    <ul id="menu">
                        <li class="nav1"><a href="bsp.jsp#!/page_BSPHOME"><span class="over1"><span class="over2"></span></span><span class="txt1">Home</span><span class="txt2">Home</span></a></li>
                        <li class="nav2"><a href="bsp.jsp#!/page_INFRAPOLICY"><span class="over1"><span class="over2"></span></span><span class="txt1">Infrastructure Resources</span><span class="txt2">Infrastructure Resources</span></a></li>
                        <li class="nav3"><a href="bsp.jsp#!/page_CLIENTTERMS"><span class="over1"><span class="over2"></span></span><span class="txt1">Customer Policy Terms</span><span class="txt2">Customer Policy Terms</span></a></li>
                        <li class="nav4"><a href="bsp.jsp#!/page_CLIENTREQUEST"><span class="over1"><span class="over2"></span></span><span class="txt1">Customer Request</span><span class="txt2">Customer Request</span></a></li>
                        <li class="nav6"><a href="index.jsp#!/page_BSPLOGIN"><span class="over1"><span class="over2"></span></span><span class="txt1">Logout</span><span class="txt2">Logout</span></a></li>
                    </ul>
                </nav>
                <div class="bot1">

                    <div hidden class="copyright">Copyright (c) 2014. Company Name Here.&nbsp;&nbsp;|&nbsp;&nbsp;<a href="#!/page_PRIVACY">Privacy policy</a></div> 
                    <div hidden class="copyright">Developed by <a href="http://www.metamorphozis.com" title="Free css Templates" class="metamorph">free css templates</a></div>
                    <div class="tola">
                    </div> 
                </div>
            </footer>





        </div>
        <script type="text/javascript" src="js/main.js"></script>
        <script type="text/javascript" src="js/script.js"></script>

    </body>
</html>

