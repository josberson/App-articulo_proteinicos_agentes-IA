
import { useState } from "react";

import Row from "react-bootstrap/Row";
import Col from "react-bootstrap/Col";

import ProductCard from "./ProductCard";

const PRODUCTS_PER_PAGE = 8;

function ProductGallery({
  products,
  onViewDetail,
  onAddToChat
}) {
  const [currentPage, setCurrentPage] = useState(1);
  const totalPages = Math.ceil(products.length / PRODUCTS_PER_PAGE);
  const page = Math.min(currentPage, totalPages || 1);
  const startIndex = (page - 1) * PRODUCTS_PER_PAGE;
  const visibleProducts = products.slice(
    startIndex,
    startIndex + PRODUCTS_PER_PAGE
  );

  return (
    <>
      <Row className="g-4">

        {visibleProducts.map((product) => (
          <Col
            key={product.id}
            xs={12}
            sm={6}
            md={4}
            lg={3}
          >

            <ProductCard
              product={product}
              onViewDetail={onViewDetail}
              onAddToChat={onAddToChat}
            />

          </Col>
        ))}

      </Row>

      {totalPages > 1 && (
        <div className="d-flex flex-column flex-sm-row justify-content-between align-items-center gap-2 mt-4">
          <small className="text-secondary" aria-live="polite">
            Mostrando {startIndex + 1}-
            {Math.min(startIndex + PRODUCTS_PER_PAGE, products.length)} de {products.length} artículos
          </small>

          <nav aria-label="Paginación de artículos">
            <ul className="pagination mb-0">
              <li className={`page-item${page === 1 ? " disabled" : ""}`}>
                <button
                  className="page-link"
                  type="button"
                  onClick={() => setCurrentPage(page - 1)}
                  disabled={page === 1}
                  aria-label="Página anterior"
                >
                  Anterior
                </button>
              </li>
              {Array.from({ length: totalPages }, (_, index) => index + 1).map(
                (pageNumber) => (
                  <li
                    className={`page-item${pageNumber === page ? " active" : ""}`}
                    key={pageNumber}
                  >
                    <button
                      className="page-link"
                      type="button"
                      onClick={() => setCurrentPage(pageNumber)}
                      aria-label={`Página ${pageNumber}`}
                      aria-current={pageNumber === page ? "page" : undefined}
                    >
                      {pageNumber}
                    </button>
                  </li>
                )
              )}
              <li className={`page-item${page === totalPages ? " disabled" : ""}`}>
                <button
                  className="page-link"
                  type="button"
                  onClick={() => setCurrentPage(page + 1)}
                  disabled={page === totalPages}
                  aria-label="Página siguiente"
                >
                  Siguiente
                </button>
              </li>
            </ul>
          </nav>
        </div>
      )}
    </>
  );
}

export default ProductGallery;
