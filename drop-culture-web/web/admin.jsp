<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Drop Culture | Administrativo</title>

    <link rel="icon" href="imagens/logo_dropculture_png.png">

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;600;700&display=swap" rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <link rel="stylesheet" href="css/admin.css">

</head>

<body>

    <div class="admin-layout" id="admin-layout">

        <!-- Menu lateral -->
        <aside class="sidebar d-flex flex-column">

            <div class="sidebar-brand d-flex flex-column align-items-center">

                <a href="admin.jsp"
                   class="brand-logo d-flex align-items-center justify-content-center">

                    <img src="imagens/logo_dropculture_png.png"
                         class="img-fluid"
                         alt="Drop Culture">

                </a>

                <span class="brand-label">ADMINISTRATIVO</span>

            </div>

            <nav class="sidebar-nav nav flex-column gap-2">

                <span class="nav-label">GERENCIAMENTO</span>

                <button type="button"
                        class="nav-item btn active"
                        data-section="dashboard"
                        aria-label="Vis&atilde;o geral">

                    <i class="bi bi-grid"></i>
                    <span>Vis&atilde;o geral</span>

                </button>

                <button type="button"
                        class="nav-item btn"
                        data-section="produtos"
                        aria-label="Produtos">

                    <i class="bi bi-box-seam"></i>
                    <span>Produtos</span>

                </button>

                <button type="button"
                        class="nav-item btn"
                        data-section="categorias"
                        aria-label="Categorias">

                    <i class="bi bi-collection"></i>
                    <span>Categorias</span>

                </button>

                <button type="button"
                        class="nav-item btn"
                        data-section="clientes"
                        aria-label="Clientes">

                    <i class="bi bi-people"></i>
                    <span>Clientes</span>

                </button>

            </nav>

            <div class="sidebar-footer mt-auto pt-3">

                <a href="index.html" class="nav-item btn">

                    <i class="bi bi-arrow-left"></i>
                    <span>Voltar &agrave; loja</span>

                </a>

            </div>

        </aside>

        <div class="admin-content d-flex flex-column">

            <!-- Barra superior -->
            <header class="admin-header d-flex align-items-center justify-content-between">

                <div class="header-left d-flex align-items-center gap-3">

                    <button type="button"
                            class="toggle-sidebar btn p-0"
                            id="toggle-sidebar"
                            aria-label="Retrair menu"
                            aria-expanded="true">

                        <i class="bi bi-layout-sidebar"></i>

                    </button>

                    <span>Painel administrativo</span>

                </div>

                <div class="admin-profile d-flex align-items-center gap-3">

                    <div class="profile-info d-flex flex-column text-end">

                        <strong>Administrador</strong>
                        <span>Drop Culture</span>

                    </div>

                    <div class="profile-icon d-flex align-items-center justify-content-center">

                        <i class="bi bi-person"></i>

                    </div>

                </div>

            </header>

            <main class="admin-main container-fluid flex-grow-1">

                <!-- Area de operacoes -->
                <section class="admin-section" id="crud">

                    <div class="crud-header d-flex align-items-center flex-wrap gap-3 mb-4">

                        <button type="button"
                                id="voltar-crud"
                                class="btn action-button">

                            <i class="bi bi-arrow-left"></i>
                            Voltar

                        </button>

                        <h2 id="crud-title" class="mb-0">
                            Gerenciamento
                        </h2>

                    </div>

                    <iframe id="crud-frame"
                            name="crud-frame"
                            class="w-100"
                            title="Gerenciamento de registros"
                            src="about:blank">
                    </iframe>

                </section>

                <!-- Dashboard -->
                <section class="admin-section active" id="dashboard">

                    <div class="section-heading">

                        <span class="section-label">
                            DROP CULTURE / ADMIN
                        </span>

                        <h1>Vis&atilde;o geral.</h1>

                        <p>Gerencie sua loja em um s&oacute; lugar.</p>

                    </div>

                    <div class="row g-3 g-xl-4 mb-4">

                        <!-- Indicador de produtos -->
                        <div class="col-12 col-md-6 col-xl-4">

                            <button type="button"
                                    class="card dashboard-card w-100 h-100"
                                    data-section="produtos">

                                <div class="card-top d-flex align-items-center justify-content-between">

                                    <span>Produtos cadastrados</span>
                                    <i class="bi bi-box-seam"></i>

                                </div>

                                <strong class="card-number">&mdash;</strong>

                                <div class="card-bottom d-flex align-items-center justify-content-between">

                                    Gerenciar produtos
                                    <i class="bi bi-arrow-up-right"></i>

                                </div>

                            </button>

                        </div>

                        <!-- Indicador de categorias -->
                        <div class="col-12 col-md-6 col-xl-4">

                            <button type="button"
                                    class="card dashboard-card w-100 h-100"
                                    data-section="categorias">

                                <div class="card-top d-flex align-items-center justify-content-between">

                                    <span>Categorias cadastradas</span>
                                    <i class="bi bi-collection"></i>

                                </div>

                                <strong class="card-number">&mdash;</strong>

                                <div class="card-bottom d-flex align-items-center justify-content-between">

                                    Gerenciar categorias
                                    <i class="bi bi-arrow-up-right"></i>

                                </div>

                            </button>

                        </div>

                        <!-- Indicador de clientes -->
                        <div class="col-12 col-md-6 col-xl-4">

                            <button type="button"
                                    class="card dashboard-card w-100 h-100"
                                    data-section="clientes">

                                <div class="card-top d-flex align-items-center justify-content-between">

                                    <span>Clientes cadastrados</span>
                                    <i class="bi bi-people"></i>

                                </div>

                                <strong class="card-number">&mdash;</strong>

                                <div class="card-bottom d-flex align-items-center justify-content-between">

                                    Gerenciar clientes
                                    <i class="bi bi-arrow-up-right"></i>

                                </div>

                            </button>

                        </div>

                    </div>

                    <div class="card admin-panel">

                        <div class="card-body">

                            <h2>Acesso r&aacute;pido</h2>

                            <p>Principais opera&ccedil;&otilde;es da loja.</p>

                            <div class="quick-actions d-flex flex-wrap gap-3 mt-4">

                                <a href="prod/cadastrar/cadastrar.html"
                                   class="btn action-button">

                                    <i class="bi bi-plus-lg"></i>
                                    Novo produto

                                </a>

                                <a href="categoria/Cadastrar/cadastrar.html"
                                   class="btn action-button">

                                    <i class="bi bi-plus-lg"></i>
                                    Nova categoria

                                </a>

                                <a href="cli/cadastrar/index.html"
                                   class="btn action-button">

                                    <i class="bi bi-person-plus"></i>
                                    Novo cliente

                                </a>

                            </div>

                        </div>

                    </div>

                </section>

                <!-- Produtos -->
                <section class="admin-section" id="produtos">

                    <div class="section-heading">

                        <span class="section-label">GERENCIAMENTO</span>

                        <h1>Produtos.</h1>

                        <p>Gerencie o cat&aacute;logo de sneakers da loja.</p>

                    </div>

                    <div class="card admin-panel">

                        <div class="card-body">

                            <h2>Controle de produtos</h2>

                            <div class="operation-list list-group list-group-flush mt-3">

                                <a href="prod/cadastrar/cadastrar.html"
                                   class="list-group-item list-group-item-action">

                                    <i class="bi bi-plus-circle"></i>
                                    Cadastrar produto
                                    <i class="bi bi-chevron-right"></i>

                                </a>

                                <a href="prod/consulta_geral/prod_cons_geral.jsp"
                                   class="list-group-item list-group-item-action">

                                    <i class="bi bi-list-ul"></i>
                                    Listar produtos
                                    <i class="bi bi-chevron-right"></i>

                                </a>

                                <a href="prod/consultar/consultar.html"
                                   class="list-group-item list-group-item-action">

                                    <i class="bi bi-search"></i>
                                    Consultar por ID
                                    <i class="bi bi-chevron-right"></i>

                                </a>

                                <a href="prod/alterar/alterar.html"
                                   class="list-group-item list-group-item-action">

                                    <i class="bi bi-pencil"></i>
                                    Alterar produto
                                    <i class="bi bi-chevron-right"></i>

                                </a>

                                <a href="prod/excluir/excluir.html"
                                   class="list-group-item list-group-item-action">

                                    <i class="bi bi-trash"></i>
                                    Excluir produto
                                    <i class="bi bi-chevron-right"></i>

                                </a>

                            </div>

                        </div>

                    </div>

                </section>

                <!-- Categorias -->
                <section class="admin-section" id="categorias">

                    <div class="section-heading">

                        <span class="section-label">GERENCIAMENTO</span>

                        <h1>Categorias.</h1>

                        <p>Organize as categorias de produtos.</p>

                    </div>

                    <div class="card admin-panel">

                        <div class="card-body">

                            <h2>Controle de categorias</h2>

                            <div class="operation-list list-group list-group-flush mt-3">

                                <a href="categoria/Cadastrar/cadastrar.html"
                                   class="list-group-item list-group-item-action">

                                    <i class="bi bi-plus-circle"></i>
                                    Cadastrar categoria
                                    <i class="bi bi-chevron-right"></i>

                                </a>

                                <a href="categoria/Consultar/consultar_geral.html"
                                   class="list-group-item list-group-item-action">

                                    <i class="bi bi-list-ul"></i>
                                    Listar categorias
                                    <i class="bi bi-chevron-right"></i>

                                </a>

                                <a href="categoria/Consultar/consultar.html"
                                   class="list-group-item list-group-item-action">

                                    <i class="bi bi-search"></i>
                                    Consultar categoria
                                    <i class="bi bi-chevron-right"></i>

                                </a>

                                <a href="categoria/Alterar/alterar.html"
                                   class="list-group-item list-group-item-action">

                                    <i class="bi bi-pencil"></i>
                                    Alterar categoria
                                    <i class="bi bi-chevron-right"></i>

                                </a>

                                <a href="categoria/excluir/excluir.html"
                                   class="list-group-item list-group-item-action">

                                    <i class="bi bi-trash"></i>
                                    Excluir categoria
                                    <i class="bi bi-chevron-right"></i>

                                </a>

                            </div>

                        </div>

                    </div>

                </section>

                <!-- Clientes -->
                <section class="admin-section" id="clientes">

                    <div class="section-heading">

                        <span class="section-label">GERENCIAMENTO</span>

                        <h1>Clientes.</h1>

                        <p>Gerencie os clientes da Drop Culture.</p>

                    </div>

                    <div class="card admin-panel">

                        <div class="card-body">

                            <h2>Controle de clientes</h2>

                            <div class="operation-list list-group list-group-flush mt-3">

                                <a href="cli/cadastrar/index.html"
                                   class="list-group-item list-group-item-action">

                                    <i class="bi bi-person-plus"></i>
                                    Cadastrar cliente
                                    <i class="bi bi-chevron-right"></i>

                                </a>

                                <a href="cli/consulta_geral/cli_cons_geral.jsp"
                                   class="list-group-item list-group-item-action">

                                    <i class="bi bi-list-ul"></i>
                                    Listar clientes
                                    <i class="bi bi-chevron-right"></i>

                                </a>

                                <a href="cli/consultar_id/index.html"
                                   class="list-group-item list-group-item-action">

                                    <i class="bi bi-search"></i>
                                    Consultar por ID
                                    <i class="bi bi-chevron-right"></i>

                                </a>

                                <a href="cli/consultar_nome/index.html"
                                   class="list-group-item list-group-item-action">

                                    <i class="bi bi-search"></i>
                                    Consultar por nome
                                    <i class="bi bi-chevron-right"></i>

                                </a>

                                <a href="cli/alterar/index.html"
                                   class="list-group-item list-group-item-action">

                                    <i class="bi bi-pencil"></i>
                                    Alterar cliente
                                    <i class="bi bi-chevron-right"></i>

                                </a>

                                <a href="cli/excluir/index.html"
                                   class="list-group-item list-group-item-action">

                                    <i class="bi bi-trash"></i>
                                    Excluir cliente
                                    <i class="bi bi-chevron-right"></i>

                                </a>

                            </div>

                        </div>

                    </div>

                </section>

            </main>

            <footer class="admin-footer d-flex flex-column flex-md-row justify-content-between gap-2">

                <span>Drop Culture &copy; 2026</span>
                <span>Painel administrativo</span>

            </footer>

        </div>

    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

    <script src="js/admin.js"></script>

</body>

</html>