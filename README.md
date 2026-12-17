# CourseBuild

Учебная страница с заданием о цикле for в C#. Ответ открывается при нажатии на «Проверить ответ».

## Сборка в Jenkins

В задании Pipeline выбрать Pipeline script from SCM и Git, указать HTTPS-адрес этого репозитория, ветку */main и путь Jenkinsfile. Агенту нужны Git, sh, grep и tar. Сборка запускается через Build Now.

Конвейер получает исходники, сохраняет идентификатор коммита в dist/revision.txt, копирует страницу и запускает test.sh. При успешной проверке Jenkins сохраняет course.tar.gz с веб-страницей и идентификатором версии.

## Локальная проверка

В корне клонированного репозитория выполнить

```sh
mkdir -p dist
cp index.html dist/
git rev-parse HEAD > dist/revision.txt
sh test.sh
tar -czf course.tar.gz -C dist .
tar -tzf course.tar.gz
```
