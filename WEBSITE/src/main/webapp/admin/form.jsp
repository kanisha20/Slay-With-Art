<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Forms & Input - Spark Admin</title>

<!-- Bootstrap -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<!-- Bootstrap Icons -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
	rel="stylesheet">

<link rel="stylesheet" href="assets/css/form.css">

</head>

<body>

	<div class="forms-container">

		<!-- Page Heading -->
		<div class="page-heading">

			<h2>Forms & Input</h2>

			<p>Create and manage your information using the form components
				below.</p>

		</div>


		<div class="row g-4">

			<!-- ================================= -->
			<!-- FLOATING LABEL FORM -->
			<!-- ================================= -->

			<div class="col-xl-8 col-lg-7 col-md-12">

				<div class="form-card">

					<div class="form-card-header">

						<div class="form-icon">
							<i class="bi bi-ui-checks-grid"></i>
						</div>

						<div>
							<h5>Floating Label</h5>
							<p>Enter your information below</p>
						</div>

					</div>


					<!-- Email -->

					<div class="form-floating">

						<input type="email" class="form-control" id="floatingInput"
							placeholder="name@example.com"> <label
							for="floatingInput"> <i class="bi bi-envelope me-2"></i>
							Email address
						</label>

					</div>


					<!-- Password -->

					<div class="form-floating">

						<input type="password" class="form-control" id="floatingPassword"
							placeholder="Password"> <label for="floatingPassword">
							<i class="bi bi-lock me-2"></i> Password
						</label>

					</div>


					<!-- Select -->

					<div class="form-floating">

						<select class="form-select" id="floatingSelect"
							aria-label="Floating label select example">

							<option selected>Open this select menu</option>

							<option value="1">One</option>

							<option value="2">Two</option>

							<option value="3">Three</option>

						</select> <label for="floatingSelect"> <i class="bi bi-list me-2"></i>
							Select option
						</label>

					</div>


					<!-- Comment -->

					<div class="form-floating">

						<textarea class="form-control" placeholder="Leave a comment here"
							id="floatingTextarea"></textarea>

						<label for="floatingTextarea"> <i
							class="bi bi-chat-left-text me-2"></i> Comments
						</label>

					</div>


					<!-- Buttons -->

					<div class="form-buttons">

						<button type="submit" class="btn btn-save">
							<i class="bi bi-check2-circle me-2"></i> Save
						</button>

						<button type="reset" class="btn btn-cancel">
							<i class="bi bi-x-circle me-2"></i> Cancel
						</button>

					</div>

				</div>

			</div>


			<!-- ================================= -->
			<!-- FILE INPUT -->
			<!-- ================================= -->

			<div class="col-xl-4 col-lg-5 col-md-12">

				<div class="form-card">

					<div class="form-card-header">

						<div class="form-icon">
							<i class="bi bi-cloud-arrow-up"></i>
						</div>

						<div>
							<h5>File Input</h5>
							<p>Upload your files</p>
						</div>

					</div>


					<div class="file-upload">

						<div class="upload-icon">

							<i class="bi bi-cloud-upload"></i>

						</div>

						<h6>Upload File</h6>

						<p>Choose a file from your computer</p>

						<input class="form-control" type="file" id="formFile">

					</div>


					<!-- Information -->

					<div class="info-card">

						<i class="bi bi-info-circle"></i>

						<div>

							<h6>File Information</h6>

							<p>Supported formats: JPG, PNG, PDF</p>

						</div>

					</div>

				</div>

			</div>


		</div>

	</div>


	<!-- Bootstrap JS -->

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
</script>

</body>

</html>
```
