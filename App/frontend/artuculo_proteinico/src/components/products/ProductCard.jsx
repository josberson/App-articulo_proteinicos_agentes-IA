
import Card from "react-bootstrap/Card";
import Badge from "react-bootstrap/Badge";
import Button from "react-bootstrap/Button";

import "../../assets/css/components/ProductCard.css";

function ProductCard({
  product,
  onViewDetail,
  onAddToChat
}) {
  return (
    <Card className="product-card h-100">

      {/* Imagen del artículo */}
      <Card.Img
        variant="top"
        src={product.image}
        alt={product.name}
        className="product-image"
      />

      {/* Contenido de la tarjeta */}
      <Card.Body className="d-flex flex-column">

        {/* Nombre */}
        <Card.Title>
          {product.name}
        </Card.Title>

        {/* Tipo */}
        <div className="mb-3">
          <Badge bg="success">
            {product.type}
          </Badge>
        </div>

        {/* Información nutricional */}
        <div className="product-nutrition">

          <p>
            🔥 {product.kcal} kcal
          </p>

          <p>
            💪 {product.protein} g proteína
          </p>

        </div>

        {/* Precio */}
        <h5 className="product-price">
          ${product.price.toFixed(2)}
        </h5>

        {/* Botones */}
        <div className="mt-auto d-grid gap-2">

          <Button
            variant="outline-success"
            onClick={() => onViewDetail(product)}
          >
            Ver detalle
          </Button>

          <Button
            variant="success"
            onClick={() => onAddToChat(product)}
          >
            Agregar al Chat IA
          </Button>

        </div>

      </Card.Body>

    </Card>
  );
}

export default ProductCard;
