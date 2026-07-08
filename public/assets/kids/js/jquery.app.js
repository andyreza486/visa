$(document).ready(function () {

	//$('#mariaMenu*').off('click').on('click', menuClick);

	function menuClick(e)
	{
		e.preventDefault();
		$("#maincontent").load($(this).attr('mariaPage')+".aspx?blqId="+$(this).attr('blqId'));
		/*
		if($.cookie('loginOK')==1) 
		{
			if ($(this).attr('mariaPage')=="logout")
			{
				$.LogOut();
			}
			else
			{
				//var pej = $(this).attr('mariaPage').split("~");
				//alert(pej[0]);
				$("#maincontent").load("pages/"+$(this).attr('mariaPage')+".html");
			}
		}
		else 
		{
			alert("masuk sini");//$("#lotResponse").load('login.php');
		}*/
		e.preventDefault();
	}
		
	//$( "#cook_username" ).text($.cookie('cook_username'));


	//$(document).ajaxError(function() { alert("Error"); });

	$(document).ajaxError(function(event, request, settings) {  alert( "xxxx : " + settings.url ); }); 
/*		
	$.LogOut = function () {
		$.ClearTheShit();
		//$( "#dUserInfo" ).html("Successfully logout!");
		//$( "#dTerminalID" ).html("Plesae login");				  
		$.ajax({  url: "api/login.php?tipe=logout"}).done(function() {  
			$("#mariaResponse").load('pages/login.html');
			$("#menuNavbar").load('pages/index.html');
		});
		
	}; 
*/
		//$.LogOut();
		
});

/*
$.ClearTheShit = function () {
		$.removeCookie('cook_officialname');	
		$.removeCookie('cook_titleid');	
		$.removeCookie('cook_userid');
		$.removeCookie('cook_username');
		$.removeCookie('loginOK');			
};
*/