Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502789;
	b=yr/00Ep7anuifeC7ONEokP6GkBJswR4Sx97rsiK15+xMir1Q8zJduAJMO3PKL6EN1fVz
	 lmXvfIbmPaQpZroW4QMZEVN4TKBzA5VRlskoauN1IXBlAPy9/B9XMZ2o7ob71lbmaSR4a
	 RDv4WxriioLt/ztE2RjQaszPt9Fg9UBtd2e1fxnrY632+Fu5uy5rNim7FhbXfBLckenRL
	 5gw/wSB2n05/zbiPP8FhppicPXWhEQq4GXxdlGIT46tALvfojSIlcgbNiEC4gwKBEEgvX
	 kWyULi/J0xVB2zowr4r4Ga0mHCwHl4OemrRRu+FiVehn3uGHINLxnBmZbvhPx7oz5jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502789;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HBU+mtcNOWJdYLGlVr7GpkLM5n+dnL6WX28jsA5F0NA=;
	b=FnZjSLb5FOq7vbcpJkWMg0Zi8ccyKcXZxnwi1yxV8FBlDWkqMBBSThQLSYXVEnNV6tLl
	 VtSKZeVpc6ysThteJa2qC2o4deLCmvJSdyvnn4dovnxBwr9zkz11rkgP3JKWUuXR6Ripu
	 DgmXhniedAgFIxf1eiuK4S60b4zvL1NmAFkgZNs4Q7NFSYKvHposMKsOcgF6DFCXsOS5b
	 IswyiAsf67HeMANS4ACnyDEg36XE0kignqyGkomIoODJbIDZDBBlgw9IsQ2AAn5Uf/sSI
	 7GDRmGjchrlEYe09Ah7Si1M2mi1omQk8AHgnJjucpjBqglVpRVCeIT1K7d/kc4XTkvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dHalDK0h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 999FC606A697;
	Thu, 17 Dec 2026 10:19:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dHalDK0h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EC1E1F00936;
	Thu, 17 Dec 2026 10:19:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502789;
	bh=HBU+mtcNOWJdYLGlVr7GpkLM5n+dnL6WX28jsA5F0NA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dHalDK0hKYspl/8TYC0SMHP0y5GjbITtHRohBGzgInRsDrusfzY9rbQCg5ygpLYLr
	 Gt3WzQJMdZ3O9nMmm+JNFwQS53oE5iOjGF3MYytLJPvcVU58Q+QH7eoSF06iQFZCc0
	 k0CRwuX+4gwEAEZ69d0JTv6dIvX70OIP/02ckWsVP02aPng3HrzPrOtjtaQpQ2jzWo
	 Pk7+RPNbHVifxAzW/yPWug9Ha/HkWD6CsNADFfO5d0Zi3AhtFiNFyablP6qbZ0zJKZ
	 WpWh6H7v0LHMouawhpKxhvIHRMHSeaOw2XWOwFRFV7KFb1jv83M3oK0YiiDUWH5j+j
	 kSiuTKdOSHTLg==
Message-ID: <sashiko-outbox-274980@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 08/40] nitro_enclaves: Add NE_ADD_MEMORY_REGION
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
In-Reply-To: <8ccef6a5623092198c5137b7d82f401f2180879f.1797067767.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <8ccef6a5623092198c5137b7d82f401f2180879f.1797067767.git.graf@amazon.com>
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
Date: Thu, 17 Dec 2026 10:19:47 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] nitro_enclaves: uncapped GFP_KERNEL array in
  ne_add_memory_region_ioctl()
- [Medium] nitro_enclaves: missing FMODE_ATOMIC_POS in
  ne_contig_create_file()
- [Medium] nitro_enclaves: unaccounted bounce buffer in
  ne_contig_write_iter()
- [Medium] nitro_enclaves: dropped non-highmem fast path in
  ne_write_span()
- [Medium] nitro_enclaves: per-write 256 KiB kvmalloc churn in
  ne_contig_write_iter()
- [Low] nitro_enclaves: mix cleanup.h and gotos in
  ne_add_memory_region_ioctl()
- [Low] nitro_enclaves: signed %lld for u64 in
  ne_add_memory_region_ioctl()
--

commit f320dedbaf47fb563c0fb2995054b3410b90661b
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Add NE_ADD_MEMORY_REGION

