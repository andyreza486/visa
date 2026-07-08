/* globals QiscusSDKCore */
// This service is to bridge QiscusSDK with this sample app

define(['service/emitter'], function(emitter) {
  var Qiscus = QiscusSDKCore
  var qiscus = new QiscusSDKCore()

  //var appId = 'sdksample'
  var appId = 'fullerton-xlvlotxruri'
  // var appId = 'apptest-parvvzx2tq0si'

  qiscus.init({
    AppId: appId,
    // baseURL: 'https://dragongo.qiscus.com',
    options: {
      loginSuccessCallback: function(authData) {
        emitter.emit('qiscus::login-success', authData)
      },
	  onReconnectCallback: function (data) {
		  //console.log(JSON.stringify(qiscus));
			var userId = JSON.stringify(qiscus.user_id);
			//alert(userId);
			var request = new XMLHttpRequest()
			request.open('POST', 'https://api.fhnid.com/telemed/setOnlineStatus', true)
			request.setRequestHeader("Content-Type", "application/json;charset=UTF-8");
			request.send(JSON.stringify({ "status": "1", "username": userId }));
			//alert("selesai d");
	  },
      newMessagesCallback: function(messages) {
		  var audio = new Audio('sound.mp3');
			audio.play();
		  //console.log('new message....', messages);
		  //console.log(typeof messages);
	
		//showDesktopNotification(message);
	
		messages.forEach(function(it) {
			//console.log("wwwwwwww");
			//alert(it.raw_room_name);
			var roomnamex = it.raw_room_name;
			
			var cek = roomnamex.indexOf("~", 0);
			if(cek!="-1"){
				var roomx = it.raw_room_name.split("~");
				var pesan = it.message;
				var subjek = it.username;
				var pasienid = "patient-id-" + roomx[1].trim();
				//console.log(roomx[1])
				//console.log(pasienid)
				//console.log(pesan.substring(0,15));
				
				if(pesan.substring(0,15)!="<p>end-session-"){
					var request = new XMLHttpRequest()
					request.open('POST', 'https://api.fhnid.com/notification/notifCs', true)
					request.setRequestHeader("Content-Type", "application/json;charset=UTF-8");
					request.send(JSON.stringify({ "message": pesan, "id": pasienid, "subject" : subjek}));
					
					console.log("NTF");
				}
				else{
					console.log("NONTF");
				}
			}
			//console.log(pasienid);
			//console.log(it.email);
          emitter.emit('qiscus::new-message', it)
        })
      },
      presenceCallback: function(data) {
        var isOnline = data.split(':')[0] === '1'
        var lastOnline = new Date(Number(data.split(':')[1]))
		
		//console.log(isOnline);
		
        emitter.emit('qiscus::online-presence', {
          isOnline: isOnline,
          lastOnline: lastOnline,
        })
      },
      commentReadCallback: function(data) {
        emitter.emit('qiscus::comment-read', data)
      },
      commentDeliveredCallback: function(data) {
        emitter.emit('qiscus::comment-delivered', data)
      },
      typingCallback: function(data) {
        emitter.emit('qiscus::typing', data)
      },
      commentDeletedCallback: function(data) {
        emitter.emit('qiscus::comment-deleted', data)
      },
    },
  })
  // qiscus.debugMode = true
  // qiscus.debugMQTTMode = true
  
  function showDesktopNotification (data) {
	  alert("masuk sini");
	  /*
	  if (Notification.permission() !== 'granted') {
		  alert("34");
		Notification.requestPermission()
	  }
alert("masuk situ");*/
	  var username = data.username
	  var useravatar = data.user_avatar
	  var message = data.message
	  var notification = new Notification('You get a new message from ' + username, {
		icon: useravatar,
		body: message
	  })
alert("masuk situ");
	}


  var conv = new showdown.Converter()

  // Here is an implementation of interceptor for semi translate
  qiscus.intercept(Qiscus.Interceptor.MESSAGE_BEFORE_SENT, function(message) {
	return message
  })
  qiscus.intercept(Qiscus.Interceptor.MESSAGE_BEFORE_RECEIVED, async function(
    message
  ) {
    const content = message.message.replace(/(qis)(cus)/im, function(_, $1, $2) {
      return `**${$1.toLowerCase()}**${$2.toLowerCase()}`
    })

    Object.assign(message, {
      message: conv.makeHtml(content),
      extras: Object.assign(message.extras || {}, { before_received: true }),
    })
    return message
  })

  return qiscus
})


