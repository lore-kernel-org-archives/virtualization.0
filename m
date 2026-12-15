Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343444;
	b=eZm2Lc69WosTASVkJouM1/8T0iEQeL3WoYKbk0icisQ9RcVxZQcyrMOiV1ME/IdFNZG8
	 x270JyEq7FUbCgs3hfsfB4oXpwtZrtjHhySxBRNmFN88ODqjorglPqv4swOcJEk5ACOaM
	 KmZ+4ZEfZDgC5sjvyZ/5EJJqXgIJRfRkAcQ+Vz+ERal5UBPW5iL13aEPaxL8148YU2wg6
	 46RtKBva1+t5EyjItpVavdAjhvOZtjsc7QolatSvV1+7bUrtNXaQTHbypie4QtZD7MyWX
	 L7k+vKIkfmLZq+iPqW2dGtrxEbYN1X8sKf/KNHgvne5nU1SuD6H7C2M7ZPt3pNH6dmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343444;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sFcWhUMSQAIkAzlcjILpUWocCu77QR6/f4KNxCkKpNQ=;
	b=mZXE1LyzHP0DfU8DquO/QvC8fhVvgz/rwRhs7W/zLm53L1Gq9UNzAWxtQbaJGQwrijFR
	 k9wX7umnblrfCejiyu85Auc03vkU7GNR+2QUc3lSx1QIC9miOd45L5ZPiPpN1jFZ5uQCN
	 RgkWwZcNNf9Yhjr0o2S3N4o4PhKseONNFMjDvIMduN8Mwshg4WN8xOpvM1opHh/w6+sFI
	 I79qq4td+NUZH3dxOg2pojJnzIRximF7jx4g7MdTIuu3G1cq23LdIMjRDtIynHNXW4c4v
	 LpimRyRO1uNfLPxOy3o2jOsuZpDUHa6roo0lwKMCDE4MTv2bRENt1mt4p2b2wxGCWaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d1gNSuI0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FBC9606A31F
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 14:04:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d1gNSuI0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F10301F01565;
	Tue, 15 Dec 2026 14:04:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343444;
	bh=sFcWhUMSQAIkAzlcjILpUWocCu77QR6/f4KNxCkKpNQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d1gNSuI0aeQJJd71gPVJYY3yeqLg2XAKOknMW9XDvFo+hcl1oq2ObCBYs6VoU8qAJ
	 iW7yls66TRqca+eC2i49uqJdzFogJsx73Bq0BvFbZO8ksFxvRtLSfjuLi3VW222tJa
	 +KyhsuRiyvyjFcrDCA3w+u2Jus779MiPhPJkdvdeTDs1/f3EQq0eo3RCYPf+NqPSwr
	 M9X8Z8XN4T/JBnGLTHWyKiyIAUq0ipD8vZnlh76JLS3vdDx7dFKwzHar3fv+Ku9UXP
	 xWSjJFRatk4YLd8hAbOBORhwuMSM5obkGzoHLer9gPpeB9UYk38Ax1XrylpG9LUyKR
	 SHTPFeGdoM6mA==
Message-ID: <sashiko-outbox-270756@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 08/11] mm: skip zeroing of pre-zeroed order-0 user
 pages
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Brendan Jackman" <jackmanb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Suren Baghdasaryan" <surenb@google.com>, "Jason
 Wang" <jasowang@redhat.com>, "Andrea Arcangeli" <aarcange@redhat.com>, "Dev
 Jain" <dev.jain@arm.com>, "Geert Uytterhoeven" <geert@linux-m68k.org>, "Greg
 Ungerer" <gerg@linux-m68k.org>, "Gregory Price" <gourry@gourry.net>,
 =?utf-8?b?SHVhbmcsIFlpbmc=?= <ying.huang@linux.alibaba.com>, "Lance Yang" <lance.yang@linux.dev>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Magnus Lindholm" <linmag7@gmail.com>, "Matthew
 Wilcox" <willy@infradead.org>, "Miaohe Lin" <linmiaohe@huawei.com>, "Zi Yan" <ziy@nvidia.com>, linux-mm@kvack.org, virtualization@lists.linux.dev, "Liam
 R. Howlett" <liam@infradead.org>, "Mike Rapoport" <rppt@kernel.org>, "Brendan
 Jackman" <brendan.jackman@linux.dev>, "Johannes Weiner" <hannes@cmpxchg.org>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <8a4ad7440213786e2423c84f655b969233d9954f.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
 <8a4ad7440213786e2423c84f655b969233d9954f.1797256779.git.mst@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 14:04:02 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mm: unconditional folio_address() in
  vma_alloc_zeroed_movable_folio()
