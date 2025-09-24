<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
 </head>
 <body>
 <section class="ccms-contact">
  <style>
    /* CCMS Contact Component (Scoped Styles) */
    .ccms-contact {
      font-family: Arial, sans-serif;
      background: linear-gradient(135deg, #27ae60, #3498db);
      padding: 60px 20px;
      color: #fff;
    }

    .ccms-contact-title {
      text-align: center;
      font-size: 2rem;
      margin-bottom: 40px;
      font-weight: bold;
      color: #fff;
    }

    .ccms-contact-container {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
      gap: 30px;
      max-width: 1100px;
      margin: auto;
    }

    .ccms-contact-info, 
    .ccms-contact-form {
      background: #ffffff;
      color: #2c3e50;
      padding: 25px;
      border-radius: 15px;
      box-shadow: 0px 6px 15px rgba(0,0,0,0.2);
      transition: transform 0.3s;
    }

    .ccms-contact-info:hover,
    .ccms-contact-form:hover {
      transform: translateY(-5px);
    }

    .ccms-contact-info h3,
    .ccms-contact-form h3 {
      margin-bottom: 20px;
      color: #27ae60;
    }

    .ccms-contact-info p {
      margin: 12px 0;
      color: #555;
      font-size: 15px;
    }

    .ccms-contact-info strong {
      color: #2c3e50;
    }

    .ccms-contact-form label {
      font-weight: bold;
      margin: 8px 0 5px;
      display: block;
    }

    .ccms-contact-form input,
    .ccms-contact-form textarea {
      width: 100%;
      padding: 12px;
      margin-bottom: 18px;
      border: 1px solid #ccc;
      border-radius: 10px;
      outline: none;
      transition: border 0.3s, box-shadow 0.3s;
    }

    .ccms-contact-form input:focus,
    .ccms-contact-form textarea:focus {
      border-color: #27ae60;
      box-shadow: 0 0 8px rgba(39,174,96,0.3);
    }

    .ccms-contact-form button {
      background: #27ae60;
      color: white;
      padding: 14px 22px;
      border: none;
      border-radius: 10px;
      font-weight: bold;
      cursor: pointer;
      transition: background 0.3s, transform 0.2s;
    }

    .ccms-contact-form button:hover {
      background: #219150;
      transform: scale(1.05);
    }
  </style>

  <h2 class="ccms-contact-title">Contact Us</h2>

  <div class="ccms-contact-container">
    <!-- Contact Info -->
    <div class="ccms-contact-info">
      <h3>Get in Touch</h3>
      <p><strong>📍 Address:</strong> Cricket Academy, Juhapura Ahmedabad, India</p>
      <p><strong>📞 Phone:</strong> +91 98765 43210</p>
      <p><strong>✉ Email:</strong> info@CCMS.com</p>
      <p><strong>⏰ Timings:</strong> Mon - Sat | 7:00 AM - 7:00 PM</p>
    </div>

    <!-- Contact Form -->
    <div class="ccms-contact-form">
      <h3>Send us a Message</h3>
      <form id="ccms-contact-form">
  <label for="ccms-name">Full Name</label>
  <input id="ccms-name" name="from_name" type="text" required>

  <label for="ccms-email">Email</label>
  <input id="ccms-email" name="reply_email" type="email" required>

  <label for="ccms-message">Message</label>
  <textarea id="ccms-message" name="message" rows="5" required></textarea>

  <button id="ccms-submit" type="submit">Send Message</button>
  <div id="ccms-status" style="margin-top:10px"></div>
</form>
    </div>
  </div>
</section>
 <script>
  // initialize with your public key (from EmailJS dashboard)
  emailjs.init({ publicKey: 'M8wgWBb7RfpL_WhWX' }); // replace with real public key

  const form = document.getElementById('ccms-contact-form');
  const submitBtn = document.getElementById('ccms-submit');
  const statusEl = document.getElementById('ccms-status');

  form.addEventListener('submit', function(event) {
    event.preventDefault();
    submitBtn.disabled = true;
    statusEl.textContent = 'Sending…';

    // serviceID and templateID from your EmailJS dashboard
    const serviceID = 'service_f2cymqp';
    const templateID = 'template_ef3qsis';

    // sendForm will automatically read form fields by name
    emailjs.sendForm(serviceID, templateID, this)
      .then(function(response) {
        console.log('SUCCESS', response.status, response.text);
        statusEl.style.color = 'green';
        statusEl.textContent = 'Message sent successfully — thank you!';
        form.reset();
      }, function(error) {
        console.error('FAILED', error);
        statusEl.style.color = 'red';
        statusEl.textContent = 'Failed to send message. Try again later.';
      })
      .finally(() => {
        // re-enable after a short delay to avoid accidental repeats
        setTimeout(() => submitBtn.disabled = false, 1000);
      });
  });
</script>
 </body>
 </html>