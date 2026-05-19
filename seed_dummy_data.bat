@echo off
setlocal
 
set "URL=http://localhost:8080/data"
set "HDR=Content-Type: application/json"
 
echo === Seedowanie taskow do %URL% ===
echo.
 
REM ===== TODO =====
 
echo [1] Migracja bazy do PostgreSQL 17
curl -s -X POST %URL% -H "%HDR%" ^
  -d "{\"title\":\"Migracja bazy do PostgreSQL 17\",\"description\":\"Przeniesienie danych produkcyjnych ze starej instancji oraz aktualizacja sterownikow JDBC\",\"status\":\"TODO\",\"priority\":\"HIGH\",\"dueDate\":\"2027-03-15 14:00\"}"
echo.
 
echo [2] Aktualizacja Spring Boot do 3.5
curl -s -X POST %URL% -H "%HDR%" ^
  -d "{\"title\":\"Aktualizacja Spring Boot do 3.5\",\"description\":\"Podniesienie wersji frameworka i naprawa breaking changes w modulach security oraz data\",\"status\":\"TODO\",\"priority\":\"MEDIUM\",\"dueDate\":\"2027-05-20 09:00\"}"
echo.
 
echo [3] Wdrozenie pipeline CI/CD w GitLab
curl -s -X POST %URL% -H "%HDR%" ^
  -d "{\"title\":\"Wdrozenie pipeline CI/CD w GitLab\",\"description\":\"Konfiguracja buildow, testow integracyjnych i automatycznego deploymentu na stage\",\"status\":\"TODO\",\"priority\":\"HIGH\",\"dueDate\":\"2027-04-10 12:00\"}"
echo.
 
echo [4] Wdrozenie monitoringu Prometheus + Grafana
curl -s -X POST %URL% -H "%HDR%" ^
  -d "{\"title\":\"Wdrozenie monitoringu Prometheus + Grafana\",\"description\":\"Konfiguracja metryk aplikacyjnych i dashboardow dla zespolu DevOps\",\"status\":\"TODO\",\"priority\":\"LOW\",\"dueDate\":\"2027-11-30 17:00\"}"
echo.
 
echo [5] Audit bezpieczenstwa wg OWASP Top 10
curl -s -X POST %URL% -H "%HDR%" ^
  -d "{\"title\":\"Audit bezpieczenstwa wg OWASP Top 10\",\"description\":\"Pelen przeglad aplikacji pod katem XSS, SQL injection, IDOR oraz problemow z autoryzacja\",\"status\":\"TODO\",\"priority\":\"CRITICAL\",\"dueDate\":\"2027-02-05 10:00\"}"
echo.
 
echo [6] Wdrozenie Redis jako cache warstwy aplikacyjnej
curl -s -X POST %URL% -H "%HDR%" ^
  -d "{\"title\":\"Wdrozenie Redis jako cache warstwy aplikacyjnej\",\"description\":\"Cachowanie wynikow zapytan i sesji uzytkownikow\",\"status\":\"TODO\",\"priority\":\"MEDIUM\",\"dueDate\":\"2027-06-22 13:15\"}"
echo.
 
echo [7] Migracja frontu z Angular 12 na React 19
curl -s -X POST %URL% -H "%HDR%" ^
  -d "{\"title\":\"Migracja frontu z Angular 12 na React 19\",\"description\":\"Stopniowe przepisywanie modulow, integracja z istniejacym backendem REST\",\"status\":\"TODO\",\"priority\":\"HIGH\",\"dueDate\":\"2027-10-15 16:00\"}"
echo.
 
echo [8] Konfiguracja klastra Kubernetes na produkcji
curl -s -X POST %URL% -H "%HDR%" ^
  -d "{\"title\":\"Konfiguracja klastra Kubernetes na produkcji\",\"description\":\"Setup node poolow, ingress, autoskalowania oraz polityk sieciowych\",\"status\":\"TODO\",\"priority\":\"HIGH\",\"dueDate\":\"2027-08-01 11:00\"}"
echo.
 
