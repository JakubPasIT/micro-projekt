# micro-projekt

Prosty system mikroserwisowy (Spring Boot + Eureka + Spring Cloud Gateway + PostgreSQL + statyczny frontend), uruchamiany w całości przez Docker Compose.

## Architektura

| Serwis | Rola | Port (host) |
|---|---|---|
| `postgres-db` | Baza danych PostgreSQL z tabelą `products` | 5432 |
| `discovery` | Eureka Server — rejestr mikroserwisów | 8761 |
| `backend` (product-service) | Logika biznesowa, REST API `/api/products`, JPA + PostgreSQL | 8081 (wewnętrznie) |
| `gateway` (api-gateway) | Pojedynczy punkt wejścia, przekierowuje ruch do backendu przez Eurekę | 8080 |
| `frontend` | Statyczna strona HTML (logowanie + pobieranie produktów) | 80 |

Przepływ danych: **frontend → gateway (8080) → backend → postgres-db**

## Wymagania

- **Docker Desktop** zainstalowany i uruchomiony
- Wolne porty na komputerze: `80`, `5432`, `8080`, `8761`

## Uruchomienie

1. Otwórz terminal w głównym folderze projektu:

```bash
   cd micro-projekt
```

2. Zbuduj i uruchom wszystkie kontenery:

```bash
   docker-compose up --build
```

3. Poczekaj, aż logi się "uspokoją". Szukaj linijek potwierdzających start serwisów Javowych.

## Jak zobaczyć działanie

1. Wejdź w przeglądarce na **http://localhost**
2. Zaloguj się: login `admin`, hasło `admin`
3. Kliknij **"Pobierz dane z PostgreSQL"**

Konsola Eureki: **http://localhost:8761**

## Zatrzymanie

```bash
docker-compose down
```
