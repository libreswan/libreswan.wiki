<table class="plainlinks ombox {{#ifeq:{{{small}}}|yes|mbox-small}}
{{#switch:{{{type|}}}
| speedy     = ombox-speedy
| delete     = ombox-delete
| content    = ombox-content
| style      = ombox-style
| move       = ombox-move
| protection = ombox-protection
| notice          <!-- notice = default -->
| #default   = ombox-notice
}} {{{class|}}}" style="{{{style|}}}">
<tr>

{{#ifeq:\|none \|

<td class="mbox-empty-cell">
</td>

\|

<td class="mbox-image">

` {{#if:`
` | `
` | [[Image:{{#switch:`
`   | speedy     = Imbox speedy deletion.png`
`   | delete     = Imbox deletion.png`
`   | content    = Imbox content.png`
`   | style      = Edit-clear.svg`
`   | move       = Imbox move.png`
`   | protection = Imbox protection.png`
`   | notice          `
`   | #default   = Imbox notice.png`
`   }} | {{#ifeq:``|yes`
`   | 30x30px`
`   | 40x40px`
`   }}|link=|alt=]]`
` }}`

</td>

}}

<td class="mbox-text" style="{{{textstyle|}}}">

</td>

{{#if: \| {{#ifeq:\|none

` | `
` | `

<td class="mbox-imageright">

</td>

` }}`

}}

</tr>
</table>

{{#switch: \| \| speedy \| delete \| content \| style \| move \|
protection \| notice = \| \#default =

<div style="text-align: center;">

This message box is using an invalid "type=" parameter and needs fixing.

</div>

\[\[Category:Wikipedia_message_box_parameter_needs_fixing\|<noinclude>

</noinclude>