# ABLESTACK 4.0 Diplo 문서 실험실

`mincheol-jeong/ablestack-docs`의 Docusaurus 실험 브랜치입니다. 문서는 `docusaurus/docs/`에서 편집하고 메뉴·기존 URL·앵커는 `docusaurus/catalog.json`에서 관리합니다. 공유 이미지와 다운로드는 `docs/assets/`와 `docs/downloads/`에 있습니다. [화면 캡처 갱신 방법](docusaurus/README.md#실습-화면-다시-캡처하기)도 함께 관리합니다.

## 로컬에서 빌드하고 검증하기

Node.js 24 LTS를 기준으로 사용합니다. 아래 명령으로 Docusaurus 빌드, 한글 검색 색인, PDF 출력, 기존 URL·링크·앵커 검증을 한 번에 실행합니다.

```sh
cd docusaurus
npm ci
npx playwright install chromium
npm run lab:check
npm run serve -- --port 4317
```

[로컬 미리보기](http://127.0.0.1:4317/latest/)를 엽니다. 정적 산출물은 `docusaurus/build/`에 있으며 PDF는 `/latest/…/index.pdf`와 `/4.0%20Diplo/…/index.pdf`에서 열립니다. PDF의 문서 링크는 로컬 미리보기 주소를 사용합니다. `lab:check`는 검증에 사용하는 임시 서버를 4318번에서 시작하고 종료합니다.

## 개인 저장소 PR 미리보기

`mincheol-jeong/ablestack-docs`에서 문서 PR을 열거나 업데이트하면 **Diplo lab preview**가 동일한 검증과 Nginx 응답 확인을 실행합니다. 성공한 실행의 Artifacts에서 하루 동안 `diplo-preview-site`를 받을 수 있습니다.

```sh
mkdir -p diplo-preview
tar -xzf docs-site.tar.gz -C diplo-preview
python3 -m http.server 4317 --bind 127.0.0.1 --directory diplo-preview
```

Codex 리뷰 기준은 [AGENTS.md](AGENTS.md)에 있습니다. [Codex 리뷰 설정](https://chatgpt.com/settings/code-review)에서 개인 저장소의 **Automatic review**를 설정할 수 있습니다.

## 로컬 Nginx에서 확인하기

정적 산출물을 웹 서버에서 확인할 때는 저장소 루트에서 아래 명령을 사용합니다.

```sh
docker build -f docker/nginx/Dockerfile -t ablestack-docs:diplo-lab .
docker run --rm -p 127.0.0.1:4317:80 ablestack-docs:diplo-lab
```
