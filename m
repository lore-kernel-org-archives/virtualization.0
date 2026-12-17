Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502788;
	b=bKy67iMNntmm0bw7PMAqVtBluYDEJcz2qx7sc6/LvED0hELZZthpN8PXxMPSZgGUF8Pf
	 nHEbHpA8yZnVXGuOpuwAyu1htzS2JQvd8e+RpKAZ4CQtAw8mBsryLSKpCu+9yT6zO1sHF
	 JyhXDSofQmC2h2Nva1MjIVxC35Bv6aalZtVEvfPe0wFLlqh8I0o4lAVB7cggn2UvkvVo6
	 jNZIAbhYgZcQxbFiBpL31enp8NlJQkEzInqTAztjP2QJQHEL8yBSN7q9YCOwZRTFLwaVD
	 nbPDcmTk3dFdhGkh786mjZZRC9QLRGOPTf+hN/2ieoRTnIzericWv/jYjPJ1xJm875A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502788;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=onKP16IRQT4RURCBQ91QVMsynkXJMbkvHRsJDWdpzNs=;
	b=MEO48S5/22cUWT9bJ8ljfzgeJP12wZNgj0eAmc2mR7pkcQvhWS4+9Ikl0dqFpuLol8tK
	 +I6bLjaja+aOhsSs2DjhilCK8YAnG2u8DyJR6U1koiZRpYlNsWUnn9DFAc5HT28jdV22X
	 1X0D5wdT1xFmC1FUqrXGpNRAC3hJCyPdb2352dnjFv1h63QTkl7NE0MpnZ1B9WpAD72Fs
	 zRdfq3QxHcs56XTuab4TA6yv7qjM1NPiXtlSEL2xWG17H8rD7WcUX5UlXO7x4l7OZmJWe
	 SBCfeYT03NoNpFfa9LMcXqIzNB/e3rFxo8uxqL46d4wiWEWbn9BtTIPib9AdFOCcj1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KkUl3Ib+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37307606A32C;
	Thu, 17 Dec 2026 10:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KkUl3Ib+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD2731F01564;
	Thu, 17 Dec 2026 10:19:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502787;
	bh=onKP16IRQT4RURCBQ91QVMsynkXJMbkvHRsJDWdpzNs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KkUl3Ib+BL5Okn49KGzofr/CLZRwoRRFn1gXrUNutcl31+fcsrMLF9eDykubzML8+
	 cSM5IeIhPHVT1aQKuNcaMz03NhcYkWSA61iiub+zGtIGHqlrLV+i1P8hJPDqf1FC0u
	 Q2DMtnLpoRuYFlVMXxpaQW3YmCd3q4eEG0/UrYbtQ7nRkW9JAsWdqSy/1DAx7Hd//b
	 XHrcTuawRf+FqXacUYw1RE4lybzSeKXdCdfpJ8EGw9d0mp5WPtHhiikI9yf7IQFcHH
	 1ZujIxbUuGp8PFPBgtONklS14+dixiy5aDbBe4MV9Yc0s3VqNqg6ubz46OAa71sRUu
	 Iz0IWut5T0CtQ==
Message-ID: <sashiko-outbox-274979@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 07/40] nitro_enclaves: Add NE_MEMORY_SHARED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Graf" <graf@amazon.com>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Arnd
 Bergmann" <arnd@arndb.de>
Cc: "The AWS Nitro Enclaves Team" <aws-nitro-enclaves-devel@amazon.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Marek Szyprowski" <m.szyprowski@samsung.com>, "Robin
 Murphy" <robin.murphy@arm.com>, "Paolo Bonzini" <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, "Stefan Hajnoczi" <stefanha@redhat.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, diapop@amazon.com, mancio@amazon.com, mknaust@amazon.com, nh-open-source@amazon.com, kvm@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <61d9b2fc154e50e3ca3637d067ff6276992fe9cd.1797067767.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <61d9b2fc154e50e3ca3637d067ff6276992fe9cd.1797067767.git.graf@amazon.com>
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
Date: Thu, 17 Dec 2026 10:19:46 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] nitro_enclaves: 2 MiB CMA align breaks arm64 16K/64K PMD huge
  faults
- [Low] nitro_enclaves: unnecessary VMA_HUGEPAGE_BIT and outdated THP
  comment
- [Low] nitro_enclaves: PUD_ORDER huge faults defeated by 2 MiB VA and
  CMA align