- [Medium] mm: post_alloc_hook() skips zeroing beyond order-0 user pages
- [Low] mm: take_page_off_buddy() leaves stale PG_zeroed set on hwpoison
  pages
--

commit 18f0e4423d69ae2a62d1f08804f3d26489302302
Author: Michael S. Tsirkin <mst@redhat.com>

mm: skip zeroing of pre-zeroed order-0 user pages

This patch skips zero-initialization for pre-zeroed order-0 user pages in
vma_alloc_zeroed_movable_folio() (while unpoisoning KMSAN metadata) and in
post_alloc_hook() when PageZeroed() is set.

> diff --git a/include/linux/highmem.h b/include/linux/highmem.h
> index 030917cad9b4b..348e38a50e60e 100644
> --- a/include/linux/highmem.h
> +++ b/include/linux/highmem.h
> @@ -346,8 +346,12 @@ struct folio *vma_alloc_zeroed_movable_folio(struct =
vm_area_struct *vma,
>  	struct folio *folio;
> =20
>  	folio =3D vma_alloc_folio(GFP_HIGHUSER_MOVABLE, 0, vma, vaddr);
> -	if (folio && user_alloc_needs_zeroing())
> -		clear_user_highpage(&folio->page, vaddr);
> +	if (folio) {
> +		if (folio_is_zeroed(folio))
> +			kmsan_unpoison_memory(folio_address(folio), PAGE_SIZE);
> +		else if (user_alloc_needs_zeroing())
> +			clear_user_highpage(&folio->page, vaddr);
> +	}

[Severity: Medium]
Does this evaluate folio_address() unconditionally on highmem folios?

vma_alloc_folio(GFP_HIGHUSER_MOVABLE, ...) can return an unmapped highmem
folio on 32-bit CONFIG_HIGHMEM builds.  Because the disabled
kmsan_unpoison_memory() stub is an empty static inline function rather
than a macro, C still evaluates folio_address(folio).

Under HASHED_PAGE_VIRTUAL, page_address() is an out-of-line call that
takes spin_lock_irqsave(&pas->lock) on every pre-zeroed highmem page fault
only to return NULL and discard it.  Guarding the call with
IS_ENABLED(CONFIG_KMSAN) avoids this overhead.

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index 3fd17dcfae5b7..f53f3e22d4cf0 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -1841,8 +1841,11 @@ inline void post_alloc_hook(struct page *page, uns=
igned int order,
>  				gfp_t gfp_flags, unsigned int alloc_flags)
>  {
>  	const bool zero_tags =3D gfp_flags & __GFP_ZEROTAGS;
> +	/*
> +	 * Skip zeroing if already done. Sanitizer handling still needs to happ=
en.
> +	 */
>  	bool init =3D !want_init_on_free() && want_init_on_alloc(gfp_flags) &&
> -			!should_skip_init(gfp_flags);
> +			!should_skip_init(gfp_flags) && !PageZeroed(page);

[Severity: Medium]
Does adding !PageZeroed(page) here skip zeroing for more than order-0 user
pages?

The commit message scopes this to order-0 user pages, including x86
vma_alloc_zeroed_movable_folio().  In post_alloc_hook(), this check skips
zeroing for all __GFP_ZERO and init_on_alloc allocations of any order
across all architectures, including kernel page tables and slab pages.

This silently expands reliance on host-reported PG_zeroed pages from
anonymous user folios to all kernel allocations and init_on_alloc
hardening without noting it in the commit message.

[Severity: Low]
Can take_page_off_buddy() leave a stale PG_zeroed flag on hwpoisoned
pages?

When take_page_off_buddy() removes a free buddy block whose head page has
PG_zeroed set and page =3D=3D page_head, neither del_page_from_free_list() =
nor
break_down_buddy_pages() clears PG_zeroed (unlike __isolate_free_page()).

This leaves PG_zeroed (aliased to PG_private_2) set on a
PageHWPoisonTakenOff page, exposing KPF_PRIVATE_2 in /proc/kpageflags.
If unpoison_memory() later returns it via put_page_back_buddy(),
post_alloc_hook() and vma_alloc_zeroed_movable_folio() will skip zeroing.

Clearing PG_zeroed in take_page_off_buddy() keeps the flag restricted to
buddy pages.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796055726.gi=
t.mst@redhat.com?part=3D8
