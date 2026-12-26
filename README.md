# heemangpark.github.io (Quarto)

## 구조

```
.
├── _quarto.yml              # 사이트 설정 (왼쪽 사이드바 메뉴, footer, 테마)
├── index.qmd                # 홈: 사진 + 소개 + 관심 분야 + 경력 · 학력 · 논문
├── notes/                   # Reading Notes: 논문 읽고 정리 + 내 생각 (폴더 1개 = 논문 1편)
│   ├── index.qmd            #   목록
│   └── act/index.qmd        #   예시 노트
├── research/                # 개인 연구 (폴더 1개 = 글 1편)
│   └── index.qmd            #   목록
├── styles/
│   ├── theme.scss           # 색·글꼴·레이아웃
│   ├── fonts.html           # Google Fonts (Archivo, IBM Plex Sans KR, IBM Plex Mono)
│   └── _listing.ejs.md      # Reading Notes / Research 목록 템플릿 (_로 시작해 페이지로 렌더링되지 않음)
├── assets/                  # profile.jpg, cv.pdf 를 여기에
├── _templates/              # 새 글 템플릿 (렌더링 안 됨)
├── scripts/new.sh
└── .github/workflows/publish.yml
```

## 디자인 토큰 (`styles/theme.scss`)

| 이름 | 값 | 용도 |
|---|---|---|
| paper | `#F3F5F8` | 배경 |
| ink | `#1A2233` | 본문, 구분선 |
| muted | `#5B6678` | 보조 텍스트 |
| rule | `#D5DBE4` | 가는 선 |
| cobalt | `#2448C8` | 링크, 포커스 |

- 제목·좌우명: Archivo (condensed) / 본문: IBM Plex Sans KR / 코드: IBM Plex Mono
- 반복 장치는 하나: 같은 길이로 끊긴 굵은 선(청크처럼). Papers·Research와 각 글의 제목 아래에만 쓴다.
- 좌우명은 모든 페이지 하단 footer 왼쪽.

## 글 쓰기

```bash
quarto preview
scripts/new.sh note rtc          # notes/rtc/index.qmd (draft: true)
scripts/new.sh research my-study # research/my-study/index.qmd (draft: true)
```

공개하려면 front matter의 `draft: true`를 지운다.

Quarto는 사이드바 목록에 있는 페이지에만 사이드바를 띄우므로 새 글은 반드시 사이드바 목록에도 있어야 한다.

노트의 `title`은 사이드바와 목록에 보이는 약칭(예: RTC), `subtitle`은 논문 원제목, `venue`는 학회·연도. 목록은 오른쪽에 `venue`, 아래 줄에 `subtitle`(없으면 `description`)을 보여준다.

날짜는 쓰지 않는다. 목록과 사이드바는 front matter의 `order` 값(올린 순서) 오름차순으로 정렬되며, `new.sh`가 다음 번호를 자동으로 넣는다. 손으로 만든 글은 `order`를 직접 적고 `_quarto.yml`의 `# <<< notes` 위에 경로를 한 줄 추가한다.

## 배포 (최초 1회)

1. 저장소 `heemangpark.github.io`에 push
2. 로컬에서 `quarto publish gh-pages` 한 번 실행
3. GitHub › Settings › Pages: Deploy from a branch, `gh-pages` / `(root)`
4. 이후 `main`에 push하면 자동 배포
