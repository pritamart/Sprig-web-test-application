<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Main Page</title>

<%@ include file="/WEB-INF/pages/link.jsp"%>
</head>
<body>
	<main class="container py-5">
		<!-- Fixed form tag, use contextPath for action, and added Bootstrap form classes -->
		<form action="${pageContext.request.contextPath}/userlog" method="post" class="mx-auto" style="max-width:480px;">
			<div class="mb-3">
				<label for="name" class="form-label">Name</label>
				<input id="name" type="text" name="name" class="form-control" placeholder="Enter your name">
			</div>
			<div class="mb-3">
				<label for="email" class="form-label">Email</label>
				<input id="email" type="email" name="email" class="form-control" placeholder="you@example.com">
			</div>
			<button type="submit" class="btn btn-primary">Submit</button>
		</form>

	</main>

	<%@ include file="/WEB-INF/pages/script.jsp"%>
</body>
</html>