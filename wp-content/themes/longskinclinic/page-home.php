<?php
/**
 * Template Name: Homepage
 */

get_header(); ?>
		<div id="banner">
			<div id="banner-desc">
				<h2>Dr. Short Meat Hospital</h2>
				<p>Welcome to our hospital website. Explore our information pages to learn more.</p>
			</div>
			<ul class="aviaslider" id="frontpage-slider">
				<!--<li><a href="<?php bloginfo('url'); ?>/ndyag-laser-treatment"><img src="<?php bloginfo('url'); ?>/images/promo.png" alt="" width="476" height="289" /></a></li>
				<li><a href="javascript:void(0);"><img src="<?php bloginfo('url'); ?>/images/slide1.png" alt="" width="476" height="289" /></a></li>-->
				<li><img src="<?php echo esc_url( home_url( '/images/man-foot-lotion.jpg' ) ); ?>" alt="Man applying moisturizing lotion to his foot" width="476" height="289" style="object-fit:cover;object-position:center 58%;" /></li>
				<!--<li><a href="javascript:void(0);"><img src="<?php bloginfo('url'); ?>/images/slide3.png" alt="" width="476" height="289" /></a></li>-->
			</ul>
		</div>
		<div id="main" class="clearfix">
			<div id="columns" class="clearfix">
				<?php if ( have_posts() ) : while ( have_posts() ) : the_post(); ?>			 
					<?php the_content(); ?>
				<?php endwhile; else: ?>
					<p>Sorry, no posts matched your criteria.</p>
				<?php endif; ?>
			</div>
		</div>
<?php get_footer(); ?>
