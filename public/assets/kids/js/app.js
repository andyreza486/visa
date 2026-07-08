define([
  'jquery',
  'service/qiscus',
  'service/route',
  'service/emitter',
  'service/content',
  'pages/login',
  'pages/chat-list',
  'pages/chat',
  'pages/users',
  'pages/create-group',
  'pages/profile',
  'pages/room-info',
], function (
  $,
  qiscus,
  route,
  emitter,
  $content,
  LoginPage,
  ChatListPage,
  ChatPage,
  UserPage,
  CreateGroupPage,
  Profile,
  RoomInfoPage
) {
  window.route = route
  window.qiscus = qiscus
  var routes = [
    LoginPage,
    ChatListPage,
    ChatPage,
    UserPage,
    CreateGroupPage,
    Profile,
    RoomInfoPage
  ]

  $content.html(LoginPage);
  //alert(!qiscus.isLogin);
  if (!qiscus.isLogin) {
    route.replace('/login');
	
	var userId = $('#user-id').val()
	var username = $('#username').val()
	var userKey = $('#user-key').val()
	qiscus.setUser(userId, userKey, username);
	
	var request = new XMLHttpRequest()
	request.open('POST', 'https://api.fhnid.com/telemed/setOnlineStatus', true)
	request.setRequestHeader("Content-Type", "application/json;charset=UTF-8");
	request.send(JSON.stringify({ "status": "1", "username": userId }));
	
	//alert("masuk sini");
  }
  //else{
//	  alert("masuk situ");
  //}

  emitter.on('qiscus::login-success', function () {
    route.replace('/chat')
    localStorage.setItem('authdata', JSON.stringify(qiscus.userData))
  })
  emitter.on('route::change', function (location) {
    var content = routes.find(function (page) {
      return page.path === location.pathname
    })
    $content.html(content(location.state))
  })

  $('.widget-container').on('click', 'button.close-btn', function (event) {
    event.preventDefault()
    $('.widget-container').slideUp()
  })
  $('.toggle-widget-btn').on('click', function (event) {
    event.preventDefault()
    $('.widget-container').slideDown()
  })

  if (localStorage['authdata'] != null) {
    var authdata = JSON.parse(localStorage['authdata'])
    qiscus.setUserWithIdentityToken({ user: authdata })
  }
})
