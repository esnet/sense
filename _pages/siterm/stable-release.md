---
title: SiteRM stable release
description: "Find the current stable SiteRM version and its upgrade notes."
layout: single
classes: wide
permalink: "/docs/siterm/stable-release/"
author_profile: false
sidebar:
  nav: "siterm"
---

{% assign version = site.data.products.siterm.stable_version %}
{% assign release = site.categories.releases | where: 'product', 'siterm' | where: 'version', version | first %}

SiteRM **{{ release.version }}** is the current stable release. It was published on {{ release.date | date: '%B %-d, %Y' }}.

{{ release.summary }}

Read the [SiteRM {{ release.version }} release notes]({{ release.url | relative_url }}) before upgrading, or browse the
[SiteRM release archive]({{ '/releases/siterm/' | relative_url }}).
