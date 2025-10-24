<table class="{{#if:{{yesno|{{{plainlinks|yes}}}}}|plainlinks}} imbox
{{#switch:{{{type|}}}
| speedy     = imbox-speedy
| delete     = imbox-delete
| content    = imbox-content
| style      = imbox-style
| move       = imbox-move
| protection = imbox-protection
| license    = imbox-license
| featured   = imbox-featured
| notice          <!-- notice = default -->
| #default   = imbox-notice
}} {{{class|}}}" style="{{{style|}}}">
<tr>

{{#ifeq:\|none \|

<td class="mbox-empty-cell">
</td>

\|

<td class="mbox-image">

` {{#if:`
` | `
` | {{#switch:`
`   | speedy     = `<img src="Imbox_speedy_deletion.png" title="Imbox_speedy_deletion.png"
width="40" height="40" alt="Imbox_speedy_deletion.png" />` `
`   | delete     = `<img src="Imbox_deletion.png" title="Imbox_deletion.png" width="40"
height="40" alt="Imbox_deletion.png" />` `
`   | content    = `<img src="Imbox_content.png" title="Imbox_content.png" width="40"
height="40" alt="Imbox_content.png" />
`   | style      = `<img src="Edit-clear.svg" title="Edit-clear.svg" width="40" height="40"
alt="Edit-clear.svg" />
`   | move       = `<img src="Imbox_move.png" title="Imbox_move.png" width="40" height="40"
alt="Imbox_move.png" />
`   | protection = `<img src="Imbox_protection.png" title="Imbox_protection.png" width="40"
height="40" alt="Imbox_protection.png" />
`   | license    = `<img src="Imbox_license.png" title="Imbox_license.png" width="40"
height="40" alt="Imbox_license.png" />
`   | featured   = `<img src="Imbox_featured.png" title="Imbox_featured.png" width="40"
height="40" alt="Imbox_featured.png" />
`   | notice          `
`   | #default   = `<img src="Imbox_notice.png" title="Imbox_notice.png" width="40"
height="40" alt="Imbox_notice.png" />
`   }}`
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

{{#if: \|

<tr>
<td colspan={{#if:{{{imageright|}}}|3|2}} class="mbox-text" style="{{{textstyle|}}}">

</td>
</tr>

}}

</table>

{{#switch: \| \| speedy \| delete \| content \| style \| move \|
protection \| license \| featured \| notice = \| \#default =

<div style="text-align: center;">

This message box is using an invalid "type=" parameter and needs fixing.

</div>

\[\[Category:Wikipedia_message_box_parameter_needs_fixing\|
<includeonly>{{#ifeq:\|\|{{#ifeq:\|Template\|}}}}</includeonly>
<noinclude>

</noinclude>

[Category:File message boxes](Category:File_message_boxes "wikilink")