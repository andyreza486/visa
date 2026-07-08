define([
  'jquery', 'service/route', 'service/content', 'service/qiscus',
  'service/html'
], function ($, route, $content, qiscus, html) {

//alert(usercode);

  function LoginPage(state) {
    // For some reason, jquery.on('submit') are very slow
    // and did not want to call qiscus.setUser
    document.addEventListener('submit', function (event) {
      if (event.target.id === 'LoginForm') {
        event.preventDefault()
        var userId = $('#user-id').val()
        var username = $('#username').val()
        var userKey = $('#user-key').val()
        qiscus.setUser(userId, userKey, username);
		
		var request = new XMLHttpRequest()
		request.open('POST', 'https://api.fhnid.com/telemed/setOnlineStatus', true)
		request.setRequestHeader("Content-Type", "application/json;charset=UTF-8");
		request.send(JSON.stringify({ "status": "1", "username": userId }));
      }
    })
	var fux = `
      <div class="LoginPage">
        <img src="img/logo.svg" class="logo" alt="qiscus-logo" />
        <form id="LoginForm">
          <div class="form-group">
            <label for="userId">User ID</label>
            <input id="user-id" type="text" name="user-id" value="${username_cs_telemed}" autocomplete="off" readonly />
          </div>
          <div class="form-group">
            <label for="username">Username</label>
            <input id="username" type="text" name="username" value="${usercode}" readonly autocomplete="off" />
          </div>
          <div class="form-group">
            <label for="user-key">User Key</label>
            <input id="user-key" type="password" name="user-key" value="${username_cs_telemed}" readonly />
          </div>
          <div class="form-group">
            <button type="submit" id="submit-login-btn">
              Start <i class="fas fa-arrow-right"></i>
            </button>
          </div>
        </form>
      </div>
    `
	
	return fux
	/*
    return html`
      <div class="LoginPage">
        <img src="img/logo.svg" class="logo" alt="qiscus-logo" />
        <form id="LoginForm">
          <div class="form-group">
            <label for="userId">User ID</label>
            <input id="user-id" type="text" name="user-id" value="usercode" autocomplete="off" />
          </div>
          <div class="form-group">
            <label for="username">Username</label>
            <input id="username" type="text" name="username" value="guest-101" autocomplete="off" />
          </div>
          <div class="form-group">
            <label for="user-key">User Key</label>
            <input id="user-key" type="password" name="user-key" value="passkey" />
          </div>
          <div class="form-group">
            <button type="submit" id="submit-login-btn">
              Start <i class="fas fa-arrow-right"></i>
            </button>
          </div>
        </form>
      </div>
    `*/
  }
  LoginPage.path = '/login'

  return LoginPage
})
