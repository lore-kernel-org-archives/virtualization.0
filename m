Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256984;
	b=V5CUzBOx/8tnWsFnPY4BmNfs3p0krhfNoTOugwHBTXk0kr3PxtvuvbY3HFUTvm+qUbOh
	 vbzNcLBnMSWAuXl1z2gqTiGE2J+vMbPeuClqb0+EpTssDJpRC1ObiZe6YhjibN5YFFv7e
	 2XGOJgQMjJ3WyJQ2Y+F8qup5k6Z2CIWci8rieJXjNgj6j+qkimZdcFcl3Gdmo6fKWcRp2
	 BbrGFQaCmHRR2H1kgzH4auMpzf/iBZfV10Fz64B2PxrFeUosZpAYa1N6pAGjb0YZgMhM+
	 POQGwQJFH+GTf/XKO83IY1cZfwBQiFXkR3mjjoltqBWvZNmJeNBtq3ywMXmLHoBc4lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256984;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mailer:X-Mutt-Fcc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition;
	bh=9kKPxwb6umjAQYE3xBv1MhRGVGFr/cGYlk2+LXqiFRY=;
	b=WzV2VITRgohmMD0ibe18anO3BofOsdQGzvZbfQUxaztkpVstzjcknJqMky7NrRuXiwf9
	 i821uln5pcqz7iMmfT5ae4FG6Z214SjUjwj2xU1mJalK/Zgm7SQxPvCE90e4DpZy7AopN
	 BMxTn8N4i4PRVifuaxbZSXQlwD6yg5C+yG3P/JHUNiMNT9fYg59SqevchRooBvZtamHUo
	 3EI10xXbxDN5qA0L7mVaDWobPec/+pLBo8jCiDl3p0r6AHd/X1BPbUWxFbFObt1FWYuNv
	 Z1kaD7khrvIyDtDtGTQrJ6ItgPu0tvJaj5wRPoyFtxjhadtYwZkfi2uFSNtW4laRz5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VZeYknPT;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F9EB606A327
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 14:03:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F9EB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VZeYknPT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797256982;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9kKPxwb6umjAQYE3xBv1MhRGVGFr/cGYlk2+LXqiFRY=;
	b=VZeYknPTI8f8hKSxGFxvk3aUYwKk6jxr5az00h7EbPO8QhWOLhT5+fU/qwCFgwjCDggHjO
	WbtIEiCUPM/zOq326abcZBLif/dTBtfpyoFD8fRFeVxGogvaCCBwtQKOTKHdk6XweJY+yd
	SPtTAibaj9MDQ77rXuUH/3b0tW4Iq0g=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-325-M8-0cyQHMBqrZkos6DGtJQ-1; Mon, 14 Dec 2026 14:03:00 +0000
X-MC-Unique: M8-0cyQHMBqrZkos6DGtJQ-1
X-Mimecast-MFC-AGG-ID: M8-0cyQHMBqrZkos6DGtJQ_1797256979
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4a68703d177so1980576f8f.2
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 06:03:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256979; x=1797861779;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9kKPxwb6umjAQYE3xBv1MhRGVGFr/cGYlk2+LXqiFRY=;
        b=lz/yzWV+LEktFKvgwdrkGDKccxbyF8fkuJtUs2YHRwp64jsg1+RFXe3aw15eDYpsvw
         BMfb2erVXLcbFDRvws5Y8qACLwFNa+MA6ms2FrLjMLbu1g0nA2UaRv30hRQUnST/AoAv
         D9hjaeATxQGzdeHuEZvfKixKOVrQ9mKKGVWOaYqIjPde76C/mOea4vAdXj4bxZ2x6CBj
         VHtQmvFjt4nlnUjujmtphmIloZ3pfhZIX17TTG032eUAIlebeUu+z2RrNKJFtO/9HSxZ
         yccccsp6djHL6Uy3mCVa7zHDX3kVo61SQvE9ex3Ra2fPEuV4Vp+b7T+l8ssyW4I3F14V
         XQoQ==
X-Forwarded-Encrypted: i=1; AL+hErEOsjNJomIdXGG0qs8m/K6N3hIxt8dESChK9y3yznAcSlzeESkXEgck1iRYijRaV44UUv4jFFYR8O/U/V+8lA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGHwjvS5LiqJJbi1WHPha4xkpshyu+lyq+LGikhQCwTWWGxWTzg
	SipNObAZxshQDpvQef77CCq44ns6Q+tfS/IMhkaV4Nv2CKoLqEiwP6RZtOICxR/mdnQaxgzGhtA
	lMJ3frCvio2RXsOzVfcMP7G6e8ld5b5lGTLxKBxRYcuxjMmEIg1Qq3NVHF2Zfgqg5jGVe
