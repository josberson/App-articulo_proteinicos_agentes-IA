
import { useState } from "react";

import Container from "react-bootstrap/Container";
import Button from "react-bootstrap/Button";
import Alert from "react-bootstrap/Alert";

import ProductGallery from "../components/products/ProductGallery";
import ProductDetailModal from"../components/products/ProductDetailModal";

// Datos de prueba

const products = [
  {
    id: 1,
    name: "Avena",
    type: "Alimento",
    description:
      "Avena ideal para complementar desayunos y preparaciones fitness.",

    kcal: 320,
    protein: 28,
    carbs: 54,
    fat: 6,

    price: 3.50,

    image:
      "https://images.unsplash.com/photo-1517673132405-a56a62b18caf"
  },

  {
    id: 2,
    name: "Yogurt griego",
    type: "Alimento",
    description:
      "Yogurt griego para complementar tu alimentación diaria.",

    kcal: 120,
    protein: 20,
    carbs: 8,
    fat: 3,

    price: 2.50,

    image:
      "https://images.unsplash.com/photo-1488477181946-6428a0291777"
  },

  {
    id: 3,
    name: "Bebida proteica",
    type: "Bebida",
    description:
      "Bebida proteica para complementar tus objetivos de entrenamiento.",

    kcal: 200,
    protein: 30,
    carbs: 12,
    fat: 4,

    price: 4.00,

    image:
      "https://images.unsplash.com/photo-1579722821273-0f6c7d44362f"
  },

  {
    id: 4,
    name: "Pollo",
    type: "Alimento",
    description:
      "Fuente de proteína para diferentes preparaciones alimentarias.",

    kcal: 165,
    protein: 31,
    carbs: 0,
    fat: 3.6,

    price: 5.00,

    image:
      "https://images.unsplash.com/photo-1604503468506-a8da13d82791"
  }
];


function Home() {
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
      <ProductGallery
        products={products}
        onViewDetail={handleViewDetail}
        onAddToChat={handleAddToChat}
      />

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
