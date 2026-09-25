<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# The second fixture

A second page so that cross-page links, anchors into another page, and the
navigation between two rendered documents are all exercised rather than
assumed.

## A section in the second fixture

The first fixture links to this heading by anchor. If the renderer's
slugification ever stops matching `check_doc_closure.heading_slug`, that link
breaks and the fixture render fails - which is the point of having one
definition of the rule and two consumers of it.

[Back to the first fixture](constructs.md).
