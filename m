Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798594387;
	b=OwMWhcaaDH3SzydzokQBa/Pu4lvWwaF8MkW2Qc/1lh7b4PU1RsM2Y/XJ4wFWJbbmUr7L
	 +tNairasY0/A/EH0o5PH8a2YHciC94/NbvolcVkwxl5xi1JRq+BwhxFwcIHF/6QgNljy/
	 pgluZ+V5ffwD/sMb9XchBC8uzEi2V2ZH1IPibWvbfU4wWj3zQ2I8ldaGCQ/t6z7y6aWo+
	 e/siFiVLe4UnxZaZQG4EoOlhGBwSJS6/hMgUdTOUZ6reMEVQgcLttk9G3VmKKbV9gtuyD
	 T9UoyjJV+U/+xrr62SaqNuC8ZMcEIs1Yoii4z/r/otSdl2A0KhTzrbwaz6tQ9Z+HS/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798594387;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HoNG4AXVRYmibVIUb5dZGjcH7gRgEGrcpKChbLejSOk=;
	b=uDhvbNJNBlCxOuTtojMKI1rzf26l3+E3ZGv9PKs48LH8csK/UTdNFJQf4DTUetn5Hs2H
	 RqNav45vLsZaUDDgVICqLiGuGQby8DeO0kr7XV6njCYTy8ZwP/wlYEXxe2rg6RDWt43rU
	 nzj/++1jWXgNOsCvqglB9J4EXsGMtojJRZKlo73sUKqo63bJff6Gyen6Qh3ptr/Pg/mPp
	 VZSLMqWZDSjWtd5MkMb5ZDHkBF+JaowEgPu8owiV1QO/ssyLOdOuS+xY8MWKxvPZxxDMm
	 QFrIrlUKRYo5urUdfUBVVbZpjpgN/oKyiAObiF9F13f0J95924Cll6jxxcEKnHoUw7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cHQl38W5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84CF9606A31F
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 01:33:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cHQl38W5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEBE71F000D9;
	Wed, 30 Dec 2026 01:33:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798594387;
	bh=HoNG4AXVRYmibVIUb5dZGjcH7gRgEGrcpKChbLejSOk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cHQl38W5rV7u4TfvcToJT73xk45OQ//OLnRH4vd0Ech7u+LljS8rW9E1TZN0QxBsq
	 8Lnawbk3q9j5XcE2Ohg9exT+eUNdcO8kiFHsadxA8YHS+QX85fKA6qoQasecmNwzHm
	 O1UfSo67ti+6fzNZMT4gV41yMTzqj3PxHHoBRaf3UbLShM9Lz6TkQNW+ZYkyQWzLpG
	 UQVXzSNrarwvSj41973UWduboNjBtiHsGJPzqv+l0BY5M4OHlWZbl3WmSpkJw3ihPa
	 Mmj0WWf6LyT2VWH0Zt68VSVk+A9YRLF35XQIEfUSwCBa8Uxf6F/3/TDxGtpVZRUFr4
	 lNN6/B6rrw87A==
Message-ID: <sashiko-outbox-292228@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] virtio_balloon: free returned hint pages outside the
 spinlock
Reply-To: sashiko-reviews@lists.linux.dev
To: lirongqing <lirongqing@baidu.com>, virtualization@lists.linux.dev
Cc: "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261230012507.2370-1-lirongqing@baidu.com>
References: <20261230012507.2370-1-lirongqing@baidu.com>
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
Date: Wed, 30 Dec 2026 01:33:06 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] virtio_balloon: bulk-detaching hint pages before freeing
  starves reclaim
- [Medium] virtio_balloon: O(N) IRQ-off walk and double pass in
  return_free_pages_to_mm()
--

commit 8ba07fffc66c529bc20f03935bf633a0a4ced8a5
Author: Li RongQing <lirongqing@baidu.com>

virtio_balloon: free returned hint pages outside the spinlock

This commit changes return_free_pages_to_mm() to move hinted pages from
vb->free_page_list onto a local list under free_page_list_lock, drop the
lock, and then call __free_pages() on the detached pages.