--

commit d9adec8ef450690a93fe893b392b38b9475e36d3
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Add NE_MEMORY_SHARED

This commit adds the NE_MEMORY_SHARED flag to NE_ALLOC_MEMORY so
allocations can be mapped via mmap() with demand-faulted VM_PFNMAP
entries, including PMD and PUD huge faults.

> diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nit=
ro_enclaves/ne_misc_dev.c
> index 7ec6ce2d72f53..fa4ab67a8d10e 100644
> --- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c

[ ... ]

> @@ -2912,6 +2916,82 @@ static int ne_walk_allocs(struct ne_contig_mem *me=
m, u64 off, u64 len,

[ ... ]

> + * An entry of @order needs that much of one run behind it, at a matching
> + * physical alignment. A run is a power-of-two multiple of 2 MiB aligned=
 to at
> + * least 2 MiB, so a PMD sized entry fits inside one whenever the addres=
s it
> + * lands at is aligned too, and anything that does not fit falls back to=
 the
> + * next order down.

[ ... ]

> +	pfn =3D page_to_pfn(alloc->page) + ((off - alloc->off) >> PAGE_SHIFT);
> +	if (!IS_ALIGNED(pfn, len >> PAGE_SHIFT))
> +		return VM_FAULT_FALLBACK;

[Severity: Medium]
Can PMD huge faults silently fall back to base PTEs on arm64 kernels
with 16K or 64K pages?

On arm64, PMD_SIZE is 32 MiB with 16K pages and 512 MiB with 64K pages,
not 2 MiB as the comment assumes.  ne_alloc_contig_node() always passes
2 MiB alignment to cma_alloc(), so runs do not reliably land on a
PMD_SIZE boundary.

When a run is misaligned, IS_ALIGNED(pfn, len >> PAGE_SHIFT) fails at
every PMD-aligned address and demotes the whole run to order-0 PTEs,
multiplying faults, PTE allocations, and TLB misses.  Aligning runs of
PMD_SIZE or larger to PMD_SIZE would avoid the fallback.

[ ... ]

> +	if (IS_ENABLED(CONFIG_ARCH_SUPPORTS_PUD_PFNMAP) && order =3D=3D PUD_ORD=
ER)
> +		return vmf_insert_pfn_pud(vmf, pfn,
> +					  vmf->flags & FAULT_FLAG_WRITE);

[Severity: Low]
Can the PUD_ORDER path actually be used for normal mmap(NULL, ...)
mappings?

ne_contig_fops uses thp_get_unmapped_area(), which in mm/huge_memory.c
aligns the virtual address only to PMD_SIZE (2 MiB on x86_64), and
ne_alloc_contig_node() aligns CMA runs only to 2 MiB even for >=3D 1 GiB
chunks.

As a result, 1 GiB PUD faults almost always fail either the VMA bounds
check or the PFN alignment check and fall back to 2 MiB PMDs.

[ ... ]

> @@ -3048,6 +3128,69 @@ struct page *ne_alloc_contig(unsigned long nr_page=
s, int nid,

[ ... ]

> + * ne_contig_fault_order() populates the mapping as it is touched. The m=
apping
> + * asks for VM_HUGEPAGE because a fault on a VM_PFNMAP mapping without i=
t only
> + * reaches ->huge_fault where the transparent_hugepage policy is "always=
".

[ ... ]

> +	desc->vm_ops =3D &ne_contig_vm_ops;
> +	vma_desc_set_flags(desc, VMA_IO_BIT, VMA_PFNMAP_BIT, VMA_DONTEXPAND_BIT,
> +			   VMA_DONTDUMP_BIT, VMA_DONTCOPY_BIT, VMA_HUGEPAGE_BIT);

[Severity: Low]
Is VMA_HUGEPAGE_BIT needed here?

In mm/huge_memory.c, vma_file_bypass_thp_tuneables() already returns true
for VM_PFNMAP mappings with ->huge_fault, so huge faults run regardless
of the global transparent_hugepage policy.

Setting VMA_HUGEPAGE_BIT unconditionally advertises hg in smaps without
MADV_HUGEPAGE and causes vma_thp_disabled() to override
PR_THP_DISABLE_EXCEPT_ADVISED.  Dropping VMA_HUGEPAGE_BIT (or updating
the comment if that override is intended) would keep them consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D7
