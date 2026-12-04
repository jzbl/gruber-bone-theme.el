# Gruber Bone

Gruber Bone is a light color theme for Emacs. It is the opposite of
[Gruber Darker](https://github.com/rexim/gruber-darker-theme).

To make this theme, we inverted each color of the Gruber Darker palette.
Each channel became 255 minus its old value. We put the inverted colors on
a bone-white background. Then we made each color darker until it met
WCAG 2.2 level AA. WCAG is the Web Content Accessibility Guidelines. Each
color kept its hue.

The table that follows shows how each color changed:

| Gruber Darker | Gruber Bone |
|---|---|
| Background `#181818` | Bone white `#f4efe2` |
| Yellow keywords | Ultramarine `#0022cc`, bold |
| Green strings | Violet `#8232bb` |
| Brown comments | Cobalt `#295c9d` |
| Quartz types and constants | Plum `#6a5660` |
| Niagara function names | Umber `#695937` |
| Red warnings and errors | Teal `#006662` |
| Wisteria numbers and visited links | Olive `#575f30` |

## Installation

The theme is one file, `gruber-bone-theme.el`. You can install it
manually or with `use-package`. Both procedures follow.

To install the theme manually:

1. Download `gruber-bone-theme.el` into a directory.
2. Add the lines that follow to your Emacs init file (`init.el` or `.emacs`).
   Replace the path with the path of that directory.

```elisp
(add-to-list 'custom-theme-load-path "/path/to/gruber-bone-theme/")
(load-theme 'gruber-bone t)
```

3. Restart Emacs.

To try the theme without a change to your init file, put the file on
`custom-theme-load-path`. Then type `M-x load-theme RET gruber-bone RET`.
To change to a different theme later, type `M-x customize-themes`.

To install the theme with `use-package`, add the lines that follow to your
init file:

```elisp
(use-package gruber-bone-theme
  :load-path "/path/to/gruber-bone-theme/"
  :config
  (load-theme 'gruber-bone t))
```

The theme sets the variable `frame-background-mode` to `light`. Some
packages read this variable to select their colors. For example,
`ansi-color` uses it. As a result, these packages use their colors for a
light background.

## Accessibility

Each text face meets WCAG 2.2 AA, success criterion 1.4.3. A face is a
named set of display attributes, for example a color. The contrast ratio
of each text face is 4.5:1 or more. We measured it against each background
that Emacs draws the text on. These backgrounds are the default background,
the region (the selected text), and the mode line.

The fringe arrows and the window divider are not text. They meet the
3:1 limit of success criterion 1.4.11.

| Color | Hex | On background | On region | On mode line |
|---|---|---|---|---|
| Foreground | `#1b1b10` | 15.1:1 | 11.7:1 | 12.7:1 |
| Ultramarine: keyword, builtin, cursor | `#0022cc` | 8.7:1 | 6.8:1 | 7.3:1 |
| Violet: string, doc | `#8232bb` | 5.9:1 | 4.6:1 | 4.9:1 |
| Cobalt: comment | `#295c9d` | 5.9:1 | 4.6:1 | 4.9:1 |
| Plum: type, constant, preprocessor | `#6a5660` | 5.9:1 | 4.6:1 | 4.9:1 |
| Umber: function name, minibuffer prompt | `#695937` | 5.9:1 | 4.6:1 | 5.0:1 |
| Teal: warning, error | `#006662` | 5.9:1 | 4.6:1 | 5.0:1 |
| Olive: numbers, visited links | `#575f30` | 5.9:1 | 4.6:1 | 5.0:1 |
| Muted: line numbers, shadow | `#656e66` | 4.6:1 | Not used | Not used |
| Border: fringe, divider (not text) | `#707f78` | 3.7:1 | Not used | 3.1:1 |

Emacs draws line numbers only on the default background. Thus we measured
them only against that background.

We loaded the theme in GNU Emacs 29.3. Then we measured all 166 pairs of
text color and background color that the theme sets.

## Differences from gruber-darker-theme.el 0.7

The names in the palette tell the new hues. The changes are as follows:

| Gruber Darker name | Gruber Bone name |
|---|---|
| `yellow` | `ultramarine` |
| `green` | `violet` |
| `brown` | `cobalt` |
| `quartz` | `plum` |
| `niagara` | `umber` |
| `wisteria` | `olive` |
| `red` | `teal` |
| `white` | `black` |
| `black` | `white` |

The palette has two new colors, `muted` and `border`. In Gruber Darker,
`bg+4` and `bg+2` are text colors and also background colors. After the
inversion, one color was not able to do the two jobs and also meet the
contrast limits. Thus we divided each job between two colors.

We also corrected these errors from the original file:

- The original used `nil` for colors that it did not set. Emacs 29 gives a
  warning for `nil`. This file uses `unspecified`.
- Three flymake faces used `:forground`. This file uses `:foreground`.
- The `linum` face had two backquotes, so Emacs did not apply its colors.
  This file has one.
- The `completions-annotations` face inherited a quoted symbol. This file
  makes it inherit `shadow`.
- The original set `frame-brackground-mode`. This file sets
  `frame-background-mode`.

Gruber Darker sets old face names for matching parentheses and for search
matches. This file also sets the current names. These names are
`show-paren-match`, `show-paren-mismatch`, and `lazy-highlight`.

The theme sets colors for all of the packages that Gruber Darker supports.
Some examples are Magit, Helm, Org, company, Ido, dired, flymake, and
flyspell. The `custom-theme-set-faces` form in the file gives the full list.

## Credits

The theme comes from the work of three people:

- John Gruber made the Gruber Dark color scheme for BBEdit.
- Jason R. Blevins made the Gruber Darker port for Emacs.
- Alexey Kutepov (rexim) adapted Gruber Darker for `deftheme` and added
  faces. His file is
  [gruber-darker-theme](https://github.com/rexim/gruber-darker-theme).
  We made Gruber Bone from this file, one face at a time.

## License

Gruber Bone uses the MIT License. The theme is a derivative work of
`gruber-darker-theme.el`, and that file uses the MIT License. The header
of `gruber-bone-theme.el` keeps the two original copyright notices and the
full permission notice. The license requires these notices.

The two copyright notices are as follows:

- Copyright (C) 2013-2016 Alexey Kutepov
- Copyright (C) 2009-2010 Jason R. Blevins

The website [tl;drLegal](https://www.tldrlegal.com/license/mit-license)
gives a summary of the license. The summary says that you can do the
things that follow:

- Use the software for commercial work.
- Use the software privately, and not distribute it.
- Change the software and make derivative works.
- Distribute the original copies or changed copies.
- Sublicense the software.

You must keep the copyright notice and the license notice in all copies.
This rule also applies to each substantial part of the software.

You cannot hold the authors or the copyright holders liable. The software
comes with no warranty.

This summary is not legal advice. The license text in the file header is
the text that applies.

### AI disclosure

Parts of this repository were assisted by AI agent (Claude Opus)