> diff --git a/drivers/virtio/virtio_balloon.c b/drivers/virtio/virtio_ball=
oon.c
> index eb84ed9d93cb5..639704749a942 100644
> --- a/drivers/virtio/virtio_balloon.c
> +++ b/drivers/virtio/virtio_balloon.c
> @@ -511,6 +511,7 @@ static unsigned long return_free_pages_to_mm(struct v=
irtio_balloon *vb,
>  {
>  	unsigned long num_returned =3D 0;
>  	struct page *page, *next;
> +	LIST_HEAD(pages);
> =20
>  	if (unlikely(!num_to_return))
>  		return 0;
> @@ -518,14 +519,18 @@ static unsigned long return_free_pages_to_mm(struct=
 virtio_balloon *vb,
>  	spin_lock_irq(&vb->free_page_list_lock);
> =20
>  	list_for_each_entry_safe(page, next, &vb->free_page_list, lru) {
> -		list_del(&page->lru);
> -		__free_pages(page, VIRTIO_BALLOON_HINT_BLOCK_ORDER);
> +		list_move(&page->lru, &pages);
>  		if (++num_returned =3D=3D num_to_return)
>  			break;
>  	}
>  	vb->num_free_page_blocks -=3D num_returned;
>  	spin_unlock_irq(&vb->free_page_list_lock);
> =20
> +	list_for_each_entry_safe(page, next, &pages, lru) {
> +		list_del(&page->lru);
> +		__free_pages(page, VIRTIO_BALLOON_HINT_BLOCK_ORDER);
> +	}
> +
>  	return num_returned;
>  }

[Severity: High]
Can detaching all hinted blocks onto a local list before freeing them starve
direct reclaim and trigger premature OOM kills?

During free-page hinting, send_free_pages() drains most free guest memory
onto vb->free_page_list.  On VIRTIO_BALLOON_CMD_ID_DONE,
report_free_page_func() calls return_free_pages_to_mm(vb, ULONG_MAX) in
preemptible workqueue context:

kworker                              direct reclaim
report_free_page_func()
  return_free_pages_to_mm(..., ULONG_MAX)
    spin_lock_irq(&free_page_list_lock)
    move all blocks to local list
    vb->num_free_page_blocks =3D 0
    spin_unlock_irq(&free_page_list_lock)
    /* preempted or in __free_pages() */
                                     do_shrink_slab()
                                       virtio_balloon_shrinker_count()
                                         returns 0, skips scan
                                     should_reclaim_retry() <-- OOM

Each __free_pages() call walks all tail struct pages in
__free_pages_prepare() and may zero or poison the block, so freeing gigabyt=
es
takes milliseconds to seconds.  The kworker can also be preempted after
spin_unlock_irq() while holding the entire pool on its stack list.

Throughout this window the detached blocks are invisible to both
virtio_balloon_shrinker_count() and NR_FREE_PAGES, allowing direct reclaim =
to
fail allocations or invoke the OOM killer.

Detaching and freeing in small bounded batches per lock/unlock cycle would
keep remaining blocks visible on vb->free_page_list for concurrent shrinker
calls.

[Severity: Medium]
Does the first loop still hold free_page_list_lock with interrupts disabled
for O(N) time on full drains, while adding a second pass over the list?

Because virtio_balloon_register_shrinker() leaves shrinker->batch at 0,
do_shrink_slab() caps each scan at SHRINK_BATCH (128 pages), so the shrinker
only ever requests one block at a time.  Multi-block calls come only from
report_free_page_func() and remove_common(), which both pass ULONG_MAX.

On large guests holding tens or hundreds of thousands of 4 MiB blocks, head
struct pages sit 64 KiB apart in vmemmap, so the IRQ-off list_move() walk
still takes O(N) time with dependent cache and TLB misses.  The second loop
then revisits every head struct page, doubling DRAM traffic past cache size.

Draining in small bounded batches per lock/unlock/free cycle would make the
IRQ-off section O(1) and keep each batch cache-resident between the two
loops.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230012507.2370=
-1-lirongqing@baidu.com?part=3D1
