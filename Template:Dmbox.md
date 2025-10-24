<table id="
{{#switch:{{{type|}}}
| setindex = setindexbox
| disambig      <!-- disambig = default -->
| #default = disambigbox
}}" class="metadata plainlinks dmbox
{{#switch:{{{type|}}}
| setindex = dmbox-setindex
| disambig      <!-- disambig = default -->
| #default = dmbox-disambig
}} {{{class|}}}" style="{{{style|}}}">
<tr>

{{#ifeq:\|none \|

<td class="mbox-empty-cell">
</td>

\|

<td class="mbox-image" style="padding: 2px 0 2px 0.4em;">

{{#if:

` | `
` | [[File:{{#switch:`
`   | setindex = List gray.svg`
`   | disambig      `
`   | #default = Disambig gray.svg`
`   }}|30px|alt=Disambiguation icon]]`
` }}`

</td>

}}

<td class="mbox-text" style="padding: 0.25em 0.4em; font-style: italic; {{{textstyle|}}}">

</td>

{{#if: \|

<td class="mbox-imageright" style="padding: 2px 0.4em 2px 0;">

</td>

}}

</tr>
</table>

{{#switch: \| \| disambig \| setindex = \| \#default =

<div style="text-align: center;">

This message box is using an invalid "type=" parameter and needs fixing.

</div>

\[\[Category:Wikipedia_message_box_parameter_needs_fixing\|
{{#ifeq:\|disambig\|__DISAMBIG__\|}} {{#switch: \| setindex =

` `

\| disambig \| \#default =

` `

}}<noinclude>

</noinclude>