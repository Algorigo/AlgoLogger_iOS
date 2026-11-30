# AlgoLogger iOS

AlgoLogger는 iOS 앱에서 사용할 수 있는 로깅 라이브러리 모음입니다.

- 최소 지원 버전: iOS 13.0
- Swift Package Manager 지원

## 모듈 구성

- AlgoLoggerCommon: 공통 타입/프로토콜
- AlgoLogger: 기본 로깅 기능
- AlgoLoggerAWS: CloudWatch, S3 업로드 등 AWS 확장
- AlgoLoggerDatadog: Datadog 로그 전송 확장

## 설치 방법

2.3.0부터 Swift Package Manager로만 배포합니다. CocoaPods로 설치한 프로젝트는 2.3.0으로 업데이트할 때 Swift Package Manager로 전환하세요.

Xcode에서 Add Package Dependencies로 아래 URL 추가:

- https://github.com/Algorigo/AlgoLogger_iOS.git

코드 기반 설정 예시 (Package.swift):

```swift
dependencies: [
    .package(url: "https://github.com/Algorigo/AlgoLogger_iOS.git", from: "2.3.0")
],
targets: [
    .target(
        name: "YourTarget",
        dependencies: [
            .product(name: "AlgoLogger", package: "AlgoLogger_iOS"),
            // 필요 시
            // .product(name: "AlgoLoggerAWS", package: "AlgoLogger_iOS"),
            // .product(name: "AlgoLoggerDatadog", package: "AlgoLogger_iOS")
        ]
    )
]
```

공식 태그를 발행한 뒤 2.3.0에 고정하려면 Xcode에서 **Exact Version**을 선택하거나 위 선언의 `from: "2.3.0"`을 `exact: "2.3.0"`으로 변경합니다.

## 배포(Publish) 방법

SwiftPM은 저장소의 버전 태그로 패키지를 배포합니다.

1. 배포 준비
- Package.swift가 최신 상태인지 확인합니다.
- public API 변경 사항을 점검합니다.

2. 버전 태그 생성/푸시

```bash
git fetch origin v2/master
# release_commit은 v2/master에 반영된 릴리스 PR의 병합 커밋입니다.
git tag -a x.y.z "$release_commit" -m "x.y.z"
git push origin refs/tags/x.y.z
```

3. Xcode/클라이언트에서 확인
- 클라이언트 프로젝트에서 패키지 버전을 x.y.z 이상으로 업데이트합니다.
- Resolve Package Versions를 실행해 신규 태그를 가져옵니다.

## 유지보수 팁

- 배포 전 테스트 앱(AlgoLoggerApp, AlgoLoggerDatadogApp)에서 기본 로그 동작을 확인하세요.
- 모듈 간 의존 버전(특히 AlgoLoggerCommon)을 함께 점검하세요.
- Datadog 모듈은 다른 모듈과 버전 정책이 다를 수 있으므로 별도 태그 전략을 사용할지 팀 내에서 합의해 두는 것을 권장합니다.
