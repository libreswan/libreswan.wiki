<table class="plainlinks cmbox
{{#switch:{{{type|}}}
| speedy     = cmbox-speedy
| delete     = cmbox-delete
| content    = cmbox-content
| style      = cmbox-style
| move       = cmbox-move
| protection = cmbox-protection
| notice          <!-- notice = default -->
| #default   = cmbox-notice
}} {{{class|}}}" style="{{{style|}}}">
<tr>

{{#ifeq:\|none \|

<td class="mbox-empty-cell">
</td>

\|

<td class="mbox-image">

` {{#if:`
` | `
` | [[File:{{#switch:`
`   | speedy     = Cmbox deletion.png`
`   | delete     = Cmbox deletion.png`
`   | content    = Cmbox content.png`
`   | style      = Edit-clear.svg`
`   | move       = Cmbox move.png`
`   | protection = Cmbox protection.png`
`   | notice          `
`   | #default   = Cmbox notice.png`
`   }}|40x40px|link=|alt=]]`
` }}`

</td>

}}

<td class="mbox-text" style="{{{textstyle|}}}">

</td>

{{#if: \|

<td class="mbox-imageright">

</td>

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