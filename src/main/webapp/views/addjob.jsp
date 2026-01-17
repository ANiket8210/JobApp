<%@ page language="java" contentType="text/html; charset=UTF-8"
		 pageEncoding="UTF-8"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title>Telusko Job Portal</title>

	<link
			href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
			rel="stylesheet"
			integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN"
			crossorigin="anonymous">

	<link rel="stylesheet" type="text/css" href="../style.css">

</head>
<body>

<nav class="navbar navbar-expand-lg navbar-light bg-warning">
	<div class="container">
		<a class="navbar-brand fs-1 fw-medium" href="#">Telusko Job Portal Web App</a>
		<button class="navbar-toggler" type="button"
				data-bs-toggle="collapse" data-bs-target="#navbarNav"
				aria-controls="navbarNav" aria-expanded="false"
				aria-label="Toggle navigation">
			<span class="navbar-toggler-icon"></span>
		</button>

		<div class="collapse navbar-collapse" id="navbarNav">
			<ul class="navbar-nav ms-auto">
				<li class="nav-item"><a class="nav-link" href="home">Home</a></li>
				<li class="nav-item"><a class="nav-link" href="viewalljobs">All Jobs</a></li>
				<li class="nav-item"><a class="nav-link" href="https://telusko.com/">Contact</a></li>
			</ul>
		</div>
	</div>
</nav>


<div class="container mt-5">
	<div class="row justify-content-center">
		<div class="col-md-6">
			<div class="card">
				<div class="card-body">
					<h2 class="mb-3 text-center fs-3 font-weight-bold">Post a
						new Job</h2>
					<form action="handleForm" method="post">
						<div class="mb-1">
							<label for="postId" class="form-label">Post ID</label>
							<input type="text" class="form-control" id="postId"
								   name="postId" required>
						</div>

						<div class="mb-1">
							<label for="postProfile" class="form-label">Post Profile</label>
							<input type="text" class="form-control" id="postProfile" name="postProfile" required>
						</div>


						<div class="mb-1">
							<label for="postDesc" class="form-label">Post Description</label>
							<textarea class="form-control" id="postDesc" name="postDesc" rows="2" required></textarea>
						</div>


						<div class="mb-1">
							<label for="reqExperience" class="form-label">Required
								Experience</label>
							<input type="number" class="form-control" id="reqExperience" name="reqExperience" required>
						</div>


						<div class="mb-2">
							<label for="postTechStackInput" class="form-label">Tech Stack</label>
							<div class="techstack-selector">
								<input type="text" class="form-control" id="postTechStackInput" placeholder="Type to filter and select..." autocomplete="off">
								<div id="techStackDropdown" class="dropdown-menu w-100" style="max-height: 200px; overflow-y: auto;"></div>
								<div id="selectedTechStackChips" class="mt-2"></div>
								<input type="hidden" id="postTechStackHidden" name="postTechStack">
							</div>
						</div>

						<button type="submit" class="btn btn-primary">Submit</button>
					</form>
				</div>
			</div>
		</div>
	</div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-C6RzsynM9kWDrMNeT87bh95OGNyZPhcTNXj1NW7RuBCsyN/o0jlpcV8Qyq46cDfL"
		crossorigin="anonymous"></script>
</body>
</html>

<script>
// Tech stack options
const techStackOptions = [
    "Java", "JavaScript", "Swift", "TypeScript", "Go", "Kotlin", "Rust", "PHP", "HTML5", "CSS3", "GraphQL", "Raspberry Pi", "Arduino", "IoT (Internet of Things)", "Apache Kafka", "Elasticsearch", "Unity", "Game Development", "Vue.js", "Angular", "React Native", "Flutter", "Node.js", "Express.js", "Django", "Flask", "Ruby on Rails", "Laravel", "TensorFlow", "PyTorch", "Kubernetes", "Docker", "Jenkins", "AWS (Amazon Web Services)", "Azure", "Google Cloud", "DevOps", "Blockchain", "Machine Learning", "Artificial Intelligence", "Cybersecurity", "CISSP (Certified Information Systems Security Professional)", "CompTIA Security+", "Certified Ethical Hacker (CEH)", "Scrum", "Agile", "Kanban"
];

