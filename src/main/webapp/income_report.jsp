<%@ include file="header.jsp" %>
    <%@ page import="com.oceanview.resort.dao.ReportDAO" %>
        <%@ page import="java.math.BigDecimal" %>
            <%@ page import="java.time.LocalDate" %>

                <div class="container">
                    <h2>Monthly Income Report</h2>

                    <% int currentYear=LocalDate.now().getYear(); String selectedMonthStr=request.getParameter("month");
                        String selectedYearStr=request.getParameter("year"); int selectedMonth=(selectedMonthStr !=null)
                        ? Integer.parseInt(selectedMonthStr) : LocalDate.now().getMonthValue(); int
                        selectedYear=(selectedYearStr !=null) ? Integer.parseInt(selectedYearStr) : currentYear;
                        ReportDAO reportDAO=new ReportDAO(); BigDecimal
                        income=reportDAO.calculateMonthlyIncome(selectedMonth, selectedYear); %>

                        <form action="income_report.jsp" method="get"
                            style="background: rgba(255,255,255,0.5); padding: 20px; border-radius: 10px; margin-bottom: 20px;">
                            <div class="form-group" style="display: inline-block; width: auto; margin-right: 10px;">
                                <label for="month">Month</label>
                                <select id="month" name="month">
                                    <% String[] months={"January", "February" , "March" , "April" , "May" , "June"
                                        , "July" , "August" , "September" , "October" , "November" , "December" }; for
                                        (int i=0; i < 12; i++) { String selected=(i + 1==selectedMonth) ? "selected"
                                        : "" ; %>
                                        <option value="<%= i + 1 %>" <%=selected %>><%= months[i] %>
                                        </option>
                                        <% } %>
                                </select>
                            </div>

                            <div class="form-group" style="display: inline-block; width: auto; margin-right: 10px;">
                                <label for="year">Year</label>
                                <select id="year" name="year">
                                    <% for (int i=currentYear - 5; i <=currentYear + 1; i++) { String
                                        selected=(i==selectedYear) ? "selected" : "" ; %>
                                        <option value="<%= i %>" <%=selected %>><%= i %>
                                        </option>
                                        <% } %>
                                </select>
                            </div>

                            <button type="submit" class="btn">Calculate</button>
                        </form>

                        <div class="card">
                            <h3>Total Income for <%= months[selectedMonth - 1] %>
                                    <%= selectedYear %>
                            </h3>
                            <p style="font-size: 2.5rem; color: #28a745; font-weight: bold;">
                                $<%= income %>
                            </p>
                        </div>
                </div>

                <%@ include file="footer.jsp" %>