This commit adds the NE_ADD_MEMORY_REGION ioctl to donate a private
NE_ALLOC_MEMORY allocation to an enclave and updates ne_contig_write_iter()
to copy user data through a bounce buffer while serializing writes against
donation with mem->lock.

> diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nit=
ro_enclaves/ne_misc_dev.c
> index fa4ab67a8d10e..3aa63c09434ed 100644
> --- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c

[ ... ]

> @@ -3191,49 +3255,40 @@ static int ne_contig_mmap_prepare(struct vm_area_=
desc *desc)
>  static int ne_write_span(void *arg, struct page *page, u64 off, u64 len)
>  {
>  	struct ne_write_ctx *ctx =3D arg;
> -	size_t n =3D 0;
> +	u64 n =3D 0;
> =20
> -	if (!IS_ENABLED(CONFIG_HIGHMEM)) {
> -		n =3D copy_from_iter(page_address(page) + off, len, ctx->iter);
> -	} else {
> -		while (n < len) {
> -			u64 pos =3D off + n;
> -			size_t this;
> -
> -			this =3D min_t(size_t, len - n,
> -				     PAGE_SIZE - (pos & ~PAGE_MASK));
> -			this =3D copy_page_from_iter(page + (pos >> PAGE_SHIFT),
> -						   pos & ~PAGE_MASK, this,
> -						   ctx->iter);
> -			if (!this)
> -				break;
> +	while (n < len) {
> +		u64 pos =3D off + n;
> +		size_t this =3D min_t(size_t, len - n, PAGE_SIZE - (pos & ~PAGE_MASK));
> =20
> -			n +=3D this;
> -		}
> -	}
> +		memcpy_to_page(page + (pos >> PAGE_SHIFT), pos & ~PAGE_MASK,
> +			       ctx->src, this);
> =20
> -	ctx->copied +=3D n;
> +		ctx->src +=3D this;
> +		n +=3D this;
> +	}
> =20
> -	return n < len ? -EFAULT : 0;
> +	return 0;
>  }

[Severity: Medium]
Why drop the !IS_ENABLED(CONFIG_HIGHMEM) fast path here?  On 64-bit x86 and
arm64 hosts where CONFIG_HIGHMEM is disabled, this splits every contiguous
CMA span into 4 KiB memcpy_to_page() calls while holding mem->lock.

memcpy_to_page() also invokes flush_dcache_page() on every page, which on
arm64 is an out-of-line exported call touching folio flags.  Keeping the
!IS_ENABLED(CONFIG_HIGHMEM) branch with a single memcpy() into
page_address(page) + off avoids that overhead on 64-bit hosts.

[ ... ]

