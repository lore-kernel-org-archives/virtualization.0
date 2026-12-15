Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343443;
	b=PyET0pKJC1S3kj/17S5NeXoYPxGYacSrAU/sHsZPgoIaXkYjHyZgGLLfAzJHDobC7HVd
	 bf4hoO3htWhlp33hvgEExNkII07pf0I6Aa8YiOr508CJJa2R3kcQzLMiss9vngcR/dDGZ
	 DrFKgaqeKKmbbLNAAOUuM1ELPclf/1ETzbyPpfjKT75jRgw1LEBnOxkbcTfAWYqVD9AL7
	 GeKSAijmU0qFe4xDCDgcmNjWc8xgtERPtb3u5do+5DsjFC4oThJycwG4qKU88kMOwHbYj
	 lKr5LG8zio5vYxTCQv4EO+iYW1NBhg69PeEeo4dypWcyp8U6MshRYIVEdeX7zOmF9KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343443;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lrmMMZwbhLHNVJjlzTiXciZpANC+Z3E7ObdBYBaF/Rk=;
	b=5haQ8/ljgPowgWjXdulaSPYhXjZIUF9gn6S5wzXxP2tU0mREdqvNKgjkNwyvDYg5sI2r
	 Yw5NCKA9q6yh8XOMyf3OjqpvXumxD2VuQkizek4/H2aqbRwaJoCemlRyLmc1YxA3w5gsl
	 O/pzzroOM3RyWKBWOAy1UnTFL440FeE+8pQaLL0LuqoWbi07lW2kPic75WxkbyQNugqcb
	 vyMsYw0lWB/BdDwRV1gtm1dlgDxZGV/gfdECI2rXIOArSDuatO6w+IBdkeffhYruwGHDZ
	 m3WJyouQyfeX4klvvGuLe2lcOGSRv/hOg6jhVkHrd5AV1dRYSNPstgt8arqmw4F90DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iSo/Bmrv";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC0E8606A31F
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 14:04:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iSo/Bmrv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50FCC1F00936;
	Tue, 15 Dec 2026 14:04:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343442;
	bh=lrmMMZwbhLHNVJjlzTiXciZpANC+Z3E7ObdBYBaF/Rk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iSo/BmrvxPA0yLe7FsagaMMmOsIMnFcbciKevJzDuzFd97aAOynr4aityyNg65nZB
	 naG6lcju2Ad+nCWc8+SgWVVC17Ix+Jq5ZQGAPU7cQ4AVCspNCnQ1WtBvSXLnumsP8k
	 /r0kM/d34JtFNem9aXY2ym0ASeA/B7MuK8lE5LHtoC6rWyRI2vCsH6H36XCPWo2q5o
	 Nghv+HKEvfjTN9OqaNXuPHS2eM7NrTfDxFn6r2AqxomPatyScHUBM1KE6AvtqZCgJf
	 Aov25Wio5an8t0tS155LJviPxmZdMNjeVd83ma7rkdtm0qyXzbymUgRSgrVKhQyalD
	 XwyszN3jVK7iQ==
Message-ID: <sashiko-outbox-270754@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 06/11] mm: page_reporting: support host-zeroed
 reported pages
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
In-Reply-To: <1c2c52ea64dad1bc839dc217b7a471c2f7e44754.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
 <1c2c52ea64dad1bc839dc217b7a471c2f7e44754.1797256779.git.mst@redhat.com>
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
Date: Tue, 15 Dec 2026 14:04:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: take_page_off_buddy() leaves stale PG_zeroed on hwpoison
  and guard pages
- [Medium] mm: non-atomic __SetPageZeroed() races with
  TestSetPageHWPoison()
--

commit 196f57a4165f467d4cb88e64fa2f64a3a4dee581
Author: Michael S. Tsirkin <mst@redhat.com>

mm: page_reporting: support host-zeroed reported pages

This commit adds a host_zeroes_pages flag to page_reporting_dev_info and
marks successfully reported pages with PG_zeroed in page_reporting_drain()
when that flag is set.

> diff --git a/mm/page_reporting.c b/mm/page_reporting.c
> index de587be178010..841dcd64777d1 100644
> --- a/mm/page_reporting.c
> +++ b/mm/page_reporting.c
> @@ -127,6 +127,9 @@ page_reporting_drain(struct page_reporting_dev_info *=
prdev,
>  		int mt =3D get_pageblock_migratetype(page);
>  		unsigned int order =3D get_order(sg->length);
> =20
> +		if (reported && prdev->host_zeroes_pages)
> +			__SetPageZeroed(page);
> +
>  		__putback_isolated_page(page, order, mt);
> =20
>  		/* If the pages were not reported due to error skip flagging */

[Severity: Medium]
Can setting PG_zeroed here leave stale PG_zeroed flags on pages removed by
take_page_off_buddy()?

Unlike PG_reported, PG_zeroed is preserved across del_page_from_free_list()
so prep_new_page() can observe it, meaning non-allocation buddy removals
must clear it explicitly as __isolate_free_page() does.
take_page_off_buddy() removes page_head from the free list and calls
break_down_buddy_pages() without clearing PG_zeroed.

When the poisoned page is page_head, PG_zeroed remains set on it and
put_page_back_buddy() later returns it directly via __free_one_page(),
bypassing __free_pages_prepare().  A subsequent allocation can then skip
zeroing and expose non-zero or corrupted contents.

With debug_guardpage_minorder enabled and target !=3D page_head,
break_down_buddy_pages() can also turn page_head into a guard page with
PG_zeroed still set; hibernation neither saves guard pages nor clears
PG_zeroed on them in mark_free_pages(), leaving a stale flag after resume.
Clearing PG_zeroed on page_head in take_page_off_buddy() would avoid both
cases.

[Severity: Medium]
Can non-atomic __SetPageZeroed() race with TestSetPageHWPoison() and
silently clear PG_hwpoison?

__SetPageZeroed() does a non-atomic __set_bit() on page->flags.f under
zone->lock, while memory_failure() sets PG_hwpoison atomically on the same
flags word under mf_mutex without taking zone->lock:

CPU0                                  CPU1
page_reporting_drain()                memory_failure()
  lock(&zone->lock)                     lock(&mf_mutex)
  __SetPageZeroed(page)
    load page->flags.f
                                        TestSetPageHWPoison(page)
    store flags | PG_zeroed  <-- clears PG_hwpoison
  __putback_isolated_page(...)

Because the page is still isolated when CPU1 inspects it, memory_failure()
can exit relying on PG_hwpoison to block future allocations, while CPU0
returns the corrupted page to the buddy freelist with PG_hwpoison cleared.

Once PG_zeroed is set, prep_new_page() also calls non-atomic
__ClearPageZeroed() with no lock held, exposing the same race.  Using the
atomic SetPageZeroed() and ClearPageZeroed() helpers already defined in
include/linux/page-flags.h would prevent losing PG_hwpoison.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796055726.gi=
t.mst@redhat.com?part=3D6
