<div align="center">

# Medium Clone API Spec

**The complete OpenAPI specification for building a Medium.com-style blogging platform.**
**Mix any frontend with any backend — they all share one API contract.**

[![OpenAPI](https://img.shields.io/badge/OpenAPI-3.1-85EA2D?style=for-the-badge&logo=openapiinitiative&logoColor=black)](https://spec.openapis.org/oas/v3.1.0)
[![Playwright](https://img.shields.io/badge/Playwright-E2E-45ba4b?style=for-the-badge&logo=playwright&logoColor=white)](https://playwright.dev)
[![Astro](https://img.shields.io/badge/Docs-Astro-FF5D01?style=for-the-badge&logo=astro&logoColor=white)](https://astro.build)
[![TypeScript](https://img.shields.io/badge/TypeScript-5.9-3178C6?style=for-the-badge&logo=typescript&logoColor=white)](https://typescriptlang.org)
[![License](https://img.shields.io/badge/License-MIT-22c55e?style=for-the-badge)](LICENSE)

**The TodoMVC of full-stack apps — but actually realistic.**

</div>

---

## What Is This?

Most demo apps are too simple to teach you anything useful. Medium Clone API Spec solves this by defining a **complete, production-realistic API** for a Medium.com-style blogging platform — with articles, comments, user profiles, social follow/unfollow, article favorites, and JWT authentication.

Any developer can build their own frontend or backend implementation and verify it works correctly against this spec. The result: over 100 real-world implementations across every major language and framework — all interchangeable because they all speak the same API.

**Think of it as the Rosetta Stone of full-stack web development.**

---

## Screenshots

### Platform Overview — Mix Any Frontend With Any Backend
![Platform Overview](./assets/media/hero.png)

### API Reference — Full OpenAPI 3.1 Spec With Examples
![API Spec](./assets/media/api-spec.png)

### E2E Test Suite — Playwright Tests Validate Every Frontend
![E2E Tests](./assets/media/e2e-tests.png)

### Documentation Site — Built With Astro + Starlight
![Docs Site](./assets/media/docs-site.png)

---

## Why This Project?

| The Problem | The Solution |
|---|---|
| Todo apps don't teach real-world patterns | A full blogging platform with auth, social features, pagination |
| Frontend and backend teams use different contracts | One shared OpenAPI 3.1 spec everyone implements |
| Hard to verify if your implementation is correct | Full Hurl + Bruno API test suite runs against any backend |
| No way to test a frontend without a real backend | Playwright E2E suite validates any frontend against the hosted API |
| 100+ implementations with no quality standard | Spec-compliance test suite separates passing from failing |

---

## Tech Stack

### Documentation Site
| Technology | Version | Role |
|---|---|---|
| **Astro** | 5.16+ | Static site generator — fast, content-focused |
| **Starlight** | 0.37+ | Beautiful documentation theme for Astro |
| **React** | 19 | Interactive components within docs |
| **Tailwind CSS** | 4 | Utility-first styling |
| **TypeScript** | 5.9 | Type safety throughout |

### API Specification & Testing
| Technology | Role |
|---|---|
| **OpenAPI 3.1** | Industry-standard API contract format |
| **Hurl** | HTTP test runner — validates any backend with one command |
| **Bruno** | API client & test runner with a GUI |
| **Playwright** | End-to-end browser test suite for frontend validation |

---

## Features

### API Specification
- [x] Full OpenAPI 3.1 compliant specification
- [x] User registration and JWT authentication
- [x] Article CRUD — create, read, update, delete with slugs
- [x] Article tags — filter and search by tag
- [x] Comments on articles — add and delete
- [x] User profiles — view, follow, unfollow
- [x] Article favorites — favorite/unfavorite with count
- [x] Article feed — personalized feed from followed users
- [x] Pagination on all list endpoints
- [x] Consistent error response format across all endpoints

### Testing Infrastructure
- [x] Hurl API test suite — runs against any backend in one command
- [x] Bruno collection — GUI-based API exploration and testing
- [x] Playwright E2E suite — validates any frontend implementation
- [x] Auth flow tests — register, login, token persistence
- [x] Article tests — full CRUD with edge cases
- [x] Comment tests — add, delete, load on page
- [x] Social feature tests — follow, favorite, feed
- [x] Error handling tests — 401, 404, 422 scenarios
- [x] XSS security tests — sanitization validation
- [x] URL navigation tests — deep linking and routing

### Documentation
- [x] Complete backend API endpoint reference
- [x] Request and response examples for every endpoint
- [x] Frontend routing specification
- [x] HTML templates for consistent UI across implementations
- [x] Shared CSS theme — all frontends look identical
- [x] Implementation creation guide for contributors
- [x] Hosted public API at api.medium-clone-spec.dev

---

## Project Structure

```
medium-clone-api-spec/
│
├── assets/
│   ├── media/                      # Screenshots, logos, images
│   └── theme/
│       └── styles.css              # Shared CSS theme for all frontends
│
├── docs/                           # Documentation site (Astro + Starlight)
│   └── src/
│       └── content/docs/
│           ├── specifications/
│           │   ├── backend/
│           │   │   ├── endpoints.md        # Full API endpoint reference
│           │   │   ├── api-response-format.md
│           │   │   ├── error-handling.md
│           │   │   └── introduction.md
│           │   └── frontend/
│           │       ├── routing.md          # Required frontend routes
│           │       ├── templates.md        # HTML template spec
│           │       ├── styles.md           # CSS theme usage
│           │       └── tests.md
│           ├── implementation-creation/
│           │   ├── introduction.md         # How to build a new implementation
│           │   ├── expectations.md
│           │   └── features.md
│           └── community/
│               ├── authors.md
│               └── resources.md
│
├── specs/
│   ├── api/
│   │   ├── openapi.yml             # Complete OpenAPI 3.1 specification
│   │   ├── hurl/                   # API tests in Hurl format
│   │   │   ├── auth.hurl           # Auth endpoint tests
│   │   │   ├── articles.hurl       # Article CRUD tests
│   │   │   ├── comments.hurl       # Comment tests
│   │   │   ├── favorites.hurl      # Favorite tests
│   │   │   ├── profiles.hurl       # Profile tests
│   │   │   ├── feed.hurl           # Feed tests
│   │   │   └── tags.hurl           # Tags tests
│   │   └── bruno/                  # Same tests in Bruno format
│   └── e2e/
│       ├── auth.spec.ts            # Authentication E2E tests
│       ├── articles.spec.ts        # Article management tests
│       ├── comments.spec.ts        # Comment feature tests
│       ├── social.spec.ts          # Follow & favorite tests
│       ├── navigation.spec.ts      # Routing & navigation tests
│       ├── xss-security.spec.ts    # Security validation tests
│       ├── error-handling.spec.ts  # Error scenario tests
│       └── helpers/                # Shared test utilities
│
├── Makefile                        # Developer commands
└── README.md
```

---

## API Reference

Base URL: `https://api.medium-clone-spec.dev/api`

Authentication uses **JWT Bearer tokens** in the `Authorization` header.

### Authentication
| Method | Endpoint | Description | Auth |
|---|---|---|---|
| `POST` | `/users/login` | Login — returns JWT token | No |
| `POST` | `/users` | Register new user | No |
| `GET` | `/user` | Get currently logged-in user | Yes |
| `PUT` | `/user` | Update profile (email, bio, image) | Yes |

### Articles
| Method | Endpoint | Description | Auth |
|---|---|---|---|
| `GET` | `/articles` | List articles — filter by tag, author, favorited | Optional |
| `POST` | `/articles` | Create new article with tags | Yes |
| `GET` | `/articles/:slug` | Get single article by slug | Optional |
| `PUT` | `/articles/:slug` | Update article | Yes (author) |
| `DELETE` | `/articles/:slug` | Delete article | Yes (author) |
| `GET` | `/articles/feed` | Personalized feed from followed users | Yes |

### Comments
| Method | Endpoint | Description | Auth |
|---|---|---|---|
| `GET` | `/articles/:slug/comments` | Get all comments on article | Optional |
| `POST` | `/articles/:slug/comments` | Add comment to article | Yes |
| `DELETE` | `/articles/:slug/comments/:id` | Delete comment | Yes (author) |

### Profiles & Social
| Method | Endpoint | Description | Auth |
|---|---|---|---|
| `GET` | `/profiles/:username` | Get user profile | Optional |
| `POST` | `/profiles/:username/follow` | Follow a user | Yes |
| `DELETE` | `/profiles/:username/follow` | Unfollow a user | Yes |
| `POST` | `/articles/:slug/favorite` | Favorite an article | Yes |
| `DELETE` | `/articles/:slug/favorite` | Unfavorite an article | Yes |
| `GET` | `/tags` | Get list of popular tags | No |

---

## Getting Started

### Prerequisites

- [Bun](https://bun.sh) or Node.js 20+ (for docs site)
- [Hurl](https://hurl.dev) (for API testing)
- [Bruno](https://www.usebruno.com) (optional, for GUI testing)
- [Playwright](https://playwright.dev) (for E2E testing)

### Run the Documentation Site

```bash
# Install dependencies
cd docs && bun install

# Start development server
bun run dev
# → http://localhost:4321

# Build for production
bun run build

# Preview production build
bun run preview
```

### Run API Tests Against Any Backend

```bash
# Using Hurl — replace with your backend URL
cd specs/api
./run-api-tests-hurl.sh http://localhost:3000

# Run individual test files
hurl --variable host=http://localhost:3000 hurl/auth.hurl
hurl --variable host=http://localhost:3000 hurl/articles.hurl

# Using Bruno
./run-api-tests-bruno.sh
```

### Run E2E Tests Against Any Frontend

```bash
cd specs/e2e

# Run all tests
npx playwright test

# Run with browser UI visible
npx playwright test --headed

# Run specific test file
npx playwright test auth.spec.ts

# Open Playwright UI
npx playwright test --ui
```

### Makefile Commands

```bash
make help                   # Show all available commands
make documentation-setup    # Install docs dependencies
make documentation-dev      # Start docs dev server
make documentation-build    # Build docs for production
make bruno-generate         # Generate Bruno collection from Hurl files
make bruno-check            # Validate Bruno collection matches Hurl
```

### Environment Variables

```env
# For running E2E tests
APP_URL=http://localhost:4200       # Your frontend URL
API_URL=http://localhost:3000/api   # Your backend API URL

# Use the public hosted API (no backend needed)
API_URL=https://api.medium-clone-spec.dev/api
```

---

## 🔮 Roadmap

| Feature | Priority | Complexity | Description |
|---|---|---|---|
| GraphQL Spec | High | High | Alternative query language spec alongside REST |
| WebSocket Events | Medium | High | Real-time comments and notifications spec |
| Media Uploads Spec | Medium | Medium | Image attachment spec for articles |
| Search Endpoint | High | Low | Full-text article search specification |
| Bookmarks Spec | Low | Low | Save articles for later reading |
| Article Series | Low | Medium | Multi-part article grouping support |
| Rate Limiting Spec | High | Low | Standard throttling headers and responses |
| gRPC Spec | Low | High | High-performance binary protocol alternative |

---

## Contributing

We welcome new implementations and improvements!

**To add a new implementation:**
1. Read the [implementation guide](docs/src/content/docs/implementation-creation/introduction.md)
2. Build your frontend or backend against the OpenAPI spec
3. Verify it passes the API test suite with Hurl
4. Open a Pull Request with your implementation link

**To improve the spec or tests:**
1. Fork this repository
2. Create your branch — `git checkout -b feat/your-improvement`
3. Commit — `git commit -m 'feat: add your improvement'`
4. Push — `git push origin feat/your-improvement`
5. Open a Pull Request

See [CONTRIBUTING.md](CONTRIBUTING.md) for full guidelines.

---

## License

MIT License — see [LICENSE](LICENSE) for details.

---

<div align="center">

**OpenAPI 3.1 · Playwright E2E · Astro Docs · Hurl API Tests · 100+ Implementations**

If this helped you learn full-stack development, please give it a ⭐ on GitHub!

</div>