const input = document.getElementById('postTechStackInput');
const dropdown = document.getElementById('techStackDropdown');
const chipsContainer = document.getElementById('selectedTechStackChips');
const hiddenInput = document.getElementById('postTechStackHidden');
let selectedTechStack = [];

function renderDropdown(filter = "") {
    dropdown.innerHTML = "";
    const filtered = techStackOptions.filter(opt =>
        opt.toLowerCase().includes(filter.toLowerCase()) && !selectedTechStack.includes(opt)
    );
    if (filtered.length === 0) {
        dropdown.classList.remove('show');
        return;
    }
    filtered.forEach(opt => {
        const item = document.createElement('button');
        item.type = 'button';
        item.className = 'dropdown-item';
        item.textContent = opt;
        item.onclick = () => selectTechStack(opt);
        dropdown.appendChild(item);
    });
    dropdown.classList.add('show');
}

function selectTechStack(opt) {
    if (!selectedTechStack.includes(opt)) {
        selectedTechStack.push(opt);
        renderChips();
        updateHiddenInput();
    }
    input.value = "";
    dropdown.classList.remove('show');
}

function renderChips() {
    chipsContainer.innerHTML = "";
    selectedTechStack.forEach(opt => {
        const chip = document.createElement('span');
        chip.className = 'badge rounded-pill bg-secondary me-1 mb-1 techstack-chip';
        chip.textContent = opt;
        const closeBtn = document.createElement('span');
        closeBtn.className = 'ms-2';
        closeBtn.style.cursor = 'pointer';
        closeBtn.innerHTML = `<svg xmlns='http://www.w3.org/2000/svg' width='14' height='14' fill='currentColor' viewBox='0 0 16 16'><path d='M2.146 2.146a.5.5 0 0 1 .708 0L8 7.293l5.146-5.147a.5.5 0 0 1 .708.708L8.707 8l5.147 5.146a.5.5 0 0 1-.708.708L8 8.707l-5.146 5.147a.5.5 0 0 1-.708-.708L7.293 8 2.146 2.854a.5.5 0 0 1 0-.708z'/></svg>`;
        closeBtn.onclick = () => removeTechStack(opt);
        chip.appendChild(closeBtn);
        chipsContainer.appendChild(chip);
    });
}

function removeTechStack(opt) {
    selectedTechStack = selectedTechStack.filter(item => item !== opt);
    renderChips();
    updateHiddenInput();
}

function updateHiddenInput() {
    hiddenInput.value = selectedTechStack.join(",");
}

input.addEventListener('input', (e) => {
    renderDropdown(e.target.value);
});

input.addEventListener('focus', (e) => {
    renderDropdown(e.target.value);
});

document.addEventListener('click', (e) => {
    if (!e.target.closest('.techstack-selector')) {
        dropdown.classList.remove('show');
    }
});
</script>
<style>
body {
    background: linear-gradient(120deg, #f5f6fa 0%, #e2e6ef 100%);
    color: #23272f;
}
.card {
    background: #f8f9fb;
    border-radius: 1.2rem;
    box-shadow: 0 2px 16px rgba(60,60,60,0.07);
    border: none;
}
.navbar {
    background: linear-gradient(90deg, #f7c873 0%, #f5e7c4 100%) !important;
}
.navbar-brand, .nav-link {
    color: #23272f !important;
}
.btn-primary {
    background: #6c63ff;
    border: none;
}
.btn-primary:hover {
    background: #5548c8;
}
.techstack-chip {
    font-size: 1rem;
    background: #e0e7ff !important;
    color: #23272f !important;
    border: 1px solid #bfc8e6;
    padding-right: 0.5rem;
    display: inline-flex;
    align-items: center;
}
.techstack-selector .dropdown-menu {
    position: absolute;
    z-index: 1000;
    display: none;
}
.techstack-selector .dropdown-menu.show {
    display: block;
}
</style>
