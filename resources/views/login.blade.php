<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html lang="en">
<head>
<meta charset="UTF-8">
<title>VISA82</title>
<meta name="viewport" content="width=device-width, initial-scale=1" />
<meta name="csrf-token" content="{{ csrf_token() }}">
<link href="{{ asset('assets/kids/css/style.css') }}" rel="stylesheet">
<link href="{{ asset('assets/kids/css/helpers/utils.css') }}" rel="stylesheet">
<link href="{{ asset('assets/kids/css/elements/content-box.css') }}" rel="stylesheet">


<style type="text/css">
	html,body { height: 100%; background: #fff; overflow: hidden; }
	.parent-container {
		display: flex;
		justify-content: center; /* Tengah Horizontal */
		align-items: center;     /* Tengah Vertikal */
		height: 100vh;           /* Agar parent setinggi layar penuh (opsional) */
		/* Atau height: 500px; jika ingin tinggi tertentu */
	}
</style>
<script src="{{ asset('assets/kids/js/wow.js') }}"></script>
<script type="text/javascript"> wow = new WOW({ animateClass: 'animated', offset: 100 }); wow.init(); </script>

<script src="{{ asset('assets/kids/js/jquery-3.6.1.min.js') }}"></script>
<script src="{{ asset('assets/axios.min.js') }}"></script>
	
</head>
<body>
    <img src="{{ asset('assets/image/desktop-1024x576.jpg') }}" class="login-img wow fadeIn" alt="Login">
    <div class="preloader"></div>
	<div id="mainApp">
		<div class="parent-container">
			<div class="col-md-3 center-margin">
				<form autocomplete="off"> 
					<div class="content-box wow bounceInDown modal-content">
						<h3 class="content-box-header content-box-header-alt bg-default">
							<span class="icon-separator">
								<i class="glyph-icon icon-cog"></i>
							</span>
							<span class="header-wrapper">
								VISA82
								<small>Login to your account.</small>
							</span>
						</h3>
						<div class="content-box-wrapper">
							<div class="form-group">
								<div class="input-group">
									<input  type="text" class="form-control" id="username" name="username" placeholder="Enter User Name" value="">
									<span class="input-group-addon bg-blue"><i class="flaticon-user-1"></i></span>
								</div>
							</div>
							<div class="form-group">
								<div class="input-group">
									<input autocomplete="false" type="password" name="password" id="password" class="form-control" placeholder="Enter Password">
									<span class="input-group-addon bg-blue"><i class="flaticon-light-bulb"></i></span>
								</div>
							</div>
							
							<div class="form-group">
                                <button type="button" id="btnLogin" class="btn btn-success btn-block">Sign In</button>
                            </div>
					    </div>
				</form>
			</div>
		</div>
	</div>

    <script>
        if (window.jQuery == undefined) {
            alert("Client libraries have not loaded. See following error page for details.")
        }
        else
            jQuery(document).ready(init)

        function init() {
            $('#btnLogin').click(function(e){
                e.preventDefault();
                axios.post('/login', {
                    username: document.getElementById("username").value,
                    password: document.getElementById("password").value
                }, {
                    headers: {
                        'X-CSRF-TOKEN': document
                            .querySelector('meta[name="csrf-token"]')
                            .getAttribute('content')
                    }
                })
                .then(function (response) {
                    if(response.data.status==false){
                        alert(response.data.message);
                        return;
                    }
                    else{
                        window.location = "/main";
                    }
                })
                .catch(function (error) {
                    if (error.response.status === 422) {
                        let errors = error.response.data.errors;

                        if (errors.username) {
                            alert(errors.username[0]);
                        }
                        else if (errors.password) {
                            alert(errors.password[0]);
                        }
                    }
                    else{
                        alert("An error occurred. Please try again.");
                    }
                });
            });
        }
    </script>

    <script src="{{ asset('assets/kids/js/bootstrap.min.js') }}"></script>
	
	<script src="{{ asset('assets/kids/js/owl.js') }}"></script>
	<!--<script src="{{ asset('assets/kids/js/validate.js') }}"></script>-->
	<script src="{{ asset('assets/kids/js/jquery-ui-1.11.4/jquery-ui.js') }}"></script>
	<!--<script src="{{ asset('assets/kids/js/jquery.appear.js') }}"></script>-->
	<script src="{{ asset('assets/kids/js/jquery.fancybox.pack.js') }}"></script>
	<!--<script src="{{ asset('assets/kids/js/jquery.easing.min.js') }}"></script>
	<script src="{{ asset('assets/kids/js/wow.js') }}"></script>-->
	<script src="{{ asset('assets/kids/js/jPushMenu.js') }}"></script>
	<script src="{{ asset('assets/kids/js/customcollection.js') }}"></script>-->
	<script src="{{ asset('assets/kids/js/custom.js') }}"></script>
</body>
</html>