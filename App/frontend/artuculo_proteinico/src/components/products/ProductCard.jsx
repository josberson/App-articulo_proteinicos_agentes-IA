
import Card from "react-bootstrap/Card";
import Badge from "react-bootstrap/Badge";
import Button from "react-bootstrap/Button";

import "../../assets/css/components/ProductCard.css";

function ProductCard({
  product,
  onViewDetail,
  onAddToChat
}) {
  const fallbackImage =
    "https://placehold.co/600x400/e9f5ec/198754?text=NutriApp";

  const numericPrice = Number(product.price) || 0;

  return (
    <Card className="product-card h-100">

      {/* Imagen del artículo */}
      <Card.Img
        variant="top"
        src={product.image || fallbackImage}
        alt={product.name}
        className="product-image"
        onError={(event) => {
          event.currentTarget.onerror = null;
          event.currentTarget.src = fallbackImage;
        }}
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
          ${numericPrice.toFixed(2)}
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
