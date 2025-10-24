<div id="template-documentation" class="template-documentation iezoomfix">

{{#ifeq: \| \| \|

<div style="padding-bottom: 3px; border-bottom: 1px solid #aaa; margin-bottom: 1ex;">

<span style="{{#if: {{{heading-style|}}}
  | {{{heading-style|}}}
  | {{#ifeq: {{SUBJECTSPACE}} | {{ns:Template}}
    | font-weight: bold; font-size: 125%
    | font-size: 150%
    }}
  }}">{{#switch:

` | ¬ =   `
`   `
`   {{#switch: `` `
`   | `` = `<img src="Template-info.png" title="Template-info.png" width="50"
alt="Template-info.png" />` Template documentation`
`   | `` = `<img src="Template-info.png" title="Template-info.png" width="50"
alt="Template-info.png" />` Module documentation`
`   | `` = Summary`
`   | #default = Documentation`
`   }}`
` | #default = `
`   `
`   `
` }}`</span>`{{`
` #if: `
` | `
` | `
`   `<span class="mw-editsection plainlinks" id="doc_editlinks">`{{`
`   #if: `
`   | `[`/doc}}}`]([{{{docpage "wikilink")`] `[`/doc}}}`]({{fullurl:{{{docpage "wikilink")` `[`/doc}}}`]({{fullurl:{{{docpage "wikilink")` [``] `
`   | `
`     [[`` }} }} create]]`
`   }}`</span>
` }}`

</div>

}}<noinclude>

</div>
</noinclude>