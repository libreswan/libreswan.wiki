{{#ifeq:{{#switch:

` |move= {{#ifeq:`
`     {{#switch:`
`       |semi |autoconfirmed           = autoconfirmed`
`       |administrator |full |sysop    = sysop`
`       |undefined                     = `
`       |#default                      =  }}`
`     |sysop|yes|no`
`   }}`
` |create= {{#if:`
`     {{#switch:`
`       |semi |autoconfirmed           = autoconfirmed`
`       |administrator |full |sysop    = sysop`
`       |undefined                     = `
`       |#default                      =  }}`
`     |yes|no`
`   }}`
` |pc1 = {{#ifeq:`
`     {{#switch:`
`       |pc1                           = autoconfirmed `
`       |undefined                     = `
`       |#default                      =  }}`
`     |autoconfirmed`
`     |yes|no`
`   }}`
` |pc2 = {{#ifeq:`
`     {{#switch:`
`       |pc2                           = review `
`       |undefined                     = `
`       |#default                      =  }}`
`     |review`
`     |yes|no`
`   }}`

\|#default = {{#if:

`     {{#switch:`
`       |semi |autoconfirmed           = autoconfirmed`
`       |administrator |full |sysop    = sysop`
`       |undefined                     = `
`       |#default                      =  }}`
`     |{{#ifeq:{{#switch:`
`                |semi |autoconfirmed           = autoconfirmed`
`                |administrator |full |sysop    = sysop`
`                |#default                      =  }}`
`        |{{#switch:`
`           |semi |autoconfirmed           = autoconfirmed`
`           |administrator |full |sysop    = sysop`
`           |undefined                     = `
`           |#default                      =  }}`
`        |no|yes`
`      }}`
`  |no}}`

}}\|yes\|{{#ifeq:\|yes\| {{#switch:

` | pc1 | pc2 = `

<div class="metadata topicon nopopups" id="protected-icon" style="display:none; right:25px;">

` | #default = `

<div class="metadata topicon nopopups" id="protected-icon" style="display:none; right:55px;">

}}\[\[Image:}}

`|full=Padlock.svg`
`|semi=Padlock-silver.svg`
`|pc1=Padlock-silver-light.svg`
`|pc2=Padlock-orange.svg`
`|move=Padlock-olive.svg`
`|indef=Padlock-red.svg`
`|office=Padlock-black.svg`
`|create=Padlock-skyblue.svg`
`|#default=Transparent.gif`

}}}}}\|20px\|link=}}}}}\|}} \|pc1 = All edits by unregistered and new
users are subject to review \|pc2 = All edits by users who are not
reviewers or administrators are subject to review \|#default = This is
{{#switch:

` |semi=semi-`
` |move=move-`
` |indef=permanently `
` |create=creation-`
` |office=`
` |full`
` |#default=`
` }}protected`

}}{{#ifeq:\|indef\|\|{{#if:\| until {{#time:F j, Y\|}}}}}}{{#if:\|
}}.}}}\|alt=Page {{#switch:

`|pc1=protected with pending changes level 1`
`|pc2=protected with pending changes level 2`
`|semi=semi-protected`
`|move=move-protected`
`|indef=permanently protected`
`|create=creation-protected`
`|office=protected`
`|full`
`|#default=protected`

}}\]\]

</div>

\|

`|full=Padlock.svg`
`|semi=Padlock-silver.svg`
`|pc1=Padlock-silver-light.svg`
`|pc2=Padlock-orange.svg`
`|move=Padlock-olive.svg`
`|indef=Padlock-red.svg`
`|office=Padlock-black.svg`
`|create=Padlock-skyblue.svg`
`|#default=Transparent.gif`

}}}}}\|40px\|}}

