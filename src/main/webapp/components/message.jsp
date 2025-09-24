<%
	String  mes=(String)session.getAttribute("login_user");
	if(mes!=null){
		%>
		<div class="alert alert-warning alert-dismissible fade show" role="alert">
		  <strong><%= mes%></strong>
		  <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
		</div>
<%
	}
	session.removeAttribute("login_user");
%>

<%
	String logmes=(String)session.getAttribute("log_error");
	if(logmes!=null){
		%>
		<div class="alert alert-warning alert-dismissible fade show" role="alert">
		  <strong><%= logmes%></strong>
		  <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
		</div>
<%
	}
	session.removeAttribute("log_error");
%>


<%
	String player_mes=(String)session.getAttribute("player_mes");
	if(player_mes!=null){
		%>
		<div class="alert alert-success alert-dismissible fade show" role="alert">
		  <strong><%= player_mes%></strong>
		  <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
		</div>
		<%
	}
	session.removeAttribute("player_mes");
%>


<%
	String player_del=(String)session.getAttribute("player_del");
	if(player_del!=null){
		%>
		<div class="alert alert-success alert-dismissible fade show" role="alert">
		  <strong><%= player_del%></strong>
		  <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
		</div>
		<%
	}
	session.removeAttribute("player_del");
%>



<%
	String coach_add=(String)session.getAttribute("coach_add");
	if(coach_add!=null){
		%>
		<div class="alert alert-success alert-dismissible fade show" role="alert">
		  <strong><%= coach_add%></strong>
		  <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
		</div>
		<%
	}
	session.removeAttribute("coach_add");
%>




<%
	String ut=(String)session.getAttribute("updateTraning");
	if(ut!=null){
		%>
		<div class="alert alert-success alert-dismissible fade show" role="alert">
		  <strong><%= ut%></strong>
		  <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
		</div>
		<%
	}
	session.removeAttribute("updateTraning");
%>