X-Gm-Gg: AZFdTZe6J+gK0eWiTiCtVGrtdhWzlBQs/6yr8B6i9xBfXXao41HQv+ytkQ99cVfJK9l
	kKSGu8zQZyN2ewOaw0tXqyJj34bCzRzuUX5n2JpI5D11Otnnx0+lqeOH45eRjcCacDXxOt/il1g
	XLUHmIKbMZyPM/NYBhoCp+kgiIymbUqEjKXRvJqtK8AI5/+nnVfXmBz4Z7e8A4mraIBiEG51Bbj
	07iqRbv/0a0kPReiNgLV43BGx0eTXn9x6NqDIx39fO1B9o3w0ofKdyLkHKh6eQMu5oMhkmv2d+W
	Fkw7gPz+JiqoT8bARDo7PpfYc8Fq4YNbWmIW/3cG8/hN3JD010IjdhLChrb/Yhx+0QFQG1pDRgN
	eDx3lBooxCR4FxNnzsz4dqVdDMPFio+Q0P0Zziu8Msg==
X-Received: by 2002:a05:6000:2dc9:b0:48f:bf71:2ad9 with SMTP id ffacd0b85a97d-4e4e7fa8218mr12091517f8f.41.1797256979074;
        Mon, 14 Dec 2026 06:02:59 -0800 (PST)
X-Received: by 2002:a05:6000:2dc9:b0:48f:bf71:2ad9 with SMTP id ffacd0b85a97d-4e4e7fa8218mr12091393f8f.41.1797256977972;
        Mon, 14 Dec 2026 06:02:57 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a1528b3sm10698111f8f.4.2026.12.14.06.02.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:02:57 -0800 (PST)
Date: Mon, 14 Dec 2026 09:02:54 -0500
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
Subject: [PATCH v12 04/11] mm: add PG_zeroed page flag and buddy merge
 tracking
Message-ID: <745dfb0ebae9f8dbb5863e9a6353f708589902a8.1797256779.git.mst@redhat.com>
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
X-Mimecast-MFC-PROC-ID: D4mCHk04xY05lpTsPYOZhebiky3wV45u5x2gYf8xR8E_1797256979
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Add PG_zeroed (aliased to PG_private_2) to track pages whose contents
are known to be zero.  Propagate it through buddy merges and splits.
Upon folio allocation, PG_zeroed is cleared and its value is transferred
to BIT(2) in lru.next.

This bit, in turn, is tested by the new folio_init_user(). If clear, the
helper zero-initializes the folio. If set, it skips clearing the
contents.

Clear the aliased flag on free so filesystem state cannot be mistaken
for zeroed contents.

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Assisted-by: LLM
---
 include/linux/highmem.h    | 23 +++++++++++++++++++++++
 include/linux/mm.h         | 29 +++++++++++++++++++++++++----
 include/linux/page-flags.h | 15 ++++++++++++++-
 mm/page_alloc.c            | 38 ++++++++++++++++++++++++++++++++------
 4 files changed, 94 insertions(+), 11 deletions(-)

diff --git a/include/linux/highmem.h b/include/linux/highmem.h
index d7aac9de1c8a4..030917cad9b4b 100644
--- a/include/linux/highmem.h
+++ b/include/linux/highmem.h
@@ -303,6 +303,29 @@ static inline void clear_user_highpages(struct page *page, unsigned long vaddr,
 #endif
 }
 
