# Test Suite - Automatización

Solucion a la prueba tecnica de QA usando Ruby, BDD y Page Object Model.

## Estructura del Proyecto

```
qa-automation-test/
│
├── Front-End/              # Problema 1: Automatizacion Web
│   ├── features/           # Archivos .feature (Gherkin)
│   ├── pages/              # Page Objects (POM)
│   ├── steps/              # Step Definitions
│   └── support/            # Configuracion
│
├── API/                    # Problema 2: Automatizacion API
│   ├── features/           # Archivos .feature
│   ├── steps/              # Step Definitions
│   ├── contracts/          # JSON Schemas
│   └── support/            # Configuracion
│
├── Logica/                 # Problema 3: Pruebas de Logica
│   ├── lib/                # Funciones de logica
│   └── spec/               # Tests con RSpec
│
└── README.md
```

## Tecnologias

| Tecnologia | Uso |
|------------|-----|
| Ruby 3.0+ | Lenguaje principal |
| Cucumber | BDD Framework |
| RSpec | Testing Framework |
| Capybara | Automatizacion web |
| Selenium | WebDriver |
| SitePrism | Page Object Model |
| HTTParty | Cliente HTTP |
| JSON Schema | Contract Testing |

## Requisitos

- Ruby >= 3.0.0
- Bundler
- Google Chrome


## Instalacion

```bash
# Clonar repositorio
git clone <repo-url>
cd qa-automation-test

# Instalar dependencias de cada modulo
cd Front-End && bundle install && cd ..
cd API && bundle install && cd ..
cd Logica && bundle install && cd ..
```

## Ejecucion

### Front-End
```bash
cd Front-End
rake test                 # Todas las pruebas
rake test:tag[login]      # Solo login
rake test:tag[dashboard]  # Solo dashboard
rake test:tag[balance]    # Un escenario especifico
```

### API
```bash
cd API
rake test                      # Todas las pruebas
rake test:tag[crear_usuario]   # Solo crear usuario
rake test:tag[contrato_post]   # Solo contrato POST
```

### Logica
```bash
cd Logica
rake spec     # Todas las pruebas
```

## Cobertura de Pruebas

### Problema 1: Front-End
| Requisito | Estado |
|-----------|--------|
| Login con testuser/testpassword | OK |
| Redireccion a pagina de gastos | OK |
| 6 transacciones en tabla | OK |
| Balance total = 350 | OK |
| Credito disponible = 17,800 | OK |
| Valores positivos en verde | OK |
| Valores negativos en rojo | OK |

### Problema 2: API
| Requisito | Estado |
|-----------|--------|
| POST /users (201) | OK |
| GET /users/{id} (200) | OK |
| Contract testing | OK |

### Problema 3: Logica
| Reto | Estado |
|------|--------|
| Numeros primos | OK |
| Ordenamiento cadenas | OK |
| Palindromos | OK |
| Fibonacci | OK |
| Suma de dos numeros | OK |

## Patrones de Diseno

### Page Object Model (POM)
```
pages/
├── base_page.rb      # Clase padre
├── login_page.rb     # Elementos y acciones de login
└── dashboard_page.rb # Elementos y acciones del dashboard
```

### Principios SOLID
- S: Cada Page Object tiene una sola responsabilidad
- O: BasePage extensible sin modificacion
- L: Pages heredan correctamente de BasePage
- I: Interfaces segregadas (steps separados)
- D: Configuracion inyectada via ENV
