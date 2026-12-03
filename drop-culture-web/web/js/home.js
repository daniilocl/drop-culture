const menuButton = document.getElementById("menu-button");
const navMenu = document.getElementById("nav-menu");

const searchButton = document.getElementById("search-button");
const searchArea = document.getElementById("search-area");
const searchInput = document.getElementById("search-input");
const closeSearch = document.getElementById("close-search");

// Abre e fecha o menu no celular
menuButton.addEventListener("click", function () {
    const aberto = navMenu.classList.toggle("open");

    menuButton.setAttribute("aria-expanded", aberto);
    menuButton.setAttribute("aria-label", aberto ? "Fechar menu" : "Abrir menu");

    menuButton.innerHTML = aberto
        ? '<i class="bi bi-x-lg"></i>'
        : '<i class="bi bi-list"></i>';

    searchArea.classList.remove("open");
});

// Abre a barra de pesquisa
searchButton.addEventListener("click", function () {
    searchArea.classList.toggle("open");

    navMenu.classList.remove("open");
    menuButton.setAttribute("aria-expanded", "false");
    menuButton.setAttribute("aria-label", "Abrir menu");
    menuButton.innerHTML = '<i class="bi bi-list"></i>';

    if (searchArea.classList.contains("open")) {
        searchInput.focus();
    }
});

// Fecha a barra de pesquisa
closeSearch.addEventListener("click", function () {
    searchArea.classList.remove("open");
});