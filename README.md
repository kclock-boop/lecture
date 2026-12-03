# 생산 불량 관리 실습

예제를 입력해 결과를 확인한 다음, 직접 GitHub에 올려 Netlify와 Supabase를 연결하는 실습입니다.

## 1. 예제 입력 → 결과 확인

`site/index.html`을 Edge 또는 Chrome에서 엽니다. **예제 3건 넣기**를 누르면 오늘 날짜로 아래 데이터가 저장됩니다.

| 생산라인 | 품목명 | 총생산수량 | 불량수량 | 불량유형 |
| --- | --- | --- | --- | --- |
| A라인 | 브래킷 | 100 | 5 | 치수불량 |
| A라인 | 커버 | 120 | 6 | 외관불량 |
| B라인 | 샤프트 | 80 | 4 | 조립불량 |

새로운 실습 저장 영역에서 기대하는 결과는 다음과 같습니다.

- 총생산수량 300개
- 불량수량 15개
- 양품수량 285개
- 불량률 5.0%
- 그래프에 치수불량 5개, 외관불량 6개, 조립불량 4개, 기타 0개
- 실적 내역 3건

같은 예제 버튼을 다시 누르면 이미 저장된 예제는 건너뜁니다. 직접 추가한 실적도 합산되므로 집계가 달라질 수 있습니다.

생산라인을 A라인으로 바꾸면 생산 220개, 불량 11개, 양품 209개, 불량률 5.0%로 바뀝니다. **전체 보기**로 조회 조건을 초기화할 수 있습니다.

브래킷의 불량수량을 10으로 수정하면 전체 불량수량은 20개, 양품은 280개, 불량률은 6.7%가 됩니다. 새로고침 후에도 기록이 유지되는지 확인하세요.

실습 모드에서는 LocalStorage에 저장합니다. 같은 브라우저와 같은 파일 경로 또는 사이트 주소에서 이어서 확인할 수 있습니다. 주소나 브라우저를 바꾸면 별도의 기록을 사용합니다.

## 2. 직접 GitHub에 올리기

GitHub 저장소 루트가 아래 구조가 되도록 올립니다.

```text
pbl1/
  README.md
  .gitignore
  netlify.toml
  site/
    index.html
    style.css
    app.js
    config.js
  supabase/
    schema.sql
```

GitHub 웹 화면에서는 **Add file → Upload files**에서 `site`, `supabase` 폴더와 루트 파일을 올리고 커밋합니다. 폴더 구조가 유지됐는지 확인하세요.

GitHub Desktop을 사용하는 경우 이 폴더를 로컬 저장소로 추가하고 변경 파일을 커밋한 뒤 Push합니다. 커밋 메시지 예시는 `Add quality practice app`입니다.

## 3. Netlify에서 결과 화면 열기

1. Netlify에서 기존 Git 저장소를 가져오는 메뉴를 엽니다.
2. GitHub의 실습 저장소를 선택합니다.
3. Base directory는 저장소 루트로 두고, Build command는 비워 둡니다.
4. Publish directory는 `site`로 지정합니다. 포함된 `netlify.toml`에도 이 설정이 있습니다.
5. 배포 주소를 열고 **예제 3건 넣기**를 눌러 동일한 결과를 확인합니다.

파일을 GitHub 웹에서 수정하고 커밋하거나, 로컬에서 커밋 후 푸시하면 연결된 Netlify 사이트가 다시 배포됩니다.

## 4. Supabase에 기록 저장하기

1. Supabase에서 새 실습 프로젝트를 만듭니다.
2. SQL Editor에 `supabase/schema.sql` 전체 내용을 붙여 넣어 한 번 실행합니다.
3. Authentication의 Users 화면에서 이메일과 비밀번호가 있는 실습 사용자를 만들고 이메일이 확인된 상태로 준비합니다.
4. 프로젝트의 URL과 `sb_publishable_`로 시작하는 publishable key를 확인합니다.
5. `site/config.js`의 두 빈 문자열에 URL과 publishable key를 입력합니다.
6. 변경한 파일을 GitHub에 커밋하고 Netlify 재배포가 완료되면 배포 주소를 새로고침합니다.
7. 화면의 ‘Supabase 연결’을 확인하고 실습 계정으로 로그인합니다.
8. 위 예제 데이터를 입력 폼에서 직접 등록합니다.
9. Supabase Table Editor의 `quality_records`에서 등록 결과를 확인합니다.
10. 휴대폰에서 같은 배포 주소와 계정으로 로그인하고 같은 기록을 확인합니다.

브라우저 연결에는 공개 사용을 위한 publishable key를 사용합니다. secret key와 service_role 키는 서버 전용입니다. RLS 정책은 로그인한 사용자가 자기 기록을 조회·추가·수정·삭제하도록 설정되어 있습니다.

브라우저 실습 기록과 Supabase 기록은 각각의 저장 공간을 사용합니다. Supabase 연결 후에는 새 기록을 등록해서 실습합니다. **새로고침** 버튼은 DB의 최신 기록을 불러옵니다.

## 코덱스에 넣을 예제 요청문

> 제조업 품질관리 실습용 웹앱을 만들어 줘.
> 작업일, 라인, 품목명, 총생산수량, 불량수량, 불량유형, 비고를 입력하고 수정·삭제하게 해줘.
> 브래킷 100개 중 불량 5개, 커버 120개 중 불량 6개, 샤프트 80개 중 불량 4개를 예제로 넣어줘.
> 예제 버튼을 누르면 총생산 300개, 불량 15개, 양품 285개, 불량률 5.0%와 유형별 그래프를 보여줘.
> 파일을 바로 열어서 확인할 수 있게 하고 GitHub에 올릴 전체 파일을 만들어 줘.
> Netlify에 배포할 설정과 Supabase 연결 코드, 사용자별 RLS가 있는 테이블 생성 SQL도 포함해 줘.
> GitHub 업로드와 배포 실습은 내가 진행할게.

## 실행 구성

HTML, CSS, 기본 JavaScript로 구성되어 있습니다. 인터넷 연결 시 Bootstrap 5.3.8과 Chart.js 4.5.1을 CDN에서 불러옵니다. 오프라인 실습에서는 내장 스타일과 막대그래프가 동작합니다.

Supabase 연결 시에는 supabase-js 2.119.2를 불러옵니다. Supabase 로그인과 DB 저장에는 인터넷 연결이 필요합니다.

DB SQL과 연결 코드를 포함했습니다. 실제 Supabase 프로젝트 연결, 계정별 권한 확인, Netlify 배포는 위 절차에 따라 실습합니다.

참고 문서는 [Netlify Git 연동](https://docs.netlify.com/build/git-workflows/overview/), [Supabase API 키](https://supabase.com/docs/guides/getting-started/api-keys), [Supabase RLS](https://supabase.com/docs/guides/database/postgres/row-level-security)에서 확인할 수 있습니다.
