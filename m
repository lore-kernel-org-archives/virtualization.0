Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257003;
	b=YCBfzBEfHUES433lPyDrYjmkKNmP43+iRryxRObTjy1LpwfGjoJAOkMudIgOqqc/Ket0
	 cMY5LsIcvOwmuetZ1+ojMWhV4jBMcWRKZd0kGAINcbkgUynHcs0w+kw5VnXXhYoxolqP5
	 3F7/S0HbP8WowIlfJJ3fizHZ1w4LhZb4d7s3lMEMQWAKD6355guwpOOhAnnUjzVJFSymX
	 SuSHDP8FVmfOhI8CHA+wLqoKyRxwGen82M7D7hcVem4z+Suh4A2tZYB0hnxWwodo0XP4k
	 sPvaOUxN9y1VXKGgUZhGKoUt3VCN9wdb+LUpRTQHe3LXwO3atz0JG5iQetBmXCyaA2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257003;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mailer:X-Mutt-Fcc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition;
	bh=+OA/zcsjq63JPzuMzWBQkG0QeVMcla04oMpDXuuT9Bo=;
	b=dxTt8soheaf1MVKT37y9zp9FUnZHI4S9uglTRcSZmRfcnU3IQP+54EJMnKkQ13yyxVQS
	 43WuX2upjJg8D85gK0950ogvjuqLjqS87tLTJEx8Mf1KkHCJ7MRKtCc26nTKHpx4ufXHp
	 J2X9dL4sFHMXug9Lrs71pDzhAsELITU8RtpA4/qTlhjBxEyy0UTRrIKTbsVhT0vOi1MyY
	 nBkMj4hF56Mew/EAgSvemLa5hWImLNoAzAVVUa5LpUQDvm+mMehGncN5K2nTsMQWYEA2q
	 VzocDhbVUKnTvLVksyK3EcffAdGAXmWU6pqM8MGsWyR0Z16C5oGLnk35M+3vulMkMOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GSQGYIZU;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F1D606A336
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 14:03:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4F1D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GSQGYIZU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797257001;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+OA/zcsjq63JPzuMzWBQkG0QeVMcla04oMpDXuuT9Bo=;
	b=GSQGYIZU185sygDhI55pf2q1/vaJHD6Qw0padNB8t8WrZ0zb9/PqL9AMbrgHAV3Au5MdmB
	Psslu6Gv3vd6mSjMgOgp/4dOLcid/XexNVRWzgOSKwqp+4s5OL34CLeVZiRpxfOAHehk6a
	upH7U47nv2XpKxkn47+cPxf/CpefcHQ=
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com
 [209.85.218.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-458-pW7xzaODOyWqOw2zVS-Z7Q-1; Mon, 14 Dec 2026 14:03:19 +0000
X-MC-Unique: pW7xzaODOyWqOw2zVS-Z7Q-1
X-Mimecast-MFC-AGG-ID: pW7xzaODOyWqOw2zVS-Z7Q_1797256998
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c5613042970so10340666b.0
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 06:03:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256998; x=1797861798;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+OA/zcsjq63JPzuMzWBQkG0QeVMcla04oMpDXuuT9Bo=;
        b=CMrq1P+2R8Ws3zDdwyCrSRM7/Ia7UP9MfgI8eMNJ0RRjXyYPQs/SSsFBwB7UWgT8FB
         gHkIPbtALhFgWBZPyfQySN09E59FabcusC8WYmeS6FiyEod7VxnUuyq8QEboZC5IFBRU
         vRyp6vYhAFjKtlkPO0aOP4kc7RpjFWzHZEpcYVCwPV7rfHsN20lM/nmsYdQAtuh85g5g
         SEo7gBu8RV7T6KxZ18cKTlDSi3CkKIXgv4/t8mrtExlakhr5CKiXN0/7UzG17lW7PSdx
         NyT9JMtiqQ1J/C8fNPQmcTh2xLyziE0a83OUYg+uxNWb9IDrFEeG764GGTvHe6cLO8cN
         NCeA==
X-Forwarded-Encrypted: i=1; AL+hErHoKtw5WbpFNjugvxzKn9jTfEJGgNoqW42JElo3hi8DX/CiK3AHz0BF3Lbx9y/lL0HtIVWCTombw3pNK4xDpg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9LNlICagVPRmbYKy9n2e9W/QiEvhaIfzriolaW9sZ4WZgDgNH7
	F/bc3+ojz1qyKmNbVyxXVLZ6kY1aQLSelbzpOv1AgfgshoZ+HR8nvEGNePBKVjl/Zb14vG7n22C
	l7S+doRiocYaZsqsgldtfYNtkTDMFkueWSyQ22sM7++lPdct51wKBXhsm/OZlUol+RG2G
X-Gm-Gg: AZFdTZcitx18JFVpYmN4NRM5tLPwWX6CWn0+3z8pcSejav73g9MW9uMTDSWU3/BU9kk
	zeTGlSqDLJinnpgeRJZVqtVRxAbRlZvrMfM3d1T2r3bUfsafOl3L5zF0L0TIkBSpLykc1ayiIcV
	drE3SvMb50/ida4flHSqWDP6MhW2m2GM3R/VN9Dtjik7HTwrLj/UCZnkwb/cDgk2iBEnBofxesE
	wnHJZ2GKEIcm8LKfcnX4lPmXx3sxK1DdimP+hBzc1Y42kfUmdOThqUa2OfAEPNeRONJDdhV3cj6
	EZvGUjJ9tHsqvgKP9hRoekBOE2VHoXlGKyJ4qn1dKuW87dBbVqgwgOrFaeV3Qd7WcCnpXpvoIo6
	HPURT3VU36SAM1RMe+ME1TPCnUCfSAuxUwnOb5qJD6w==
X-Received: by 2002:a17:906:794c:b0:c55:4521:a8b0 with SMTP id a640c23a62f3a-c55eddd2ee0mr438439166b.28.1797256997702;
        Mon, 14 Dec 2026 06:03:17 -0800 (PST)
X-Received: by 2002:a17:906:794c:b0:c55:4521:a8b0 with SMTP id a640c23a62f3a-c55eddd2ee0mr438429166b.28.1797256996758;
        Mon, 14 Dec 2026 06:03:16 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm10740098f8f.51.2026.12.14.06.03.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:03:15 -0800 (PST)
Date: Mon, 14 Dec 2026 09:03:12 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Brendan Jackman <jackmanb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Jason Wang <jasowang@redhat.com>,
	Andrea Arcangeli <aarcange@redhat.com>, Dev Jain <dev.jain@arm.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Greg Ungerer <gerg@linux-m68k.org>,
	Gregory Price <gourry@gourry.net>,
	"Huang, Ying" <ying.huang@linux.alibaba.com>,
	Lance Yang <lance.yang@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>,
	Magnus Lindholm <linmag7@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
	Miaohe Lin <linmiaohe@huawei.com>, Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org, virtualization@lists.linux.dev,
	"Liam R. Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Johannes Weiner <hannes@cmpxchg.org>
Subject: [PATCH v12 08/11] mm: skip zeroing of pre-zeroed order-0 user pages
Message-ID: <8a4ad7440213786e2423c84f655b969233d9954f.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 3IODm28zEByvVWnOiw9gLZTb0XGAiFkD5qnrnP5JYi4_1797256998
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Skip initialization for order-0 PG_zeroed folios.

For the generic vma_alloc_zeroed_movable_folio(), skip clearing known-zero
contents and unpoison KMSAN metadata.

On x86, vma_alloc_zeroed_movable_folio() requests __GFP_ZERO, so check
PageZeroed() in post_alloc_hook() to cover that.

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Assisted-by: LLM
---
 include/linux/highmem.h | 8 ++++++--
 mm/page_alloc.c         | 5 ++++-
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/include/linux/highmem.h b/include/linux/highmem.h
index 030917cad9b4b..348e38a50e60e 100644
--- a/include/linux/highmem.h
+++ b/include/linux/highmem.h
@@ -346,8 +346,12 @@ struct folio *vma_alloc_zeroed_movable_folio(struct vm_area_struct *vma,
 	struct folio *folio;
 
 	folio = vma_alloc_folio(GFP_HIGHUSER_MOVABLE, 0, vma, vaddr);
-	if (folio && user_alloc_needs_zeroing())
-		clear_user_highpage(&folio->page, vaddr);
+	if (folio) {
+		if (folio_is_zeroed(folio))
+			kmsan_unpoison_memory(folio_address(folio), PAGE_SIZE);
+		else if (user_alloc_needs_zeroing())
+			clear_user_highpage(&folio->page, vaddr);
+	}
 
 	return folio;
 }
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 681aa8d2939e9..00161d137e39e 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -1825,8 +1825,11 @@ inline void post_alloc_hook(struct page *page, unsigned int order,
 				gfp_t gfp_flags, unsigned int alloc_flags)
 {
 	const bool zero_tags = gfp_flags & __GFP_ZEROTAGS;
+	/*
+	 * Skip zeroing if already done. Sanitizer handling still needs to happen.
+	 */
 	bool init = !want_init_on_free() && want_init_on_alloc(gfp_flags) &&
-			!should_skip_init(gfp_flags);
+			!should_skip_init(gfp_flags) && !PageZeroed(page);
 	int i;
 
 	set_page_private(page, 0);
-- 
MST

