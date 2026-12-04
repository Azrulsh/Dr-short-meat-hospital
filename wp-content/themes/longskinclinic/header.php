<!DOCTYPE html>
<html <?php language_attributes(); ?>>
<head>
<meta name="viewport" content="width=device-width, initial-scale=1" />
<meta charset="<?php bloginfo( 'charset' ); ?>" />
<title><?php wp_title(); ?> <?php bloginfo( 'name' ); ?></title>
<link rel="profile" href="http://gmpg.org/xfn/11" />
<link rel="stylesheet" href="<?php echo esc_url( get_stylesheet_uri() . '?v=' . filemtime( get_stylesheet_directory() . '/style.css' ) ); ?>" type="text/css" media="screen" />
<link rel="pingback" href="<?php bloginfo( 'pingback_url' ); ?>" />
<?php if ( is_singular() && get_option( 'thread_comments' ) ) wp_enqueue_script( 'comment-reply' ); ?>
<?php wp_head(); ?>
<style type="text/css">
html { margin-top:0px !important; }
* html body { margin-top:0px !important; }
</style>
</head>

<body <?php body_class(); ?>>
<?php wp_body_open(); ?>
	<div id="wrapper">
		<div id="header">
			<h1><a href="<?php echo esc_url( home_url( '/' ) ); ?>"><?php bloginfo('name'); ?></a></h1>
			<p>Welcome to <span>Dr. Short Hair Hospital</span></p>
			<?php wp_nav_menu('menu=TopMenu'); ?>
		</div>
