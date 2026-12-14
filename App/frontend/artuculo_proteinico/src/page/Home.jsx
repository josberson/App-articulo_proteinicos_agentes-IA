
import { useEffect, useState } from "react";

import Container from "react-bootstrap/Container";
import Button from "react-bootstrap/Button";
import Alert from "react-bootstrap/Alert";

import ProductGallery from "../components/products/ProductGallery";
import ProductDetailModal from"../components/products/ProductDetailModal";

function Home() {
  const [products, setProducts] = useState([]);
  const [loadingProducts, setLoadingProducts] = useState(true);
  const [productsError, setProductsError] = useState("");

  useEffect(() => {
    async function loadProducts() {
      try {
        setLoadingProducts(true);
        setProductsError("");

        const response = await fetch("/api/articles");

        if (!response.ok) {
          throw new Error("No se pudo cargar la lista de artículos.");
        }

        const articles = await response.json();
        setProducts(articles);
      } catch (error) {
        setProductsError(error.message);
      } finally {
        setLoadingProducts(false);
      }
    }

    loadProducts();
  }, []);

  // Productos seleccionados para consultar con IA
  const [selectedProducts, setSelectedProducts] =
    useState([]);

  // Estado del producto que queremos consultar
  const [selectedProduct, setSelectedProduct] = useState(null);

   // Estado del modal
  const [showModal, setShowModal] = useState(false);

    // Abrir modal con el producto seleccionado
  function handleViewDetail(product) {
    setSelectedProduct(product);
    setShowModal(true);
  }

    // Cerrar modal
  function handleCloseModal() {
    setShowModal(false);
  }

    // Agregar producto al Chat IA
  function handleAddToChat(product) {

    setSelectedProducts((previousProducts) => {

      const alreadyExists = previousProducts.some(
        (item) => item.id === product.id
      );

      if (alreadyExists) {
        return previousProducts;
      }

      return [...previousProducts, product];
    });

    // Cerramos el modal después de agregar
    setShowModal(false);
  } 

    // Eliminar producto seleccionado
  function handleRemoveProduct(productId) {

    setSelectedProducts((previousProducts) =>
      previousProducts.filter(
        (product) => product.id !== productId
      )
    );

  }

  return (
    <Container fluid>

      {/* Encabezado */}
      <div className="home-header mb-4">

        <h2>Galería de alimentos</h2>

        <p className="text-secondary">
          Selecciona tus alimentos y bebidas proteicas.
        </p>

      </div>

      {/* Galería de productos */}
      {loadingProducts ? (
        <Alert variant="secondary">
          Cargando artículos desde PostgreSQL...
        </Alert>
      ) : productsError ? (
        <Alert variant="danger">
          {productsError}
        </Alert>
      ) : products.length === 0 ? (
        <Alert variant="warning">
          No hay artículos activos disponibles.
        </Alert>
      ) : (
        <ProductGallery
          products={products}
          onViewDetail={handleViewDetail}
          onAddToChat={handleAddToChat}
        />
      )}

      {/* Modal de detalles */}
      <ProductDetailModal
        show={showModal}
        product={selectedProduct}
        onClose={handleCloseModal}
        onAddToChat={handleAddToChat}
      />

      {/* Selección temporal */}
      <div className="mt-5">

        <h4>
          Mi selección para Chat IA
        </h4>

        {selectedProducts.length === 0 ? (
          <Alert variant="info">
            Aún no has seleccionado ningún artículo.
          </Alert>
        ) : (
          <Alert variant="success">

            <p>
              Artículos seleccionados:{" "}
              <strong>
                {selectedProducts.length}
              </strong>
            </p>

            {selectedProducts.map((product) => (
              <div
                key={product.id}
                className="d-flex justify-content-between align-items-center mb-2"
              >

                <span>
                  {product.name}
                </span>

                <Button
                  variant="outline-danger"
                  size="sm"
                  onClick={() =>
                    handleRemoveProduct(product.id)
                  }
                >
                  Eliminar
                </Button>

              </div>
            ))}

          </Alert>
        )}

      </div>

    </Container>
  );
}

export default Home;
