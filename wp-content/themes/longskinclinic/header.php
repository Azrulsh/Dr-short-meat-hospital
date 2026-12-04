<!DOCTYPE html>
<html <?php language_attributes(); ?>>
<head>
<meta charset="<?php bloginfo( 'charset' ); ?>" />
<title><?php wp_title(); ?> <?php bloginfo( 'name' ); ?></title>
<link rel="profile" href="http://gmpg.org/xfn/11" />
<link rel="stylesheet" href="<?php echo esc_url( get_stylesheet_uri() . '?v=' . filemtime( get_stylesheet_directory() . '/style.css' ) ); ?>" type="text/css" media="screen" />
<link rel="pingback" href="<?php bloginfo( 'pingback_url' ); ?>" />
<?php if ( is_singular() && get_option( 'thread_comments' ) ) wp_enqueue_script( 'comment-reply' ); ?>
<?php wp_head(); ?>
<script type="text/javascript" src="<?php bloginfo('url'); ?>/js/jquery.js"></script>
<script type="text/javascript" src="<?php bloginfo('url'); ?>/js/jquery.cycle.all.latest.js"></script>
<script type="text/javascript">
	$(document).ready(function() { 		
		$('#banner ul').cycle({
			fx: 'fade'
		});
    }); 
</script>
<style type="text/css">
html { margin-top:0px !important; }
* html body { margin-top:0px !important; }
</style>
</head>

<body>
	<div id="wrapper">
		<div id="header">
			<h1><a href="<?php echo esc_url( home_url( '/' ) ); ?>"><?php bloginfo('name'); ?></a></h1>
			<p>Welcome to <span>Dr. Short Meat Hospital</span></p>
			<div class="hospital-social" aria-label="Social media">
                <span class="hospital-social-item">
                    <svg viewBox="0 0 24 24" width="21" height="21" aria-hidden="true" fill="none" stroke="currentColor" stroke-width="1.8"><rect x="3" y="3" width="18" height="18" rx="5"/><circle cx="12" cy="12" r="4"/><circle cx="17.5" cy="6.5" r="1" fill="currentColor" stroke="none"/></svg>
                    Follow us on Instagram
                </span>
                <span class="hospital-social-item">
                    <svg viewBox="0 0 24 24" width="24" height="21" aria-hidden="true"><rect x="1" y="4" width="22" height="16" rx="5" fill="currentColor"/><path d="M10 8L17 12L10 16Z" fill="white"/></svg>
                    Like our YouTube video
                </span>
            </div>
			<?php wp_nav_menu('menu=TopMenu'); ?>
		</div>
