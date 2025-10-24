This is the meta-template.

It helps other templates detect what type of page they are on.

It detects and groups all the different
[namespaces](Wikipedia:Namespace#Enumeration "wikilink") used on
Wikipedia into several types:


**main** = Main/article space, as in normal Wikipedia articles.

**talk** = Any talk space, such as page names that start with "Talk:",
"User talk:", "File talk:" and so on.

**user, wikipedia, file, mediawiki, template, help, category**,
**portal** and **book** = The other namespaces except the talk pages.

**other** = Any namespaces that were not specified as a parameter to the
template. See explanation below.

For backwards compatibility this template also understands the old name
**image** for **file**. But using **image** is now deprecated.

**Note!** For most usage cases it might be better to use the simpler
namespace detection templates. (See the [see also](#See_also "wikilink")
section below.) Since this template is more prone to human errors such
as misspelling the parameter names.

### Usage

This template takes one or more parameters named after the different
page types as listed above. Like this:

    {{namespace detect
    | main  = Article text
    | talk  = Talk page text
    | other = Other pages text
    }}

If the template is on a main (article) page, it will return this:



If the template is on any other page than an article or a talk page it
will return this:



The example above made the template return something for all page types.
But if we don't use the **other** parameter or leave it empty then it
will not return anything for the other page types. Like this:

    {{namespace detect
    | file     = File page text
    | category = Category page text
    | other    =
    }}

On any pages other than file and category pages the code above will
render nothing.



By using an empty parameter you can make it so the template doesn't
render anything for some specific page type. Like this:

    {{namespace detect
    | main  =
    | other = Other pages text
    }}

The code above will render nothing when on mainspace (article) pages,
but will return this when on other pages:



### Demospace and page

For testing and demonstration purposes this template can take two
parameters named **demospace** and **page**.

Demospace understands any of the page type names used by this template,
including the **other** type. It tells the template to behave like it is
on some specific type of page. Like this:

    {{namespace detect
    | main  = Article text
    | other = Other pages text
    | demospace = main
    }}

No matter on what kind of page the code above is used it will return
this:



The **page** parameter instead takes a normal pagename. It makes this
template behave exactly as if on that page. The pagename doesn't have to
be an existing page. Like this:

    {{namespace detect
    | user  = User page text
    | other = Other pages text
    | page = User:Example
    }}

No matter on what kind of page the code above is used it will return
this:



It can be convenient to let your template understand the demospace
and/or page parameter and send it on to the template. Then do like this:

    {{namespace detect
    | main  = Article text
    | other = Other pages text
    | demospace = {{{demospace|}}}
    | page  = {{{page|}}}
    }}

If both the **demospace** and **page** parameters are empty or undefined
then the template will detect page types as usual.

### Parameters

List of all parameters:

    {{namespace detect
    | main  =
    ...
    | other =
    | demospace = {{{demospace|}}} / main / talk / user /
                  wikipedia / file / mediawiki / template /
                  help / category / portal / book / other
    | page  = {{{page|}}} / User:Example
    }}

Note: Empty values to the "main" ... "book" parameters have special
meaning.

### Technical details

Namespace "Image" was renamed to "File" on 11 December 2008. This
template was updated to understand both names well before that, thus it
still works fine. For backwards compatibility it still understands
"image" both as a parameter name, such as "image = File page text", and
as a value "demospace = image".

Namespace "Book" was added to the English Wikipedia on 28 December 2009.
This template has been updated so it detects the "Book:" namespace as
type **book**, and it already automatically detected "Book talk:" as
type **talk**.

If you intend to feed tables as content to the numbered parameters of
this template, then you need to know this:

[Templates](Help:Template "wikilink") do have a problem to handle
parameter data that contains pipes "`|`", unless the pipe is inside
another template `{{name|param1}}` or inside a piped link
`[[Help:Template|help]]`. Thus templates can not handle
[wikitables](Help:Table "wikilink") as input unless you escape them by
using the template. This makes it hard to use wikitables as parameters
to templates. Instead the usual solution is to use "[HTML
wikimarkup](Help:HTML_in_wikitext "wikilink")" for the table code, which
is more robust.

For more technical details such as about "copying to other projects" and
"CSS based namespace detection" see and its talk page.

### See also

<includeonly>

</includeonly>

[Category:Namespace manipulation
templates](Category:Namespace_manipulation_templates "wikilink")