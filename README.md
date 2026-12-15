# XenoBox iOS 스타터

화면 하나짜리 SwiftUI 앱과 단위 테스트 하나가 든, XenoBox 첫 빌드용 템플릿이에요. Mac 없이 Windows, Linux, 웹의 코딩 에이전트에서 실제 Mac의 iOS 시뮬레이터로 빌드하고 테스트해요. Xcode 프로젝트는 Mac에서 `project.yml` 로 만들어지므로 맞춰 둘 `.xcodeproj` 가 없어요.

## 1. 저장소 만들기

**Use this template** 을 눌러 내 GitHub 계정이나 조직에 저장소를 만들고, 내 컴퓨터에 clone 해요. 개인 계정에 만들어도 돼요. 조직으로 옮기지 않아도 돼요.

## 2. 로그인과 충전

```bash
curl -fsSL https://xenobox.dev/install.sh | sh   # Windows PowerShell: irm https://xenobox.dev/install.ps1 | iex
box login                                       # GitHub로 계속하기
```

또는 그 폴더에서 Claude Code, Codex, Cursor에 이 한 줄을 붙여 넣으면 에이전트가 설치, 로그인, 연결, 첫 빌드까지 해요.

```
Set up XenoBox with https://docs.xenobox.dev/setup
```

XenoBox는 선불이에요. [사용량 페이지](https://xenobox.dev/usage)에서 국내 카드로 $5부터 $1 단위로 충전하고, 구독과 자동 결제, 무료 크레딧은 없어요. iOS 빌드와 테스트 시간은 분당 $0.025, 초 단위로 청구돼요. 잔액은 사람마다 하나(통합 지갑)라 개인 계정과 조직 저장소가 같이 써요. 잔액이 $0이면 잡은 시작하지 않고 기다려요.

## 3. 첫 빌드 확인

```bash
box build
box test
box screenshot app.png
```

| 명령 | 성공하면 |
| --- | --- |
| `box build` | 종료 코드 0, 빌드가 끝났다는 줄 |
| `box test` | 통과한 테스트 수(`StarterTests` 1개)와 실패 0 |
| `box screenshot app.png` | 폴더에 `app.png` 저장, 열면 앱 첫 화면 |

종료 코드 1이면 빌드나 테스트가 실패한 거예요. 찍힌 `파일:줄` 오류나 `.box/out/<job id>/why.txt` 를 보고 고친 뒤 같은 명령을 다시 돌려요. 종료 코드 3은 우리 쪽 문제이니 반복하지 말고 `box report-issue` 로 알려 주세요. 잡마다 든 금액은 사용량 페이지에 나와요.

## 4. GitHub Actions에서 돌리기(선택)

[`.github/workflows/box.yml`](.github/workflows/box.yml)은 GitHub Linux 러너에서 돌고, iOS 테스트만 GitHub OIDC 토큰으로 XenoBox Mac에 보내요. API 키나 시크릿은 넣지 않아요.

1. 저장소 주인에 맞는 앱을 설치해요.

   | 저장소 주인 | 설치할 앱 |
   | --- | --- |
   | 내 개인 계정 | [XenoBox Personal](https://github.com/apps/xenoci-with-personal/installations/new) |
   | GitHub 조직 | [xenobox.dev](https://github.com/apps/xenobox-dev/installations/new)(조직 오너가 설치) |

2. `box login` 한 폴더에서 저장소를 연결해요: `box ci connect OWNER/NAME`([안내](https://docs.xenobox.dev/ios/github-actions)).
3. 저장소 Settings > Secrets and variables > Actions > Variables 에 `BOX_CONNECTED` = `true` 를 넣으면 main 에 push 할 때마다 돌아요. 그 전에는 Actions 탭에서 손으로(workflow_dispatch) 돌릴 수 있어요.

이미 `macos-latest` 로 도는 워크플로가 있다면 `runs-on: xenobox-macos-latest` 한 줄로 그 잡을 XenoBox Mac에서 돌릴 수도 있어요([빠른 시작](https://docs.xenobox.dev/quickstart)).

문서: https://docs.xenobox.dev

## English

A one-screen SwiftUI app with one unit test for your first XenoBox build, no Mac needed. Install box, `box login`, top up from $5 on xenobox.dev/usage (prepaid, $0.025 a minute billed by the second, no free credit), then `box build`, `box test`, `box screenshot app.png`. For GitHub Actions, install XenoBox Personal (personal account) or xenobox.dev (organization), run `box ci connect OWNER/NAME`, and set the repository variable `BOX_CONNECTED=true`.
