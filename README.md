# Лабораторная работа № 12 — Blue-Green Deployment

**Выполнил:** Джараян Арег. **Базовый вариант № 6:** Kind, Python/FastAPI, переключение `kubectl patch service`. Дополнительно предусмотрены smoke-тесты, откат и проверка доступности.

В Kubernetes создаются два независимых окружения:
- **Blue** — две копии приложения версии `v1`;
- **Green** — две копии приложения версии `v2`.

Общий Service `lab12` сначала отправляет запросы к Blue. После успешной проверки Green происходит изменение селектора Service на `color=green`. При ошибке проверки после переключения скрипт `scripts/switch.sh` возвращает предыдущий селектор.

GitHub Actions создаёт временный Kubernetes-кластер Kind, запускает три модульных теста, собирает два Docker-образа, развёртывает оба окружения, проверяет их, выполняет переход Blue→Green, контролирует HTTP-ответы, демонстрирует возврат при ошибке и ручной откат, сохраняет артефакт `blue-green-report`.

## Файлы
- `app/main.py` — Python/FastAPI, ответы `/` и `/health`;
- `k8s/blue.yaml` — Deployment и отдельный Service Blue;
- `k8s/green.yaml` — Deployment и отдельный Service Green;
- `k8s/service.yaml` — общий Service;
- `scripts/check.sh` — проверка HTTP и версии;
- `scripts/switch.sh` — переключение и возврат при неуспешной проверке;
- `.github/workflows/blue-green.yml` — CI/CD.

[Запуски GitHub Actions](https://github.com/aregdz/lab12cicd/actions)

**Важно:** тестовый Kubernetes-кластер создаётся на временном GitHub runner. После завершения workflow он удаляется. Постоянного публичного сайта нет.