echo [9] Pisanie testow jednostkowych dla controllerow
curl -s -X POST %URL% -H "%HDR%" ^
  -d "{\"title\":\"Pisanie testow jednostkowych dla controllerow\",\"status\":\"TODO\",\"priority\":\"MEDIUM\",\"dueDate\":\"2027-04-25 15:00\"}"
echo.
 
echo [10] Wdrozenie feature flag systemu (Unleash)
curl -s -X POST %URL% -H "%HDR%" ^
  -d "{\"title\":\"Wdrozenie feature flag systemu (Unleash)\",\"description\":\"Mozliwosc wlaczania funkcji per srodowisko bez deploymentu\",\"status\":\"TODO\",\"priority\":\"MEDIUM\",\"dueDate\":\"2027-09-12 14:30\"}"
echo.
 
echo [11] Setup WAF (Web Application Firewall) na produkcji
curl -s -X POST %URL% -H "%HDR%" ^
  -d "{\"title\":\"Setup WAF na produkcji\",\"description\":\"Konfiguracja regul Cloudflare WAF i monitoring podejrzanego ruchu\",\"status\":\"TODO\",\"priority\":\"HIGH\",\"dueDate\":\"2027-03-30 09:45\"}"
echo.
 
echo [12] Wdrozenie ELK stack do centralnego logowania
curl -s -X POST %URL% -H "%HDR%" ^
  -d "{\"title\":\"Wdrozenie ELK stack do centralnego logowania\",\"description\":\"Elasticsearch + Logstash + Kibana, integracja ze wszystkimi mikroserwisami\",\"status\":\"TODO\",\"priority\":\"LOW\",\"dueDate\":\"2027-12-20 17:00\"}"
echo.
 
REM ===== IN_PROGRESS =====
 
echo [13] Refaktoryzacja modulu autoryzacji
curl -s -X POST %URL% -H "%HDR%" ^
  -d "{\"title\":\"Refaktoryzacja modulu autoryzacji\",\"description\":\"Przepisanie logiki JWT i wprowadzenie refresh tokenow\",\"status\":\"IN_PROGRESS\",\"priority\":\"CRITICAL\",\"dueDate\":\"2027-02-28 16:30\"}"
echo.
 
echo [14] Naprawa bugow w API zamowien
curl -s -X POST %URL% -H "%HDR%" ^
  -d "{\"title\":\"Naprawa bugow w API zamowien\",\"description\":\"Rozwiazanie zgloszen z Jiry dotyczacych naliczania VAT oraz timeoutow przy duzych zamowieniach\",\"status\":\"IN_PROGRESS\",\"priority\":\"HIGH\",\"dueDate\":\"2027-07-05 15:45\"}"
echo.
 
echo [15] Migracja z REST na GraphQL dla modulu produktow
curl -s -X POST %URL% -H "%HDR%" ^
  -d "{\"title\":\"Migracja z REST na GraphQL dla modulu produktow\",\"description\":\"Wdrozenie Apollo Server i przepisanie endpointow\",\"status\":\"IN_PROGRESS\",\"priority\":\"MEDIUM\",\"dueDate\":\"2027-05-08 11:30\"}"
echo.
 
echo [16] Konfiguracja Elasticsearch dla wyszukiwarki produktow
curl -s -X POST %URL% -H "%HDR%" ^
  -d "{\"title\":\"Konfiguracja Elasticsearch dla wyszukiwarki produktow\",\"description\":\"Indeksowanie katalogu i implementacja autocomplete\",\"status\":\"IN_PROGRESS\",\"priority\":\"MEDIUM\",\"dueDate\":\"2027-06-14 10:00\"}"
echo.
 
echo [17] Setup OAuth2 z Keycloak
curl -s -X POST %URL% -H "%HDR%" ^
  -d "{\"title\":\"Setup OAuth2 z Keycloak\",\"description\":\"Centralizacja logowania dla wszystkich aplikacji wewnetrznych\",\"status\":\"IN_PROGRESS\",\"priority\":\"HIGH\",\"dueDate\":\"2027-04-18 14:00\"}"
