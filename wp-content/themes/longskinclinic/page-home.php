<?php
/**
 * Template Name: Homepage
 */

get_header(); ?>
		<div id="banner">
			<div id="banner-desc">
				<h2>A man&#39;s GREATEST asset is his Hair!</h2>
				<p>Welcome to Dr. Short Hair Hospital. A little humour, a lot of hair ambition.</p>
			</div>
			<ul class="aviaslider" id="frontpage-slider">
				<!--<li><a href="<?php bloginfo('url'); ?>/ndyag-laser-treatment"><img src="<?php bloginfo('url'); ?>/images/promo.png" alt="" width="476" height="289" /></a></li>
				<li><a href="javascript:void(0);"><img src="<?php bloginfo('url'); ?>/images/slide1.png" alt="" width="476" height="289" /></a></li>-->
				<li><img src="<?php echo esc_url( home_url( '/images/man-applying-hair-oil.png' ) ); ?>" alt="Man applying hair oil and massaging his scalp" width="476" height="289" style="object-fit:cover;object-position:center 35%;" /></li>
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
