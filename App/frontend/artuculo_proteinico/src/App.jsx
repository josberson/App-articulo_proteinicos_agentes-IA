
import { useState } from "react";

import Container from "react-bootstrap/Container";
import Navbar from "react-bootstrap/Navbar";
import Nav from "react-bootstrap/Nav";
import Offcanvas from "react-bootstrap/Offcanvas";
import Button from "react-bootstrap/Button";

import "./assets/css/App.css";
import Home from "./page/Home";


function App() {
  // Página que se mostrará actualmente
  const [currentPage, setCurrentPage] = useState("home");

  // Control del menú móvil
  const [showMenu, setShowMenu] = useState(false);

  // Función para navegar entre módulos
  function handleNavigation(page) {
    setCurrentPage(page);
    setShowMenu(false);
  }

  return (
    <div className="nutriapp">

      {/* NAVBAR SUPERIOR */}
      <Navbar
        bg="white"
        className="nutri-navbar shadow-sm"
      >
        <Container fluid>

          <Navbar.Brand className="fw-bold text-success">
            NutriApp
          </Navbar.Brand>

          {/* Botón visible en pantallas pequeñas */}
          <Button
            variant="success"
            className="d-lg-none"
            onClick={() => setShowMenu(true)}
          >
            ☰ Menú
          </Button>

        </Container>
      </Navbar>

      {/* CONTENIDO PRINCIPAL */}
      <div className="nutri-layout">

        {/* SIDEBAR PARA PC */}
        <aside className="nutri-sidebar d-none d-lg-flex">

          <h5 className="text-white mb-4">
            Menú principal
          </h5>

          <Nav className="flex-column gap-2">

            <Nav.Link
              active={currentPage === "home"}
              onClick={() => handleNavigation("home")}
            >
              🏠 Inicio
            </Nav.Link>

            <Nav.Link
              active={currentPage === "chat"}
              onClick={() => handleNavigation("chat")}
            >
              🤖 Chat IA
            </Nav.Link>

            <Nav.Link
              active={currentPage === "collections"}
              onClick={() => handleNavigation("collections")}
            >
              📁 Colecciones
            </Nav.Link>

          </Nav>

        </aside>

        {/* SIDEBAR PARA MÓVIL */}
        <Offcanvas
          show={showMenu}
          onHide={() => setShowMenu(false)}
          placement="start"
          className="nutri-mobile-menu"
        >

          <Offcanvas.Header closeButton>
            <Offcanvas.Title>
              NutriApp
            </Offcanvas.Title>
          </Offcanvas.Header>

          <Offcanvas.Body>

            <Nav className="flex-column gap-3">

              <Nav.Link
                onClick={() => handleNavigation("home")}
              >
                🏠 Inicio
              </Nav.Link>

              <Nav.Link
                onClick={() => handleNavigation("chat")}
              >
                🤖 Chat IA
              </Nav.Link>

              <Nav.Link
                onClick={() => handleNavigation("collections")}
              >
                📁 Colecciones
              </Nav.Link>

            </Nav>

          </Offcanvas.Body>

        </Offcanvas>

        {/* ÁREA DINÁMICA */}
        <main className="nutri-content">

          {currentPage === "home" && (
            <Home />
          )}

          {currentPage === "chat" && (
            <Container fluid>
              <h2>Chat IA Nutricional</h2>
              <p>
                Aquí construiremos el asistente con Ollama.
              </p>
            </Container>
          )}

          {currentPage === "collections" && (
            <Container fluid>
              <h2>Mis colecciones</h2>
              <p>
                Aquí podrás guardar tus alimentos y bebidas.
              </p>
            </Container>
          )}

        </main>

      </div>

    </div>
  );
}

export default App;

