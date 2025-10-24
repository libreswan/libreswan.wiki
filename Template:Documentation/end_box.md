<noinclude>

<div>

</noinclude>

<div style="clear: both;">
</div>
</div>

{{#if:

` {{#ifeq: `` | off`
` |`
` | ``{{`
`   #switch: `
`   | `
`   | `` = yes`
`   }}`
` }}`

\| {{#switch:

`     | `
`     | `` = `
`       Editors can experiment in this template's {{`
`       #ifexist: `
`       | `[`/sandbox }}}`]({{{sandbox "wikilink")` `<small style="font-style: normal">`([`` edit] | [``&page2=``}} diff])`</small>` `
`       | sandbox `<small style="font-style: normal">`([`` create] | [``&summary=``]]}} }} mirror])`</small>` `
`       }} and {{`
`       #ifexist: `
`       | `[`/testcases }}}`]({{{testcases "wikilink")` `<small style="font-style: normal">`([`` edit])`</small>
`       | testcases `<small style="font-style: normal">`([`` create])`</small>
`       }} pages. `
`      }} {{#if: `` `
`     | `
`     | Please add categories to the `[`/doc}}}`]({{{docpage "wikilink")` subpage.`
`     }} {{#switch: `
`     | `` =   `
`     | `` =  `[`}}}/`](Special:PrefixIndex/{{{template_page "wikilink")`.`
`     | #default =  `[`}}}/`](Special:PrefixIndex/{{{template_page "wikilink")`.`
`     }}`
`   }}{{#ifexist:``/Print`
`    |`
`A `[`print version`](Help:Books/for_experts#Improving_the_book_layout "wikilink")` of this template exists at `[`Template:Documentation/end_box//Print`](Template:Documentation/end_box/Print "wikilink")`. If you make a change to this template, please update the print version as well.`
`   }}`
` }}`

}} {{#if:

` {{#switch: `
` | doc`
` | testcases = strange`
` }}`
`  `

\|
<includeonly>\[\[Category:Wikipedia_pages_with_strange_((documentation))_usage\|<noinclude>
</noinclude>

[Category:Templates with print
versions](Category:Templates_with_print_versions "wikilink")