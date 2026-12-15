Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343435;
	b=qoqxFXVjWCLsj61brK7GMoFZ3enDU9BiSG87nD8gVYBPctq2Uacn4rEqvjj4Z7PTn1F8
	 38CKHXVyCnGrFuWhGEh6aehb8nKI/hgvkxCni51/EiH9Eg7hP9hRwOxQ4WPRkvpTZ3B1+
	 0re3RSkKZxieIMPOMArGuP+3QyIIJCMacMxtt+UiabjwRNR0Tbnx/CBHz0HvbCl9Ofd7I
	 GdswI7crtMH1nh4s9qymGNSL4zaS6ltSPQWVzW6pddQidf3zVoO2zqI5U4emr4xlH0YMQ
	 rSMk80Te0P1oB9jufafcXZ9FNV1uDj3/AQhqWsxxJkcEt6HdkqRwWVtiokjdOSO0dGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343435;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WS08WmePfmkJeEDtHLqe+6zYjoXeTdtSKkBAlAau11w=;
	b=TT0m7yU0sKhgiquO/7gC7RH2nGHEuAshBPmzpj9qIsydMoSQtVruyJm/JM1shh6Ugy/4
	 GhMPnptME1mrn4MKpGFGzJLA5pOeXrCTqK2VI5El566NvyQhZA9yGR9jh+WpEzPRMB8Bb
	 zoOeaVcw5u0S6JKr/mvP9nOAlbKXNB07+NTSMUJFq6WaRhApFmMTGPzfwnzVZBnXztMgI
	 6HxIirHNIIphwU+TnvB+zxY44c1AeQbrZBS3qXKQ94P5WFHh+5LhX+CybX0+cA+PQTZQj
	 DQKkrmK7rmy2Y1dRkJwDd8Pa0jLP5eWibudoi1+m1s6RSJ1z4bPbcX+KMcn2bWhD03w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTmleUet;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51C53606A31D
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 14:03:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTmleUet
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E25E1F00936;
	Tue, 15 Dec 2026 14:03:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343435;
	bh=WS08WmePfmkJeEDtHLqe+6zYjoXeTdtSKkBAlAau11w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PTmleUetEF5iKkh54yreBEh9rSn0+UDKVKgJp5w5+HrTH8icItFMaC1P/aVXxhfBH
	 yaWarpcRMPJCaCgtO68eNPqgJY1WVVUAV3KZopWA3PTY0OXLDnIRdO/GCgGynkZdEY
	 z85lWuEQOse1J5tHqA9qYQLNpAP9P54s6HTGI2xadVRWkwEAfdWO05CDrqNNhVGshS
	 TzHsw6JwhEucAY8pTzKhUqbS8LOZrLO/8a83kfXbnV1oqpWCNJkyjBkEvHDfnHm+Yd
	 0q/CLtx9zu8RkFe36OLiISdJg/pdjDLo0S85lErWBXUAWLVHIC8G263fLGpb/pdMp6
	 pUtKlfXyAZl/A==
Message-ID: <sashiko-outbox-270751@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 03/11] hibernation: clear PG_reported before saving
 image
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
 Wilcox" <willy@infradead.org>, "Miaohe Lin" <linmiaohe@huawei.com>, "Zi Yan" <ziy@nvidia.com>, linux-mm@kvack.org, virtualization@lists.linux.dev, "Dan
 Williams" <dan.j.williams@intel.com>, "Dave Hansen" <dave.hansen@intel.com>, "David
 Hildenbrand" <david@redhat.com>, "Konrad Rzeszutek Wilk" <konrad.wilk@oracle.com>, "Luiz
 Capitulino" <lcapitulino@redhat.com>, "Michal Hocko" <mhocko@kernel.org>, "Nitesh
 Narayan Lal" <nitesh@redhat.com>, "Oscar Salvador" <osalvador@suse.de>, "Pankaj
 Gupta" <pagupta@redhat.com>, "Paolo Bonzini" <pbonzini@redhat.com>, "Rik
 van Riel" <riel@surriel.com>, "Vlastimil Babka" <vbabka@suse.cz>, "Wei Wang" <wei.w.wang@intel.com>, "Yang
 Zhang" <yang.zhang.wz@gmail.com>, "wei qi" <weiqi4@huawei.com>, "Rafael J.
 Wysocki" <rafael@kernel.org>, "Pavel Machek" <pavel@kernel.org>, "Len Brown" <lenb@kernel.org>, "Alexander
 Duyck" <alexander.h.duyck@linux.intel.com>, "Mel Gorman" <mgorman@techsingularity.net>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <6bc7abf52926173ef5a085c2cac09fc99fe0cd4c.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
 <6bc7abf52926173ef5a085c2cac09fc99fe0cd4c.1797256779.git.mst@redhat.com>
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
Date: Tue, 15 Dec 2026 14:03:53 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] PM: hibernate: mark_free_pages() calls undefined
  ClearPageReported()
