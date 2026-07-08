$(document).ready
	(function() {

	if(cekSession()=="Ok") 
	{
		//showHide("1", "mainMenu");//
		$("#mainApp").load('api/menu2.php'); 
	}
	else { $("#mainApp").load('login.html'); return false; }

	function cekSession() 
	{
		var hasil="";
		$.ajax({url: "api/login.php", type: 'get', dataType: "json", data: "tipe=cek_session", async: false, success: function(j)
			{ var sMsg = j.Maryam[0].msg; if(sMsg=="x" || $.cookie('loginOK')==0) hasil = "Not Ok"; else hasil = "Ok"; }
		});
		return hasil;
	}
	
	//$('#mariaMenu*').off('click').on('click', menuClick);

	
});

function showHide(tipe, divId) 
{ if (tipe=="1") { document.getElementById(divId).style.display = "block"; } else if (tipe=="2") { document.getElementById(divId).style.display = "none"; } else alert("?"); }

function kombox(div, url)
{
	urlx = "api/easy-kombobox.php?action=" + url
	$("#"+div).select2();
	$.getJSON(urlx, function(data) {
		var output = "";
		$.each(data, function(key, val) {
				output += '<option value="' + val.fieldid + '" data-foo="">' + val.fieldname + '</option>';
		});
		$("#"+div).html(output);
	});
}

function buttonClick()
{
	var action = $(this).attr('mariaAction').split("~");
	
	if (action=="add") addData();
	else if (action=="save") simpan();
	else if (action=="save2") simpan2();
	else if (action=="hapus") hapus();
	else if (action=="search") search();
	else if (action=="add2") addData2();
	else if (action=="close") close();
	else if (action=="remove") remove();
	else alert(action);
}

function addData()
{
	showHide("1", "formAdd");
	$('#form1').form('clear');
	$('#formAdd').addClass('bounce animated').one('webkitAnimationEnd mozAnimationEnd MSAnimationEnd oanimationend animationend', function(){
			$(this).removeClass('bounce animated');
	});
}

function simpan()
{
	$.ajax({
		dataType: "json", type: "POST", url: urlSave, data: $("#form1").serialize(),
		success: function(j) { var sMsg = j.Maryam[0].msg; if(sMsg=="Sukses") { $('#grid1').datagrid('reload'); showHide("2", "formAdd"); } else alert(sMsg); },
		error: function(XMLHttpRequest, textStatus, errorThrown) { alert("some error"); }
	});
}

function hapus()
{
	$.ajax({
		dataType: "json", type: "POST", url: urlDelete, data: $("#form1").serialize(),
		success: function(j) { var sMsg = j.Maryam[0].msg; if(sMsg=="Sukses") { $('#grid1').datagrid('reload'); showHide("2", "formAdd"); } else alert(sMsg); },
		error: function(XMLHttpRequest, textStatus, errorThrown) { alert("some error"); }
	});
}

function uuid() {
  return 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'.replace(/[xy]/g, function(c) {
    var r = Math.random() * 16 | 0, v = c == 'x' ? r : (r & 0x3 | 0x8);
    return v.toString(16);
  });
}