<?php get_header(); ?>
		<div id="banner">
			<div class="hospital-message-banner">A men's GREATEST asset is her Hair!</div>
		</div>
		<div id="main" class="clearfix">
			<div id="columns" class="clearfix">
				<?php if ( have_posts() ) : while ( have_posts() ) : the_post(); ?>			 
					<h1><?php the_title(); ?></h1>
					<?php the_content(); ?>
				<?php endwhile; else: ?>
					<p>Sorry, no posts matched your criteria.</p>
				<?php endif; ?>
			</div>
		</div>
<?php get_footer(); ?>
