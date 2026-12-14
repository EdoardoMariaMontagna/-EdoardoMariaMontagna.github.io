+++
title = "Ringraziamenti"
description = "Questo sito è fatto solo di software libero e di standard aperti. Grazie a tutte le persone che li scrivono e li curano."
template = "plain.html"
slug = "ringraziamenti"
+++

Qui sotto sono elencate tutte le componenti del sito, con il loro compito e la loro licenza. Tutto il resto, cioè i template, il foglio di stile, la favicon e i testi, è scritto per questo sito: testi e immagini sono distribuiti con licenza [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/deed.it), tutto il resto con la [GNU AGPL, versione 3 o successiva](https://www.gnu.org/licenses/agpl-3.0.html).

## Nelle pagine che leggi

| Componente | Che cosa fa qui | Licenza |
|---|---|---|
| [GitHub Light e GitHub Dark](https://github.com/primer/github-vscode-theme), temi di colore di GitHub, dalla [raccolta di Shiki](https://github.com/shikijs/textmate-grammars-themes) | I colori degli esempi di codice | MIT |
| I font del tuo dispositivo | Tutto il testo: il sito non invia font | — |

## Generazione del sito

| Componente | Che cosa fa qui | Licenza |
|---|---|---|
| [Zola](https://www.getzola.org) 0.23.6 | Trasforma il Markdown e i template nel sito | EUPL-1.2 (codice scritto prima della versione 0.22: MIT) |
| [Tera](https://github.com/Keats/tera) 2, con tera-contrib | Il linguaggio dei template | MIT |
| [pulldown-cmark](https://github.com/pulldown-cmark/pulldown-cmark) | Legge il Markdown | MIT |
| [Giallo](https://github.com/getzola/giallo) | Evidenzia il codice | EUPL-1.2 |
| [minify-html](https://github.com/wilsonzlin/minify-html) | Riduce il peso di ogni pagina | MIT |
| [Jiff](https://github.com/BurntSushi/jiff) | Gestisce le date | MIT o Unlicense |
| [ICU4X](https://github.com/unicode-org/icu4x), con i dati [Unicode CLDR](https://cldr.unicode.org) | Scrive le date in inglese e in italiano | Unicode-3.0 |

Queste sono le parti di Zola che danno forma al sito; l'[elenco completo delle sue dipendenze](https://github.com/getzola/zola/blob/v0.23.6/Cargo.lock) è più lungo.

## Controllo e pubblicazione

| Componente | Che cosa fa qui | Licenza |
|---|---|---|
| [REUSE](https://github.com/fsfe/reuse-tool), tramite la [REUSE action](https://github.com/fsfe/reuse-action), della Free Software Foundation Europe | Verifica che ogni file dichiari copyright e licenza | GPL-3.0-or-later (alcune parti: Apache-2.0, CC0-1.0, CC-BY-SA-4.0) |
| [actions/checkout](https://github.com/actions/checkout), [actions/upload-pages-artifact](https://github.com/actions/upload-pages-artifact) e [actions/deploy-pages](https://github.com/actions/deploy-pages) | Prelevano il sorgente e pubblicano il sito | MIT |
| [GitHub CLI](https://github.com/cli/cli) e [jq](https://github.com/jqlang/jq) | Verificano e registrano le adesioni all'accordo di licenza per i contributori | MIT |
| GitHub Actions e GitHub Pages | Eseguono i controlli e ospitano il sito | Un servizio, non software libero: l'unica parte del sito che non è libera. Il sito può passare a qualsiasi server: ecco [come](https://github.com/EdoardoMariaMontagna/EdoardoMariaMontagna.github.io/blob/main/docs/self-hosting.md). |

## Testi delle licenze

| Testo | Licenza |
|---|---|
| GNU Affero General Public License, versione 3, della Free Software Foundation | Chiunque può copiarne e diffonderne copie letterali |
| Creative Commons Attribuzione-Condividi allo stesso modo 4.0 Internazionale | Il testo legale è dedicato al pubblico dominio (CC0) |

## Standard aperti

| Standard | Che cosa fa qui | Licenza |
|---|---|---|
| [HTML Living Standard](https://html.spec.whatwg.org), WHATWG | La struttura di ogni pagina | CC BY 4.0 |
| [The Atom Syndication Format](https://www.rfc-editor.org/rfc/rfc4287), RFC 4287, IETF | I feed | Standard IETF (Proposed Standard) |
| [schema.org](https://schema.org) | Descrive l'autore, i progetti e gli articoli ai motori di ricerca | CC BY-SA 3.0 |
| [microformats2](https://microformats.org/wiki/microformats2) | Marca l'autore e gli articoli per l'IndieWeb | Non indicata nella specifica |
| [Open Graph protocol](https://ogp.me) | Le anteprime dei link | Open Web Foundation Agreement 0.9 |
| [REUSE Specification](https://reuse.software/spec/), FSFE | Copyright e licenze leggibili dalle macchine | CC BY-SA 4.0 |