+#if defined(CONFIG_TRANSPARENT_HUGEPAGE) || defined(CONFIG_HUGETLBFS)
+/**
+ * folio_init_user - Initialize a freshly allocated folio for userspace.
+ * @folio: The folio freshly allocated from the buddy allocator.
+ * @addr_hint: The address accessed by the user or the base address.
+ *
+ * The caller must not have written to the folio or repurposed folio->lru
+ * since allocation: the pre-zeroed marker is only valid until then.
+ * Preserve known-zero contents, but initialize KMSAN metadata that the
+ * allocator may have poisoned. Otherwise, clear the folio if required.
+ */
+static inline void folio_init_user(struct folio *folio, unsigned long addr_hint)
+{
+	if (folio_is_zeroed(folio)) {
+		kmsan_unpoison_memory(folio_address(folio), folio_size(folio));
+		return;
+	}
+
+	if (user_alloc_needs_zeroing())
+		folio_zero_user(folio, addr_hint);
+}
+#endif /* CONFIG_TRANSPARENT_HUGEPAGE || CONFIG_HUGETLBFS */
+
 #ifndef vma_alloc_zeroed_movable_folio
 /**
  * vma_alloc_zeroed_movable_folio - Allocate a zeroed page for a VMA.
diff --git a/include/linux/mm.h b/include/linux/mm.h
index 9f167950926a1..18f51eedb5b47 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -3321,6 +3321,26 @@ static inline void clear_page_pfmemalloc(struct page *page)
 	page->lru.next = NULL;
 }
 
+static inline bool page_is_zeroed(const struct page *page)
+{
+	return (uintptr_t)page->lru.next & BIT(2);
+}
+
+static inline bool folio_is_zeroed(const struct folio *folio)
+{
+	return (uintptr_t)folio->lru.next & BIT(2);
+}
+
+static inline void set_page_zeroed(struct page *page)
+{
+	page->lru.next = (void *)((uintptr_t)page->lru.next | BIT(2));
+}
+
+static inline void clear_page_zeroed(struct page *page)
+{
+	page->lru.next = (void *)((uintptr_t)page->lru.next & ~BIT(2));
+}
+
 /*
  * Can be called by the pagefault handler when it gets a VM_FAULT_OOM.
  */
@@ -5689,11 +5709,12 @@ int arch_lock_shadow_stack_status(struct task_struct *t, unsigned long status);
 
 /* Mask used for checking in page_pool_page_is_pp() below. page->pp_magic is
  * OR'ed with PP_SIGNATURE after the allocation in order to preserve bit 0 for
- * the head page of compound page and bit 1 for pfmemalloc page, as well as the
- * bits used for the DMA index. page_is_pfmemalloc() is checked in
- * __page_pool_put_page() to avoid recycling the pfmemalloc page.
+ * the head page of compound page, bit 1 for pfmemalloc page, and bit 2 for
+ * zeroed page, as well as the bits used for the DMA index.
+ * page_is_pfmemalloc() is checked in __page_pool_put_page() to avoid
+ * recycling the pfmemalloc page.
  */
-#define PP_MAGIC_MASK ~(PP_DMA_INDEX_MASK | 0x3UL)
+#define PP_MAGIC_MASK ~(PP_DMA_INDEX_MASK | 0x7UL)
 
 #ifdef CONFIG_PAGE_POOL
 static inline bool page_pool_page_is_pp(const struct page *page)
diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
index b0ddc652e76cc..39cd5911a2188 100644
--- a/include/linux/page-flags.h
+++ b/include/linux/page-flags.h
@@ -153,6 +153,9 @@ enum pageflags {
 	 */
 	PG_fscache = PG_private_2,	/* page backed by cache */
 
+	/* Page contents are known to be zero (host-zeroed or balloon) */
+	PG_zeroed = PG_private_2,
+
 	/* XEN */
 	/* Pinned in Xen as a read-only pagetable page. */
 	PG_pinned = PG_owner_priv_1,
@@ -686,6 +689,16 @@ FOLIO_FLAG_FALSE(idle)
  */
 __PAGEFLAG(Reported, reported, PF_NO_COMPOUND)
 
+/*
+ * PageZeroed() tracks pages whose contents are known to be zero.
+ * Set on free-list pages by the balloon driver or page reporting.
+ * The allocator uses this to skip redundant zeroing.
+ */
+__PAGEFLAG(Zeroed, zeroed, PF_HEAD)
+SETPAGEFLAG(Zeroed, zeroed, PF_NO_COMPOUND)
+CLEARPAGEFLAG(Zeroed, zeroed, PF_NO_COMPOUND)
+#define __PG_ZEROED (1UL << PG_zeroed)
+
 #ifdef CONFIG_MEMORY_HOTPLUG
 PAGEFLAG(VmemmapSelfHosted, vmemmap_self_hosted, PF_ANY)
 #else
@@ -1189,7 +1202,7 @@ static __always_inline void __ClearPageAnonExclusive(struct page *page)
  * alloc-free cycle to prevent from reusing the page.
  */
 #define PAGE_FLAGS_CHECK_AT_PREP	\
-	((PAGEFLAGS_MASK & ~__PG_HWPOISON) | LRU_GEN_MASK | LRU_REFS_MASK)
+	((PAGEFLAGS_MASK & ~(__PG_HWPOISON | __PG_ZEROED)) | LRU_GEN_MASK | LRU_REFS_MASK)
 
 /*
  * Flags stored in the second page of a compound page.  They may overlap
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index a8cac5e01066c..681aa8d2939e9 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -987,10 +987,21 @@ static inline void __free_one_page(struct page *page,
 			change_pageblock_range(buddy, order, migratetype);
 		}
 
-		combined_pfn = buddy_pfn & pfn;
-		page = page + (combined_pfn - pfn);
-		pfn = combined_pfn;
-		order++;
+		{
+			bool page_zeroed = PageZeroed(page);
+			bool buddy_zeroed = PageZeroed(buddy);
+
+			__ClearPageZeroed(page);
+			__ClearPageZeroed(buddy);
+
+			combined_pfn = buddy_pfn & pfn;
+			page = page + (combined_pfn - pfn);
+			pfn = combined_pfn;
+			order++;
+
+			if (page_zeroed && buddy_zeroed)
+				__SetPageZeroed(page);
+		}
 	}
 
 done_merging:
@@ -1379,7 +1390,7 @@ static __always_inline bool __free_pages_prepare(struct page *page,
 					continue;
 				}
 			}
-			tail_page->flags.f &= ~PAGE_FLAGS_CHECK_AT_PREP;
+			tail_page->flags.f &= ~(PAGE_FLAGS_CHECK_AT_PREP | __PG_ZEROED);
 		}
 	}
 	if (folio_test_anon(folio)) {
@@ -1398,7 +1409,8 @@ static __always_inline bool __free_pages_prepare(struct page *page,
 	}
 
 	page_cpupid_reset_last(page);
-	page->flags.f &= ~PAGE_FLAGS_CHECK_AT_PREP;
+	/* Clear the aliased PG_private_2 bit when freeing allocated pages. */
+	page->flags.f &= ~(PAGE_FLAGS_CHECK_AT_PREP | __PG_ZEROED);
 	page->private = 0;
 	reset_page_owner(page, order);
 	page_table_check_free(page, order);
@@ -1508,6 +1520,7 @@ static void split_large_buddy(struct zone *zone, struct page *page,
 			      unsigned long pfn, int order, fpi_t fpi)
 {
 	unsigned long end = pfn + (1 << order);
+	bool zeroed = PageZeroed(page);
 
 	VM_WARN_ON_ONCE(!IS_ALIGNED(pfn, 1 << order));
 	/* Caller removed page from freelist, buddy info cleared! */
@@ -1519,6 +1532,8 @@ static void split_large_buddy(struct zone *zone, struct page *page,
 	do {
 		int mt = get_pfnblock_migratetype(page, pfn);
 
+		if (zeroed)
+			__SetPageZeroed(page);
 		__free_one_page(page, pfn, zone, order, mt, fpi);
 		pfn += 1 << order;
 		if (pfn == end)
@@ -1701,6 +1716,7 @@ static inline unsigned int expand(struct zone *zone, struct page *page, int low,
 {
 	unsigned int size = 1 << high;
 	unsigned int nr_added = 0;
+	bool zeroed = PageZeroed(page);
 
 	while (high > low) {
 		high--;
@@ -1718,6 +1734,8 @@ static inline unsigned int expand(struct zone *zone, struct page *page, int low,
 
 		__add_to_free_list(&page[size], zone, high, migratetype, false);
 		set_buddy_order(&page[size], high);
+		if (zeroed)
+			__SetPageZeroed(&page[size]);
 		nr_added += size;
 	}
 
@@ -1876,6 +1894,13 @@ static void prep_new_page(struct page *page, unsigned int order, gfp_t gfp_flags
 		set_page_pfmemalloc(page);
 	else
 		clear_page_pfmemalloc(page);
+
+	if (PageZeroed(page)) {
+		__ClearPageZeroed(page);
+		set_page_zeroed(page);
+	} else {
+		clear_page_zeroed(page);
+	}
 }
 
 /*
@@ -3140,6 +3165,7 @@ int __isolate_free_page(struct page *page, unsigned int order)
 	}
 
 	del_page_from_free_list(page, zone, order, mt);
+	__ClearPageZeroed(page);
 
 	/*
 	 * Set the pageblock if the isolated page is at least half of a
-- 
MST

