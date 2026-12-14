
import Modal from "react-bootstrap/Modal";
import Button from "react-bootstrap/Button";
import Badge from "react-bootstrap/Badge";
import Row from "react-bootstrap/Row";
import Col from "react-bootstrap/Col";

function ProductDetailModal({
  show,
  product,
  onClose,
  onAddToChat
}) {

  // Si no hay producto seleccionado, no mostramos información
  if (!product) {
    return null;
  }

  const fallbackImage =
    "https://placehold.co/600x400/e9f5ec/198754?text=NutriApp";
  const numericPrice = Number(product.price) || 0;

  return (
    <Modal
      show={show}
      onHide={onClose}
      centered
      size="lg"
    >

      {/* Encabezado */}
      <Modal.Header closeButton>

        <Modal.Title>
          Información del producto
        </Modal.Title>

      </Modal.Header>

      {/* Contenido */}
      <Modal.Body>

        <Row className="g-4">

          {/* Imagen */}
          <Col md={5}>

            <img
              src={product.image || fallbackImage}
              alt={product.name}
              className="img-fluid rounded w-100"
              onError={(event) => {
                event.currentTarget.onerror = null;
                event.currentTarget.src = fallbackImage;
              }}
              style={{
                height: "260px",
                objectFit: "cover"
              }}
            />

          </Col>

          {/* Información */}
          <Col md={7}>

            <Badge bg="success" className="mb-2">
              {product.type}
            </Badge>

            <h3>{product.name}</h3>

            <p className="text-secondary">
              {product.description}
            </p>

            <hr />

            <h5>Información nutricional</h5>

            <div className="nutrition-detail">

              <p>
                🔥 Calorías:
                <strong> {product.kcal} kcal</strong>
              </p>

              <p>
                💪 Proteínas:
                <strong> {product.protein} g</strong>
              </p>

              <p>
                🍞 Carbohidratos:
                <strong> {product.carbs} g</strong>
              </p>

              <p>
                🥑 Grasas:
                <strong> {product.fat} g</strong>
              </p>

            </div>

            <h4 className="text-success mt-3">
              ${numericPrice.toFixed(2)}
            </h4>

          </Col>

        </Row>

      </Modal.Body>

      {/* Pie del modal */}
      <Modal.Footer>

        <Button
          variant="secondary"
          onClick={onClose}
        >
          Cerrar
        </Button>

        <Button
          variant="success"
          onClick={() => onAddToChat(product)}
        >
          Agregar al Chat IA
        </Button>

      </Modal.Footer>

    </Modal>
  );
}

export default ProductDetailModal;