`|pc1=protected with pending changes level 1`
`|pc2=protected with pending changes level 2`
`|semi=semi-protected`
`|move=move-protected`
`|indef=permanently protected`
`|create=creation-protected`
`|office=protected`
`|full`
`|#default=protected`

}}.}}}\]\] \| text = '''}}

`|full=This page is currently `[`protected`](Wikipedia:This_page_is_protected "wikilink")` from editing`
`|semi=Editing of this `` by `[`new`](Wikipedia:User_access_levels#Autoconfirmed_users "wikilink")` or `[`unregistered`](Wikipedia:User_access_levels#Anonymous_users "wikilink")` users is currently `[`disabled`](Wikipedia:Protection_policy "wikilink")
`|pc1=All edits made to this `` by `[`new`](Wikipedia:User_access_levels#Autoconfirmed_users "wikilink")` or `[`unregistered`](Wikipedia:User_access_levels#Anonymous_users "wikilink")` users are currently `[`subject to review`](Wikipedia:Pending_changes "wikilink")
`|pc2=All edits made to this `` by users who are not `[`reviewers`](Wikipedia:Reviewing "wikilink")` or `[`administrators`](Wikipedia:Administrators "wikilink")` are currently `[`subject to review`](Wikipedia:Pending_changes "wikilink")
`|move=This `` is currently `[`protected`](Wikipedia:This_page_is_protected "wikilink")` from `[`page moves`](Help:Moving_a_page "wikilink")
`|indef=This page is `[`protected`](Wikipedia:This_page_is_protected "wikilink")` from editing `*`indefinitely`*
`|office=This `` is currently `[`protected`](Wikipedia:This_page_is_protected "wikilink")` from editing`
`|create=`[`Recreation`](Help:Starting_a_new_page "wikilink")` of this `` `[`has been disabled`](Wikipedia:This_page_is_protected "wikilink")

}}{{#ifeq:\|indef\|\|{{#if:\| until {{#time:F j, Y\|}}}}}}.}}}**
}}\|yes\|This protection is**not''' an endorsement of the
{{#ifeq:\|move\|\[ current title\]\|\[ current version\]}}.}} See the
[protection policy](Wikipedia:Protection_policy "wikilink") and
\[&page=}} {{#switch: \| pc1 \| pc2 = pending changes \| \#default =
protection }} log\] for more details. {{#switch:

`|full|indef=Please discuss any changes on the `[`}}}`]({{TALKPAGENAME}}#{{#if:{{{section "wikilink")`; you may use the `` template to ask an `[`administrator`](Wikipedia:Administrator "wikilink")` to make an edit if it is supported by `[`consensus`](Wikipedia:Consensus "wikilink")`. {{#ifeq:``|`` ||You may also `[`request`](Wikipedia:Requests_for_page_protection "wikilink")` that this page be unprotected.}}`
`|semi=If you cannot edit this `` and you wish to make a change, you can {{#ifeq:``|``||`[`request an edit`](Template:Editsemiprotected "wikilink")`, `[`discuss changes on the talk page`]({{TALKPAGENAME}} "wikilink")`,}} `[`request unprotection`](Wikipedia:Requests_for_page_protection#Current_requests_for_unprotection "wikilink")`, `[`log in`](Special:Userlogin "wikilink")`, or `[`create an account`](Special:UserLogin/signup "wikilink")`.`
`|move=The page may still be edited but cannot be moved until unprotected. Please discuss any suggested moves on the `[`talk page`]({{TALKPAGENAME}} "wikilink")` or at `[`Wikipedia:Requested moves`](Wikipedia:Requested_moves "wikilink")`.  You can also `[`request`](Wikipedia:Requests_for_page_protection "wikilink")` that the page be unprotected.  `
`|office=If you can edit this page, please discuss all changes and additions on the `[`talk page`]({{TALKPAGENAME}} "wikilink")` first. `**`Do not remove protection from this page unless you are authorized by the Wikimedia Foundation to do so.`**
`|create=Please see the {{#if:``|`**[`deletion discussion`]({{{xfd}}} "wikilink")**` or the}} [`` deletion log] for details of why this page was deleted. If you would like to create a page at this title, you must first `[`request`](Wikipedia:Requests_for_page_protection "wikilink")` for it to be unprotected, or contact the administrator who deleted the page for the deleted material to be restored. If unsuccessful, you can use `[`deletion review`](Wikipedia:Deletion_review "wikilink")`.`

}}}}} }} }}\|<includeonly></includeonly>}}
<includeonly>{{#ifeq:\|no\|\|}}</includeonly><noinclude>

</noinclude>

[Category:Wikipedia pages with incorrect protection
templates](Category:Wikipedia_pages_with_incorrect_protection_templates "wikilink")