echo.
 
echo [18] Naprawa memory leak w mikroserwisie notification-service
curl -s -X POST %URL% -H "%HDR%" ^
  -d "{\"title\":\"Naprawa memory leak w notification-service\",\"description\":\"Profilowanie heap dump, identyfikacja niezamykanych polaczen do RabbitMQ\",\"status\":\"IN_PROGRESS\",\"priority\":\"CRITICAL\",\"dueDate\":\"2027-01-25 18:00\"}"
echo.
 
echo [19] Refaktoryzacja modulu platnosci
curl -s -X POST %URL% -H "%HDR%" ^
  -d "{\"title\":\"Refaktoryzacja modulu platnosci\",\"description\":\"Wydzielenie integracji ze Stripe i PayU do osobnego adaptera, dodanie idempotencji\",\"status\":\"IN_PROGRESS\",\"priority\":\"CRITICAL\",\"dueDate\":\"2027-03-08 12:30\"}"
echo.
 
echo [20] Naprawa race condition w queue handlerze
curl -s -X POST %URL% -H "%HDR%" ^
  -d "{\"title\":\"Naprawa race condition w queue handlerze\",\"description\":\"Przy duzym ruchu zdarzaja sie duplikaty - dodanie distributed lock przez Redis\",\"status\":\"IN_PROGRESS\",\"priority\":\"CRITICAL\",\"dueDate\":\"2027-02-12 09:15\"}"
echo.
 
echo [21] Pisanie skryptow Terraform dla infrastruktury staging
curl -s -X POST %URL% -H "%HDR%" ^
  -d "{\"title\":\"Pisanie skryptow Terraform dla infrastruktury staging\",\"description\":\"Pelna automatyzacja stawiania srodowiska od zera\",\"status\":\"IN_PROGRESS\",\"priority\":\"LOW\",\"dueDate\":\"2027-11-05 16:00\"}"
echo.
 
REM ===== COMPLETED (completedAt ustawi sie samo przez beforeValidate) =====
 
echo [22] Code review pull requestow zespolu
curl -s -X POST %URL% -H "%HDR%" ^
  -d "{\"title\":\"Code review pull requestow zespolu\",\"description\":\"Przeglad otwartych PR-ow z ostatniego sprintu i merge zatwierdzonych zmian\",\"status\":\"COMPLETED\",\"priority\":\"LOW\",\"dueDate\":\"2027-01-12 10:00\"}"
echo.
 
echo [23] Aktualizacja zaleznosci Maven do najnowszych wersji
curl -s -X POST %URL% -H "%HDR%" ^
  -d "{\"title\":\"Aktualizacja zaleznosci Maven\",\"description\":\"Bump bibliotek z CVE i przetestowanie kompatybilnosci\",\"status\":\"COMPLETED\",\"priority\":\"MEDIUM\",\"dueDate\":\"2027-01-20 15:00\"}"
echo.
 
echo [24] Update certyfikatow SSL na produkcji
curl -s -X POST %URL% -H "%HDR%" ^
  -d "{\"title\":\"Update certyfikatow SSL na produkcji\",\"description\":\"Wymiana wygasajacych certyfikatow Lets Encrypt na wildcardowy\",\"status\":\"COMPLETED\",\"priority\":\"HIGH\",\"dueDate\":\"2027-02-01 08:00\"}"
echo.
 
echo [25] Dokumentacja API w OpenAPI/Swagger
curl -s -X POST %URL% -H "%HDR%" ^
  -d "{\"title\":\"Dokumentacja API w OpenAPI/Swagger\",\"description\":\"Adnotacje na controllerach i publikacja Swagger UI\",\"status\":\"COMPLETED\",\"priority\":\"LOW\",\"dueDate\":\"2027-03-22 13:00\"}"
echo.
 
echo [26] Migracja z Mockito 4 na Mockito 5
curl -s -X POST %URL% -H "%HDR%" ^
  -d "{\"title\":\"Migracja z Mockito 4 na Mockito 5\",\"status\":\"COMPLETED\",\"priority\":\"LOW\",\"dueDate\":\"2027-02-18 14:00\"}"