> @@ -3265,13 +3332,61 @@ static ssize_t ne_contig_write_iter(struct kiocb =
*iocb, struct iov_iter *from)
>  	if (pos >=3D mem->size || count > mem->size - pos)
>  		return -EFBIG;
> =20
> -	rc =3D ne_walk_allocs(mem, pos, count, NE_WRITE_SPAN_PAGES, ne_write_sp=
an,
> -			    &ctx);
> +	bounce =3D kvmalloc(min(count, NE_WRITE_CHUNK_SIZE), GFP_KERNEL);
> +	if (!bounce)
> +		return -ENOMEM;
> +
> +	while (done < count) {
> +		size_t this =3D min(count - done, NE_WRITE_CHUNK_SIZE);
> +		struct ne_write_ctx ctx =3D { .src =3D bounce };
> +		size_t got, copied;
> +
> +		got =3D copy_from_iter(bounce, this, from);

[Severity: Medium]
Should this bounce buffer be allocated with GFP_KERNEL_ACCOUNT?
/dev/nitro_enclaves is mode 0660, so a non-root user with access can stall
concurrent write() threads in copy_from_iter() (for example via userfaultfd
or FUSE) and pin 256 KiB of unaccounted kernel memory per thread outside
memcg limits, even on an already-donated descriptor.

[ ... ]

> +		rc =3D mutex_lock_killable(&mem->lock);
> +		if (!rc) {
> +			if (mem->donated)
> +				rc =3D -EPERM;
> +			else
> +				rc =3D ne_walk_allocs(mem, pos + done, got,
> +						    NE_WRITE_SPAN_PAGES,
> +						    ne_write_span, &ctx);
> +
> +			mutex_unlock(&mem->lock);
> +		}

[Severity: Medium]
Can concurrent write() calls on a shared or duplicated ne-mem descriptor
race on file->f_pos and overwrite each other?

ne_contig_create_file() sets FMODE_PREAD | FMODE_PWRITE without
FMODE_ATOMIC_POS, so file_needs_f_pos_lock() returns false and ksys_write()
reads and updates file->f_pos without holding f_pos_lock.  Because mem->lock
is only held per 256 KiB chunk, two concurrent write() calls can sample the
same starting offset, interleave chunks, corrupt the enclave image, and race
on file->f_pos updates.  Setting FMODE_ATOMIC_POS in ne_contig_create_file()
enables VFS f_pos_lock serialization.

[ ... ]

> +	kvfree(bounce);

[Severity: Medium]
Does allocating a 256 KiB bounce buffer with kvmalloc() on every write()
cause vmalloc fallback churn on fragmented hosts?

NE_WRITE_CHUNK_SIZE is an order-6 allocation, and kmalloc_gfp_adjust()
strips __GFP_DIRECT_RECLAIM for sizes above PAGE_SIZE, so fragmented parent
hosts fall back to vmalloc() and vfree(), triggering vmap lock contention
and periodic cross-CPU flush_tlb_kernel_range() shootdowns during image
writes.  A 256 KiB chunk also exceeds typical L1d cache size (32-64 KiB) so
copy_from_iter() evicts early lines before ne_write_span() reads them, and
re-entering ne_walk_allocs() per chunk repeats bsearch() over mem->allocs.
Capping the chunk to a low-order L1-sized kmalloc (such as 16-32 KiB) avoids
the vmalloc fallback and TLB shootdowns.

[ ... ]

> @@ -3596,11 +3714,195 @@ static int ne_alloc_memory_ioctl(struct ne_encla=
ve *ne_enclave,
> +	phys_contig_mem_regions.regions =3D kvzalloc_objs(*phys_contig_mem_regi=
ons.regions,
> +							mem->nr_allocs);
> +	if (!phys_contig_mem_regions.regions) {
> +		rc =3D -ENOMEM;
> +
> +		goto free_contig_region;
> +	}
> +
> +	for (i =3D 0; i < mem->nr_allocs; i++) {
> +		struct ne_contig_alloc *alloc =3D &mem->allocs[i];
> +
> +		rc =3D ne_merge_phys_contig_memory_regions(&phys_contig_mem_regions,
> +							 page_to_phys(alloc->page),
> +							 (u64)alloc->nr_pages << PAGE_SHIFT);
> +		if (rc < 0)
> +			goto free_regions;
> +	}
> +
> +	if ((ne_enclave->nr_mem_regions + phys_contig_mem_regions.num) >
> +	    ne_enclave->max_mem_regions) {

[Severity: Medium]
Should phys_contig_mem_regions.regions be bounded by the remaining region
slots and allocated with GFP_KERNEL_ACCOUNT | __GFP_NOWARN?

Unlike ne_set_user_memory_region_ioctl(), this allocates up to 4 MiB of
unaccounted GFP_KERNEL memory for the full mem->nr_allocs and merges every
run before checking max_mem_regions.  Repeated rejected calls on a large
fragmented allocation can repeatedly trigger multi-MiB unaccounted vmalloc
and vfree cycles while holding ne_devs.lock and enclave_info_mutex.

> +		dev_err_ratelimited(ne_misc_dev.this_device,
> +				    "Reached max memory regions %lld\n",
> +				    ne_enclave->max_mem_regions);

[Severity: Low]
ne_enclave->max_mem_regions is u64, so this should use %llu instead of %lld.

[ ... ]

> +	scoped_guard(mutex, &mem->lock)
> +		mem->donated =3D true;

[ ... ]

> +free_regions:
> +	kvfree(phys_contig_mem_regions.regions);
> +free_contig_region:
> +	kfree(ne_contig_region);
> +
> +	return rc;
> +}

[Severity: Low]
ne_add_memory_region_ioctl() mixes cleanup.h helpers (CLASS(fd, f) and
scoped_guard()) with goto-based error unwinding and three separate kvfree()
calls for phys_contig_mem_regions.regions.  Per Cleanup API conventions,
this new function should either convert ne_contig_region and
phys_contig_mem_regions.regions to __free() cleanup or use explicit
fdget()/fdput() and mutex_lock()/mutex_unlock() with goto throughout.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D8
