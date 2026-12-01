# Web app design rules

**5 rules for your AI to clean up a web app: less design, 60-30-10 colors, 8px spacing, short labels and 150–250ms transitions. With a Claude Code skill, ready-made CSS tokens and a checker that finds rule breaks in code.**

[🇧🇷 Português](README.md) | 🇺🇸 English

![Before and after](cover.png)

```text
Read https://github.com/guilhermeforprojeto/design-para-sistema-web and follow AGENTS.md. Apply the 5 rules to this web app. Reply in English and keep UI labels in the app's language.
```

| # | Rule |
| --- | --- |
| R1 | **Less design:** one primary action per screen; secondary actions in a "More actions" menu or a contextual bar that appears on selection. No nested bordered cards, long help text or decoration |
| R2 | **60-30-10 colors:** 60% neutral background, 30% secondary surfaces, 10% accent only on the primary action and active states |
| R3 | **8px spacing:** 8, 16, 24, 32… Hierarchy through type size, weight and color, not boxes |
| R4 | **Short labels:** 1–3 words, verb first |
| R5 | **Motion:** 150–250ms ease-out, only opacity/transform/color, respects reduced motion |

Checker (Python 3, no dependencies): `python ferramentas/verificar_design.py src/`. It reads CSS, HTML, JSX/TSX, Vue and Svelte, understands Tailwind classes and exits with 1 on errors (CI-ready).

Skill: `npx skills add guilhermeforprojeto/design-para-sistema-web`, then `/design-sistema-web`. Files are in Portuguese; AI agents follow them in any language. License: [CC BY 4.0](LICENSE).