- [Medium] PM: hibernate: cleared PG_reported pages lack post-resume
  reporting notify
- [Medium] PM: hibernate: mark_free_pages() clears PG_reported before
  freeze and on abort
- [Low] PM: hibernate: mark_free_pages() unconditionally dirties free
  page->flags
--

commit 16f974d35de8ca1a74cacaeaab9c505630f1e62e
Author: Michael S. Tsirkin <mst@redhat.com>

hibernation: clear PG_reported before saving image

This commit clears PG_reported on free buddy pages in mark_free_pages() so
free pages excluded from the hibernation image can be re-reported after
resume.

> diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
> index d5dba0e50b2eb..2b32d882da5c4 100644
> --- a/kernel/power/snapshot.c
> +++ b/kernel/power/snapshot.c
> @@ -1274,6 +1274,11 @@ static void mark_free_pages(struct zone *zone)
>  		list_for_each_entry(page, free_list, buddy_list) {
>  			unsigned long i;
> =20
> +			/*
> +			 * Free page contents are not preserved across hibernation.
> +			 */
> +			ClearPageReported(page);

[Severity: High]
Does ClearPageReported() exist?  include/linux/page-flags.h declares this
flag with __PAGEFLAG(Reported, reported, PF_NO_COMPOUND), which only defines
PageReported(), __SetPageReported(), and __ClearPageReported().

This breaks compilation when CONFIG_HIBERNATION=3Dy.  Since mark_free_pages=
()
already holds zone->lock, __ClearPageReported(page) can be used instead.

[Severity: Medium]
Will clearing PG_reported alone actually trigger page reporting after resum=
e?
Once page_reporting_process() finishes before hibernation, prdev->state is
saved as PAGE_REPORTING_IDLE, and neither hibernation_snapshot() nor the
balloon restore callbacks (virtballoon_restore(), balloon_resume()) wake it.

Post-probe reporting is only scheduled by page_reporting_notify_free() when=
 a
freed block merges to at least page_reporting_order.  If swsusp_free() on
resume does not coalesce a block of that order, prdev->state stays idle and
the cleared free pages remain unreported indefinitely.

[Severity: Medium]
Is mark_free_pages() too early to clear PG_reported?  It is also called via
hibernate_preallocate_memory() -> count_data_pages() before
freeze_kernel_threads(), while page_reporting_process() is still active on
system_freezable_wq.

Clearing the flag there causes subsequent frees in shrink_all_memory() or
free_unnecessary_pages() to wake page_reporting_process(), which then
contends on zone->lock and redundantly re-reports already-reported pages.  =
It
also triggers unnecessary re-reporting after aborted or test hibernations.

Clearing PG_reported only on restore (!in_suspend in create_image(), alongs=
ide
clear_or_poison_free_pages()) would avoid mutating live free pages beforeha=
nd.

[Severity: Low]
Should the clear be guarded so mark_free_pages() does not dirty page->flags
when PG_reported is already clear?  Right now this writes every free buddy
head page of every order under IRQ-disabled zone->lock, even on systems
without CONFIG_PAGE_REPORTING or an active reporting driver.

Checking IS_ENABLED(CONFIG_PAGE_REPORTING) && PageReported(page) before
clearing, similar to __del_page_from_free_list(), avoids unnecessary vmemmap
cacheline dirtying.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796055726.gi=
t.mst@redhat.com?part=3D3
