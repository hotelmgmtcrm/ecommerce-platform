# Ecommerce Platform - Spring Boot Backend

This is a modern ecommerce platform backend built with Spring Boot, JPA, and H2 (for development).

## Tech Stack
- **Spring Boot 3.4.1**
- **Java 17**
- **Maven**
- **H2 Database** (In-memory)
- **Spring Security** (Basic configured)
- **Lombok**
- **Validation API**

## Getting Started

### Prerequisites
- Java 17 or higher installed.

### Run the Application
```bash
./mvnw spring-boot:run
```

The application will start on `http://localhost:8080`.

## API Endpoints

### Products
- `GET /api/products` - List all products
- `GET /api/products/{id}` - Get product by ID
- `GET /api/products/category/{category}` - Filter by category
- `POST /api/products` - Create new product
- `PUT /api/products/{id}` - Update product
- `DELETE /api/products/{id}` - Remove product

### H2 Console
Access the in-memory database at: `http://localhost:8080/h2-console`
- **JDBC URL:** `jdbc:h2:mem:ecomdb`
- **User:** `sa`
- **Password:** `password`

## Initial Data
The application automatically seeds some sample products for:
- Electronics
- Fashion
- Accessories
# ecommerce-platform
