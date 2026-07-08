<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>TEST</title>
<link rel="shortcut icon" href="images/favicon.ico" type="image/x-icon">
<link rel="icon" href="images/favicon.ico" type="image/x-icon">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link href="{{ asset('assets/kids/css/style.css') }}" rel="stylesheet">
<link href="{{ asset('assets/kids/css/revolution-slider.css') }}" rel="stylesheet">
<link href="{{ asset('assets/kids/css/reset-style.css') }}" rel="stylesheet">
<link href="{{ asset('assets/kids/css/responsive.css') }}" rel="stylesheet">
<link href="{{ asset('assets/kids/css/color/themecolor.css') }}" rel="stylesheet">
<link href="{{ asset('assets/kids/css/color/themecolor.css') }}" rel="stylesheet" id="colorswitcher">
</head>
<body>
<div>
    <div class="preloader"></div>
    <header class="mega-header">
        <div class="header-top">        
            <div class="container">
                <div class="row clearfix">
                    <div class="col-lg-4 col-md-4 col-sm-12 col-xs-12">
                        <a class="logo" href="index-2.html"><img src="{{ asset('assets/kids/images/logo.png') }}" alt="Logo" title="Charity"></a>
                    </div>
                    
                    <div class="col-lg-8 col-md-8 col-sm-12 header-top-widget headerwidget-style2">
                        <div class="header-widget">
                            <div class="iconbox-widget">
                                <div class="icon">
                                    <i class="flaticon-mail"></i>
                                </div>
                                <div class="box-contenet">
                                    <h5 class="title"><a href="#">Email Us</a></h5>
                                    <p class="sub-title"><a href="#">supportinfo@mail.com</a></p>
                                </div>
                            </div>
                            <div class="iconbox-widget">
                                <div class="icon">
                                    <i class="flaticon-people-2"></i>
                                </div>
                                <div class="box-contenet">
                                    <h5 class="title"><a href="#">Make A Donate</a></h5>
                                    <p class="sub-title"><a href="#"><span class="fw-b">Call:</span> (0)123 456 7890</a></p>
                                </div>
                            </div>
                            <div class="iconbox-widget">
                                <div class="icon">
                                    <i class="flaticon-medical-1"></i>
                                </div>
                                <div class="box-contenet">
                                    <h5 class="title"><a href="#">Sign In / Sign Up</a></h5>
                                    <p class="sub-title"><a href="#">To make a Donate</a></p>
                                </div>
                            </div>
                        </div>
                    </div>                    
                </div>
            </div>            
        </div>
        
        <div class="header-main">
            <div class="container">
                <div class="row clearfix">
                    <div class="col-md-12">
                        <nav id="mega-menu" class="mega-menu">	
                            <a class="toggleMenu" href="#">
                                <em></em>
                                <em></em>
                                <em></em>
                            </a>
                            <div class="clearfix"></div>
                            <ul class="mainmenu">
                                @foreach(json_decode(session('menus'), true) as $menu)
                                    @if($menu['url'] === '#')
                                        <li class="dropdown">
                                            <a href="#">{{ $menu['title'] }}</a>
                                            <ul>
                                                @foreach($menu['children'] as $child)
                                                    @if($child['children'] !== null && count($child['children']) > 0)
                                                        <li>
                                                            <a href="{{ $child['url'] ?: '#' }}">{{ $child['title'] }}</a>
                                                            <ul>
                                                                @foreach($child['children'] as $grandchild)
                                                                    <li><a href="{{ $grandchild['url'] ?: '#' }}">{{ $grandchild['title'] }}</a></li>
                                                                @endforeach
                                                            </ul>
                                                        </li>
                                                    @else
                                                        <li><a href="{{ $child['url'] ?: '#' }}">{{ $child['title'] }}</a></li>
                                                    @endif
                                                @endforeach
                                            </ul>
                                        </li>
                                    @else
                                        <li>
                                            <a href="{{ $menu['url'] }}">{{ $menu['title'] }}</a>
                                        </li>
                                    @endif
                                @endforeach
                                <li>
                                    <a href="{{ route('logout') }}">Logout</a>
                                </li>
                            </ul>
                        </nav>
                    </div>
                </div>
            </div>
        </div>
    </header>
    
	<div class="main-content">
		@yield('content')
	</div>
	
	<footer class="footer-section" style="position:fixed; left:0px; bottom:0px; height:40px; width:100%; background:#999;">
		<div class="footer-copyright">
			<div class="container-fluid">
				<div class="row">
					<div class="col-md-12 text-center">
						<p class="copy-right">© Copyright 2026 - All right reserved</p>
					</div>
				</div>
			</div>
		</div>
	</footer>
	
	<div class="side-toggle-menu">
	    <nav class="cbp-spmenu cbp-spmenu-vertical cbp-spmenu-right">
	    <a class="side-menu-btn-close pull-right"><i class="fa fa-close"></i></a>
			<a class="logo" href="index-2.html"><img src="{{ asset('assets/kids/images/logo-white.png') }}" alt="Logo" title="KidsCharity"></a>
			<ul class="nav-stacked">
				<li><a href="index-2.html">Home</a></li>
				<li><a href="events-list.html">Events</a></li>
				<li class="sidemenu-dropdown">
					<a>Pages <span class="caret"></span></a>
					<ul class="sidemenu-dropdown-active">
						<li><a href="about.html">About</a></li>
                        <li><a href="donation-style1.html">Donation</a></li>
                        <li><a href="gallery-4colunm.html">Gallery</a></li>
						<li><a href="testimonials-style1.html">Testimonials</a></li>
						<li><a href="faq.html">Faq</a></li>
						<li><a href="404.html">404 Page</a></li>
					</ul>
				</li>
			</ul>
            <p class="copy-right-sidemenu">© Copyright 2026 - All right reserved</p>
		</nav>
	</div>
	<div class="scroll-to-top"><span class="fa fa-arrow-up"></span></div>
</div>

<script src="{{ asset('assets/kids/js/jquery-2.1.4.min.js') }}"></script>
<script src="{{ asset('assets/kids/js/bootstrap.min.js') }}"></script>
<script src="{{ asset('assets/kids/js/revolution.min.js') }}"></script>
<script src="{{ asset('assets/kids/js/owl.js') }}"></script>
<script src="{{ asset('assets/kids/js/jquery-ui-1.11.4/jquery-ui.js') }}"></script>
<!-- appear js -->
<script src="{{ asset('assets/kids/js/jquery.appear.js') }}"></script>
<script src="{{ asset('assets/kids/js/jquery.fancybox.pack.js') }}"></script>
<!-- easing x -->
<script src="{{ asset('assets/kids/js/jquery.easing.min.js') }}"></script>
<script src="{{ asset('assets/kids/js/wow.js') }}"></script>
<script src="{{ asset('assets/kids/js/jPushMenu.js') }}"></script>
<script src="{{ asset('assets/kids/js/rev-custom.js') }}"></script>
<script src="{{ asset('assets/kids/js/customcollection.js') }}"></script>
<script src="{{ asset('assets/kids/js/custom.js') }}"></script>
</body>
</html>