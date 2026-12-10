
import { useState } from "react";

import Container from "react-bootstrap/Container";
import Button from "react-bootstrap/Button";
import Alert from "react-bootstrap/Alert";

import ProductGallery from "../components/products/ProductGallery";

// Datos de prueba
const products = [
  {
    id: 1,
    name: "Avena",
    type: "Alimento",
    kcal: 320,
    protein: 28,
    price: 3.50,
    image:
      "https://images.unsplash.com/photo-1517673132405-a56a62b18caf"
  },
  {
    id: 2,
    name: "Yogurt griego",
    type: "Alimento",
    kcal: 120,
    protein: 20,
    price: 2.50,
    image:
      "https://images.unsplash.com/photo-1488477181946-6428a0291777"
  },
  {
    id: 3,
    name: "Bebida proteica",
    type: "Bebida",
    kcal: 200,
    protein: 30,
    price: 4.00,
    image:
      "https://images.unsplash.com/photo-1579722821273-0f6c7d44362f"
  },
  {
    id: 4,
    name: "Pollo",
    type: "Alimento",
    kcal: 165,
    protein: 31,
    price: 5.00,
    image:
      "https://images.unsplash.com/photo-1604503468506-a8da13d82791"
  }
];

function Home() {
  // Productos seleccionados para consultar con IA
  const [selectedProducts, setSelectedProducts] =
    useState([]);

  // Agregar producto a la selección
  function handleAddToChat(product) {
    setSelectedProducts((previousProducts) => {
      // Evitar agregar el mismo artículo dos veces
      const alreadyExists = previousProducts.some(
        (item) => item.id === product.id
      );

      if (alreadyExists) {
        return previousProducts;
      }

      return [...previousProducts, product];
    });
  }

  // Mostrar detalle del producto
  function handleViewDetail(product) {
    alert(
      `${product.name}\n` +
      `${product.kcal} kcal\n` +
      `${product.protein} g de proteína\n` +
      `$${product.price.toFixed(2)}`
    );
  }

  // Eliminar producto de la selección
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

      {/* Galería */}
      <ProductGallery
        products={products}
        onViewDetail={handleViewDetail}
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
