<?php if ( !function_exists('dynamic_sidebar') || !dynamic_sidebar() ) : ?>
<?php endif; ?>
<?php if ( is_page( array( 2, 3, 4 ) ) ) : ?>
<aside class="about-hours" aria-labelledby="about-hours-title">
    <h2 id="about-hours-title">Consultation Hours</h2>
    <dl>
        <dt>Monday &ndash; Tuesday</dt><dd>9:30pm &ndash; 7:30am</dd>
        <dt>Wednesday &ndash; Friday</dt><dd>9:30pm &ndash; 6:30am</dd>
        <dt>Saturday</dt><dd>9:30pm &ndash; 3:00am</dd>
        <dt>Sunday / Public Holiday</dt><dd><strong>Open</strong></dd>
        <dt>Doctor consultations start</dt><dd>11:00pm onwards</dd>
    </dl>
    <p>Bad hair does not take a holiday. Neither do our opening hours.</p>
    <p>Arrive after dark. Let your hair have its moment.</p>
</aside>
<?php else : ?>
<div class="hospital-sidebar">
    <h2>Dr. Short Hair Hospital</h2>
    <p>Welcome to our hospital website.</p>
</div>
<?php endif; ?>