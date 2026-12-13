<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
 <head>
  <meta charset="utf-8"/>
  <meta content="width=device-width, initial-scale=1" name="viewport"/>
  <title>
   Art Hampers | Slay With Art
  </title>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700;800&amp;family=Poppins:wght@300;400;500;600;700&amp;family=Dancing+Script:wght@700&amp;display=swap" rel="stylesheet"/>
  <link href="css/bootstrap.min.css" rel="stylesheet"/>
  <link href="css/all.min.css" rel="stylesheet"/>
  <link href="css/style.css" rel="stylesheet"/>
  <style>
   :root{--pink:#e9271b;--ink:#202020;--muted:#77716d}*{box-sizing:border-box}body{margin:0;background:#f8f4ef;color:var(--ink);font-family:Poppins,sans-serif}.hp-nav{background:#fff;border-bottom:1px solid #eee5dc;position:sticky;top:0;z-index:20;box-shadow:0 5px 24px #2222220d}.hp-nav .container{min-height:76px;display:flex;align-items:center;justify-content:space-between;gap:18px}.brand{font-weight:800;font-size:1.45rem;color:#e9271b;text-decoration:none}.brand span{font:700 1.65rem 'Dancing Script',cursive;color:#e9271b}.navlinks{display:flex;align-items:center;gap:22px;flex-wrap:wrap}.navlinks a{color:#333333;text-decoration:none;font-size:.9rem;font-weight:500}.navlinks a:hover{color:var(--pink)}.cartlink,.primary{display:inline-flex;align-items:center;gap:9px;background:var(--pink);color:#fff!important;text-decoration:none;border:0;border-radius:10px;padding:12px 20px;font-weight:600;box-shadow:0 9px 22px #e9271b33}.hero{padding:68px 0 60px;background:radial-gradient(circle at 85% 20%,#f4e7dc 0,transparent 28%),radial-gradient(circle at 8% 90%,#f2e8df 0,transparent 30%),linear-gradient(135deg,#faf6f1,#fff 58%,#f7f1eb)}.eyebrow{display:inline-block;border:1px solid #f0d7ce;background:white;border-radius:50px;padding:8px 14px;color:#e9271b;font-size:.8rem;font-weight:700}.hero h1{font:800 clamp(2.7rem,5vw,4.7rem)/1.08 'Playfair Display',serif;letter-spacing:-1px;margin:22px 0 18px}.hero h1 span{color:var(--pink);font-style:italic}.hero p{font-size:1rem;line-height:1.9;color:var(--muted);max-width:570px}.heroart{position:relative;max-width:520px;margin:auto}.heroart img{width:100%;height:390px;object-fit:cover;border-radius:42% 42% 24px 24px;border:8px solid white;box-shadow:0 24px 60px #7d42651c}.sticker{position:absolute;background:white;border:1px solid #eee5dc;border-radius:18px;padding:13px 16px;box-shadow:0 12px 30px #6b31511a;font-size:.82rem;color:#5d5752}.sticker strong{display:block;color:#e9271b;font-size:1rem}.s1{left:-15px;top:35px}.s2{right:-12px;bottom:25px}.section{padding:70px 0}.soft{background:#f8f4ef}.heading{text-align:center;max-width:700px;margin:0 auto 36px}.script{font:700 1.8rem 'Dancing Script',cursive;color:#e9271b}.heading h2,.custom h2{font:800 clamp(2rem,3vw,3rem) 'Playfair Display',serif;margin:5px 0 12px}.heading p{color:var(--muted);line-height:1.8}.cardart{height:100%;background:#fff;border:1px solid #eee5dc;border-radius:20px;overflow:hidden;box-shadow:0 12px 35px #22222210;transition:.25s}.cardart:hover{transform:translateY(-6px);box-shadow:0 20px 42px #2222221b}.cardimg{height:220px;position:relative;background:#f5eee7}.cardimg img{height:100%;width:100%;object-fit:cover}.pill{position:absolute;top:15px;left:15px;background:#fff;color:#e9271b;border-radius:30px;padding:7px 12px;font-size:.72rem;font-weight:700}.cardbody{padding:22px}.cardbody h3{font:700 1.15rem Poppins,sans-serif}.hamper-price{font-size:1.25rem;font-weight:800;color:#e9271b;margin:10px 0 14px}.hamper-price small{font-size:.72rem;color:#77716d;font-weight:500}.cardbody p{font-size:.9rem;line-height:1.8;color:var(--muted);min-height:70px}.list{padding:0;list-style:none;margin:16px 0 21px;color:#5d5752;font-size:.85rem}.list li{margin:8px 0}.list i{color:#e9271b;margin-right:8px}.customlink{display:flex;justify-content:center;align-items:center;gap:8px;text-decoration:none;border:1px solid #efb8ad;border-radius:8px;padding:11px;color:#e9271b;font-weight:600;font-size:.88rem}.customlink:hover{background:var(--pink);color:#fff}.cardbody form{margin:0}.customlink{background:#fff;cursor:pointer;width:100%}.custom{background:linear-gradient(120deg,#f8eee6,#f5eee7 60%,#f3e9df);border-radius:30px;padding:clamp(26px,5vw,55px)}.custom p{color:#6f6862;line-height:1.9}.steps{display:grid;grid-template-columns:repeat(4,1fr);gap:15px;margin-top:30px}.step{background:#ffffffc9;border:1px solid #eee5dc;border-radius:18px;padding:18px}.num{width:36px;height:36px;display:grid;place-items:center;background:var(--pink);color:white;border-radius:50%;font-weight:700;margin-bottom:12px}.step h3{font-size:.98rem;font-weight:700}.step p{font-size:.82rem;margin:0}.note{text-align:center;color:#8b6c7d;font-size:.82rem;margin-top:22px}.footer{background:#202020;color:#fff7f0;padding:30px 0;text-align:center}.footer strong{font:700 1.8rem 'Dancing Script',cursive;color:#e9271b}.footer p{margin:7px 0 0;font-size:.83rem;color:#d8cec5}@media(max-width:767px){.hp-nav .container{padding-top:13px;padding-bottom:13px;align-items:flex-start;flex-direction:column}.navlinks{gap:13px}.hero{padding:45px 0}.heroart{margin-top:25px}.heroart img{height:300px}.s1{left:0}.s2{right:0}.steps{grid-template-columns:repeat(2,1fr)}.section{padding:50px 0}}@media(max-width:420px){.steps{grid-template-columns:1fr}}
  </style>
 </head>
 <body>
  <nav class="navbar navbar-expand-lg" id="nav">
		<div class="container">
			<a class="navbar-brand" href="#">
				<div class="blogo">
					
					<div>
						<div class="bname">
							Slay Wi<span>th Art</span>
						</div>
						<div class="bsub">Beautiful Art Of Pipe , Quilling And Clay</div>
					</div>
				</div>
			</a>
			<button class="navbar-toggler border-0" type="button"
				data-bs-toggle="collapse" data-bs-target="#navmenu">
				<i class="fas fa-bars"
					style="color: var(--primary); font-size: 1.35rem;"></i>
			</button>
			<div class="collapse navbar-collapse" id="navmenu">
				<ul class="navbar-nav mx-auto">
					<li class="nav-item"><a class="nav-link active" href="#hero">Home</a></li>
					<li class="nav-item"><a class="nav-link" href="#about">About</a></li>
					<li class="nav-item"><a class="nav-link" href="login.jsp">Login</a></li>
					<li class="nav-item"><a class="nav-link" href="registration.jsp">Registration</a></li>
					<li class="nav-item"><a class="nav-link"href="#contact-section">Contact</a></li>
					<li class="nav-item"><a class="nav-link"href="login.jsp">Logout</a></li>
				</ul>
				<div class="d-flex align-items-center gap-1">
					<!-- FIX 1: Search button -->
					
					
					<div class="dropdown ms-2">
						 <span class="slbl" data-bs-toggle="dropdown" 
							class="navbar-profile-name d-none d-md-inline">
							Welcome , <%= session.getAttribute("firstname") %></span>
					</div>
				
<form name="vinform" onsubmit="return false;">
	<button id="navSearchBtn" title="Search">
						<i class="fas fa-search"></i>
					</button>
    <input type="text"
           name="name"
           placeholder=""
           autocomplete="off"
           onkeyup="searchInfo()">

    <div id="search"></div>
</form>

					<a href="cart.jsp" class="nav-link nav-cta"><i
						class="fas fa-shopping-bag me-1"></i>Cart</a>
				</div>
			</div>
		</div>
	</nav>
  <main>
   <section class="hero">
    <div class="container">
     <div class="row align-items-center g-5">
      <div class="col-lg-6">
       <div class="eyebrow">
        <i class="fas fa-heart">
        </i>
        HANDMADE WITH LOVE
       </div>
       <h1>
        A little box of
        <br/>
        <span>
         creative magic.
        </span>
       </h1>
       <p>
        Make every moment extra special with thoughtfully curated art hampers from Slay With Art. From fluffy pipe-cleaner 
blooms to delicate quilling and adorable clay charms, every hamper can be made to match your vibe.
       </p>
       <div class="d-flex flex-wrap gap-4 mt-4 small" style="color:#77716d">
        <span>
         <i class="fas fa-gift me-2" style="color:#e9271b">
         </i>
         Gift-ready ideas
        </span>
        <span>
         <i class="fas fa-palette me-2" style="color:#e9271b">
         </i>
         Your colours, your style
        </span>
       </div>
      </div>
      <div class="col-lg-6">
       <div class="heroart">
        <img alt="Handmade art hamper from Slay With Art" src="img/hamper.png"/>
        <div class="sticker s1">
         <strong>
          <i class="fas fa-heart">
          </i>
          Made with love
         </strong>
         Little details, big smiles
        </div>
        <div class="sticker s2">
         <strong>
          100% your vibe ✨
         </strong>
         Personalize your hamper
        </div>
       </div>
      </div>
     </div>
    </div>
   </section>
   <section class="section" id="collections">
    <div class="container">
     <div class="heading">
      <div class="script">
       A gift as unique as them
      </div>
      <h2>
       Find your kind of hamper
      </h2>
      <p>
       Choose a theme to get started. Share your preferred colours, budget, and special touches when requesting a custom hamper.
      </p>
     </div>
     <div class="row g-4">
      <div class="col-md-4">
       <article class="cardart">
        <div class="cardimg">
         <img alt="Flower-inspired handmade hamper" src="img/blog/hamper1.jpg"/>
         <span class="pill">
          FOR FLOWER LOVERS
         </span>
        </div>
        <div class="cardbody">
         <h3>
          Bloom Box 🌷
         </h3>
         <p>
          A cheerful floral-themed hamper inspired by colourful handmade blooms and soft, pretty details.
         </p>
         <ul class="list">
          <li>
           <i class="fas fa-check-circle">
           </i>
           Pipe-cleaner flower accents
          </li>
          <li>
           <i class="fas fa-check-circle">
           </i>
           Soft pastel colour theme
          </li>
          <li>
           <i class="fas fa-check-circle">
           </i>
           Personal message card
          </li>
         </ul>
         <span class="hamper-price">
          ₹1,499
          <small>
           / hamper
          </small>
         </span>
         <form action="CustomerController" method="post">
          <input name="action" type="hidden" value="addhamper"/>
          <input name="hamperId" type="hidden" value="bloom"/>
          <button class="customlink w-100" type="submit">
           Add to Cart
           <i class="fas fa-shopping-bag">
           </i>
          </button>
         </form>
        </div>
       </article>
      </div>
      <div class="col-md-4">
       <article class="cardart">
        <div class="cardimg">
         <img alt="Artistic handmade gift hamper" src="img/blog/hamper2.jpg"/>
         <span class="pill">
          THOUGHTFUL &amp; CREATIVE
         </span>
        </div>
        <div class="cardbody">
         <h3>
          Paper Petals Box 💌
         </h3>
         <p>
          A delicate art-inspired gift with lovely paper details for someone who appreciates thoughtful handmade gifts.
         </p>
         <ul class="list">
          <li>
           <i class="fas fa-check-circle">
           </i>
           Quilling-inspired designs
          </li>
          <li>
           <i class="fas fa-check-circle">
           </i>
           Greeting card or note
          </li>
          <li>
           <i class="fas fa-check-circle">
           </i>
           Choose your colour palette
          </li>
         </ul>
         <span class="hamper-price">
          ₹2,499
          <small>
           / hamper
          </small>
         </span>
         <form action="CustomerController" method="post">
          <input name="action" type="hidden" value="addhamper"/>
          <input name="hamperId" type="hidden" value="petals"/>
          <button class="customlink w-100" type="submit">
           Add to Cart
           <i class="fas fa-shopping-bag">
           </i>
          </button>
         </form>
        </div>
       </article>
      </div>
      <div class="col-md-4">
       <article class="cardart">
        <div class="cardimg">
         <img alt="Cute handmade art gift hamper" src="img/blog/hamper3.jpg"/>
         <span class="pill">
          CUTE LITTLE SURPRISES
         </span>
        </div>
        <div class="cardbody">
         <h3>
          Cutie Charm Box 🍓
         </h3>
         <p>
          A playful hamper concept with tiny clay-style treasures and adorable accessories for everyday joy.
         </p>
         <ul class="list">
          <li>
           <i class="fas fa-check-circle">
           </i>
           Clay charm inspiration
          </li>
          <li>
           <i class="fas fa-check-circle">
           </i>
           Cute decorative details
          </li>
          <li>
           <i class="fas fa-check-circle">
           </i>
           Name or theme request
          </li>
         </ul>
         <span class="hamper-price">
          ₹1,999
          <small>
           / hamper
          </small>
         </span>
         <form action="CustomerController" method="post">
          <input name="action" type="hidden" value="addhamper"/>
          <input name="hamperId" type="hidden" value="cutie"/>
          <button class="customlink w-100" type="submit">
           Add to Cart
           <i class="fas fa-shopping-bag">
           </i>
          </button>
         </form>
        </div>
       </article>
      </div>
     </div>
    </div>
   </section>
  </main>
 </body>
</html>
