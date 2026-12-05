const adminLayout = document.getElementById("admin-layout");
const toggleSidebar = document.getElementById("toggle-sidebar");

const navItems = document.querySelectorAll(".sidebar-nav .nav-item");
const sectionButtons = document.querySelectorAll("[data-section]");
const sections = document.querySelectorAll(".admin-section");

const crudFrame = document.getElementById("crud-frame");
const crudTitle = document.getElementById("crud-title");
const voltarCrud = document.getElementById("voltar-crud");

const crudLinks = document.querySelectorAll(
    ".operation-list a, .quick-actions a"
);

let secaoAtual = "dashboard";

// Abre e fecha o menu lateral
function alternarSidebar() {

    const retraido = adminLayout.classList.toggle("collapsed");

    toggleSidebar.setAttribute("aria-expanded", !retraido);

    toggleSidebar.setAttribute(
        "aria-label",
        retraido ? "Expandir menu" : "Retrair menu"
    );
}

toggleSidebar.addEventListener("click", alternarSidebar);

// Exibe a secao selecionada
function abrirSecao(id) {

    sections.forEach(function (section) {
        section.classList.remove("active");
    });

    navItems.forEach(function (item) {
        item.classList.remove("active");
        item.removeAttribute("aria-current");
    });

    const section = document.getElementById(id);

    if (section) {
        section.classList.add("active");
    }

    if (id !== "crud") {
        secaoAtual = id;
    }

    navItems.forEach(function (item) {

        if (item.dataset.section === secaoAtual) {
            item.classList.add("active");
            item.setAttribute("aria-current", "page");
        }

    });

    window.scrollTo(0, 0);
}

// Navegacao do menu e dos cards
sectionButtons.forEach(function (button) {

    button.addEventListener("click", function () {
        abrirSecao(button.dataset.section);
    });

});

// Carrega a versao atualizada da pagina
function abrirCrud(url, titulo) {

    crudTitle.textContent = titulo;

    const endereco = new URL(url, window.location.href);

    endereco.searchParams.set("v", Date.now());

    crudFrame.src = endereco.href;

    abrirSecao("crud");
}

// Abre os formularios e consultas dos CRUDs
crudLinks.forEach(function (link) {

    link.addEventListener("click", function (event) {

        event.preventDefault();

        const url = link.getAttribute("href");
        const titulo = link.textContent.trim();

        abrirCrud(url, titulo);

    });

});

// Retorna a secao anterior
voltarCrud.addEventListener("click", function () {

    crudFrame.src = "about:blank";

    abrirSecao(secaoAtual);
});

// Mantem o menu retraido em telas menores
if (window.innerWidth <= 768) {
    alternarSidebar();
}

abrirSecao("dashboard");