export const SITE = {
  url: "https://www.yolog.co.kr",
  name: "YOLOG",
  title: "개발자 매튜",
  description:
    "소프트웨어 개발자 매튜입니다. 에듀테크 장학카드 관리 서비스를 만들고, 사이드로 친구와 함께 성장하는 AI 투두 플래너 아이두를 개발하고 있습니다. 개발 경험과 생각을 기록합니다.",
  locale: "ko-KR",
  defaultOgImage: { src: "/og.png", width: 1200, height: 630 },
} as const;

export const AUTHOR = {
  name: "매튜",
  email: "matthew@redband.co.kr",
  profiles: {
    github: "https://github.com/dydals3440",
    linkedin: "https://www.linkedin.com/in/dydals3440/",
    youtube: "https://www.youtube.com/@yongcoding",
  },
} as const;

export const PROJECTS = {
  aido: "https://www.aido.kr/",
  moyeo: "https://moyeo.io",
} as const;