echo.
 
echo [27] Hardening konfiguracji nginx
curl -s -X POST %URL% -H "%HDR%" ^
  -d "{\"title\":\"Hardening konfiguracji nginx\",\"description\":\"Wylaczenie starych ciphersuite, dodanie HSTS, rate limiting\",\"status\":\"COMPLETED\",\"priority\":\"HIGH\",\"dueDate\":\"2027-04-02 10:30\"}"
echo.
 
REM ===== CANCELLED =====
 
echo [28] Migracja z Jenkins na GitHub Actions
curl -s -X POST %URL% -H "%HDR%" ^
  -d "{\"title\":\"Migracja z Jenkins na GitHub Actions\",\"description\":\"Porzucone - klient zdecydowal sie zostac przy Jenkinsie z powodow licencyjnych\",\"status\":\"CANCELLED\",\"priority\":\"MEDIUM\",\"dueDate\":\"2027-05-30 12:00\"}"
echo.
 
echo [29] Naprawa CORS issues na starym endpoincie
curl -s -X POST %URL% -H "%HDR%" ^
  -d "{\"title\":\"Naprawa CORS issues na starym endpoincie\",\"description\":\"Anulowane - endpoint zostal wycofany w ramach refaktoryzacji\",\"status\":\"CANCELLED\",\"priority\":\"LOW\",\"dueDate\":\"2027-03-10 11:00\"}"
echo.
 
echo [30] Wdrozenie wlasnego systemu logowania (zamiast Keycloak)
curl -s -X POST %URL% -H "%HDR%" ^
  -d "{\"title\":\"Wdrozenie wlasnego systemu logowania\",\"description\":\"Zastapione przez zadanie nr 17 - integracja z Keycloak\",\"status\":\"CANCELLED\",\"priority\":\"HIGH\",\"dueDate\":\"2027-04-18 14:00\"}"
echo.
 
echo [31] Migracja serwerow z AWS na wlasna serwerownie
curl -s -X POST %URL% -H "%HDR%" ^
  -d "{\"title\":\"Migracja serwerow z AWS na wlasna serwerownie\",\"description\":\"Projekt anulowany po analizie kosztow - zostajemy w chmurze\",\"status\":\"CANCELLED\",\"priority\":\"CRITICAL\",\"dueDate\":\"2027-09-30 16:00\"}"
echo.
 
REM ===== Taski bez dueDate / bez description (test nullable) =====
 
echo [32] Refaktoryzacja modulu raportowania (bez deadline)
curl -s -X POST %URL% -H "%HDR%" ^
  -d "{\"title\":\"Refaktoryzacja modulu raportowania\",\"description\":\"Optymalizacja generowania raportow PDF\",\"status\":\"TODO\",\"priority\":\"MEDIUM\"}"
echo.
 
echo [33] Cleanup starych branchy w repo
curl -s -X POST %URL% -H "%HDR%" ^
  -d "{\"title\":\"Cleanup starych branchy w repo\",\"status\":\"TODO\",\"priority\":\"LOW\"}"
echo.
 
echo [34] Optymalizacja zapytan SQL w module statystyk
curl -s -X POST %URL% -H "%HDR%" ^
  -d "{\"title\":\"Optymalizacja zapytan SQL w module statystyk\",\"description\":\"Dodanie indeksow i przepisanie wolnych zapytan\",\"status\":\"TODO\",\"priority\":\"MEDIUM\",\"dueDate\":\"2027-09-18 11:30\"}"
echo.
 
echo [35] Spotkanie z architektem ws. event sourcingu
curl -s -X POST %URL% -H "%HDR%" ^
  -d "{\"title\":\"Spotkanie z architektem ws. event sourcingu\",\"status\":\"COMPLETED\",\"priority\":\"MEDIUM\",\"dueDate\":\"2027-01-08 09:00\"}"
echo.
 
echo.
echo === Gotowe ===
pause
endlocal