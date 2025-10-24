\<table {{#if:\|id=""}} class="plainlinks fmbox {{#switch: \| warning =
fmbox-warning \| editnotice = fmbox-editnotice \| system \| \#default =
fmbox-system }} " style=""\>

<tr>

{{#ifeq:\|none \| \|

<td class="mbox-image">

` {{#if:`
` | `
` | [[File:{{#switch:`
`   | warning    = Cmbox deletion.png`
`   | editnotice = Imbox notice.png`
`   | system          `
`   | #default   = Imbox notice.png`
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

{{#switch: \| \| warning \| editnotice \| system = \| \#default =

<div style="text-align: center;">

This message box is using an invalid "type=" parameter and needs fixing.

</div>

\[\[Category:Wikipedia_message_box_parameter_needs_fixing\|<noinclude>
</noinclude>