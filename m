Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502786;
	b=RvqaOQn0ObS0WzjpEjY8pJGhsHmGwRdjrndZj4qDgxj3FhFSREsRXATQqGa29Y10C5qH
	 U87gODE3L/PwRX1hJp57m07Sc2lwwVXobQ08Ky/wlbykUgYW4lxgot1J64X9a4T7qj4sa
	 y2WhKgq3C0JzzsvrhqBn2ReeXsB8SjBlqcjrf2Aqvhc15VvRmYYjzx5x0e0wMqDLkrcW6
	 2HOckRla5kpNcZIwHlES5B4HUVBQkD40xzj0EIlq/tCkVP8YRqMixB2dEM3ilT12qwcUa
	 1WK+VhVprAdcbr8KjL4hPeMnhVaOzWeNtwCH/TD+CtoXc36F2JrhMBSyJsaoGDX9Q1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502786;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rNjkiVxC+dI89sinwGpYNsVMLMwZ0oefs0fCX9db50k=;
	b=QcoQAyQIUlODFaxkYY8AnUdh6K5KuJt+rTVOOtMMtjgVYS3r4fNQbSmMUywzZzsS4Pfr
	 J+81ir58SGAeVUo3Dp7FeXSGtRw1xiTDCiE7gr8lC4nNKpqTIiqpziGHXgBEooF5/8EOZ
	 277PH0r3a/eVs1e5oz2xxzEl5FCssh031+s6c69ZYn/brXIJJ/SiHaLNDkpaY3c9sZOiN
	 kOg/NpYH5bD9kr6Oew1VOuHdkJA2qMijxsWAa5fQNgDBiaB8yGlu/4btSsj5VVvmjImy0
	 VvQgz/kOogc2bB1Odhg0noLuHqbkzgFehFSqvP8dIGOEvdsciiUfFqNj8ajTmZbRn5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KiJ0zzXY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 577B9606A32C;
	Thu, 17 Dec 2026 10:19:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KiJ0zzXY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42BB91F00936;
	Thu, 17 Dec 2026 10:19:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502786;
	bh=rNjkiVxC+dI89sinwGpYNsVMLMwZ0oefs0fCX9db50k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KiJ0zzXYgBM+T9bryH2Ts6KPs++s7Kk2UqmhdiKUqFHwEv3uLMilxjp56kp5j5sWA
	 UID/cdkKR6ULnVDA7xKIfX+gm+Hir/rg5T5H2OsKAKScAJA6f6M8KsFUrtNYSTbuHU
	 pkOXVVa4n49z+u9Qee9ZqXUAeGxC+Zneza8Xdq1lSErISe+Rz5Ja0fs/DWBjX36V5L
	 TL2ZpfkQccVwTGKeZ+iQ+ZbGWxq7/SrtYY0+Qx1LARZdqc6FTPaD2s/zv6WH5ynGpu
	 +XksyCVblLsNEz0gC8NTaACLlS/GAtyqMSBBnmeZUMbE8om9P5siIvi/OaoALpRvTh
	 E9iYUaP+da8kQ==
Message-ID: <sashiko-outbox-274978@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 06/40] nitro_enclaves: Add NE_ALLOC_MEMORY ioctl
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
In-Reply-To: <7814c212530ca37e35232f57cbcebf692f1060d1.1797067767.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <7814c212530ca37e35232f57cbcebf692f1060d1.1797067767.git.graf@amazon.com>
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
Date: Thu, 17 Dec 2026 10:19:44 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] nitro_enclaves: build failure from undefined
  PROCESS_PAGES_NON_PREEMPT_BATCH
- [High] nitro_enclaves: ne_alloc_memory_ioctl() resets CMA chunk size
  every iteration
- [High] nitro_enclaves: unbounded CMA run size causes non-preemptible
  alloc/free
- [Medium] nitro_enclaves: missing FMODE_ATOMIC_POS in
  ne_contig_create_file()
- [Medium] nitro_enclaves: ne_enclave_ioctl() holds ne_devs.lock during
  CMA alloc/zero
- [Medium] nitro_enclaves: global ne_contig_search_mutex serializes
  across NUMA nodes
- [Low] nitro_enclaves: ne_alloc_memory_ioctl() omits GFP_KERNEL_ACCOUNT
- [Low] nitro_enclaves: NE_ALLOC_MEMORY UAPI doc contradicts ENODEV and
  EINTR returns
--

commit 908c51ed7505a474dea7372a3ad12f0bb0fd5cf9
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Add NE_ALLOC_MEMORY ioctl

This commit adds the NE_ALLOC_MEMORY ioctl to allocate physically contiguous
enclave memory from a host NUMA node's CMA area, exposed as a writable
anonymous file descriptor charged against RLIMIT_MEMLOCK.

> diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nit=
ro_enclaves/ne_misc_dev.c
> index 7ab89f36dd024..7ec6ce2d72f53 100644
> --- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c

[ ... ]

> @@ -2167,6 +2204,22 @@ static long ne_enclave_do_ioctl(struct file *file,=
 unsigned int cmd, unsigned lo
>  		return 0;
>  	}
> =20
> +	case NE_EA_IOCTL(NE_ALLOC_MEMORY): {
> +		struct ne_alloc_memory_args __user *uargs =3D (void __user *)arg;
> +		unsigned int usize =3D _IOC_SIZE(cmd);
> +		struct ne_alloc_memory_args args;
> +		int rc;
> +
> +		if (usize < offsetofend(struct ne_alloc_memory_args, flags))
> +			return -EINVAL;
> +
> +		rc =3D copy_struct_from_user(&args, sizeof(args), uargs, usize);
> +		if (rc)
> +			return rc;
> +
> +		return ne_alloc_memory_ioctl(ne_enclave, &args);
> +	}

[Severity: Medium]
Should ne_alloc_memory_ioctl() run without holding ne_devs.lock across the
CMA search and page zeroing?

ne_enclave_ioctl() holds ne_devs.lock for reading across the entire
ne_enclave_do_ioctl() call, even though ne_alloc_memory_ioctl() drops
enclave_info_mutex before the search and touches no enclave or device state
afterwards.  While a large allocation searches or zeroes for minutes, an
uninterruptible down_write(&ne_devs.lock) in ne_pci_remove() or
ne_pci_shutdown() will block, risking hung-task warnings and stalling all
other ne_devs.lock readers via rwsem writer fairness.

[ ... ]

> +/*
> + * Free every run of an allocation. A 512 GiB allocation made of 2 MiB r=
uns is a
> + * quarter of a million entries and cma_release() does not reschedule, s=
o this
> + * walk needs a preemption point of its own. It runs from ->release, whi=
ch can
> + * land on a workqueue.
> + */
> +static void ne_contig_free_allocs(struct ne_contig_mem *mem)
> +{
> +	unsigned int i;
> +
> +	for (i =3D 0; i < mem->nr_allocs; i++) {
> +		cond_resched();
> +
> +		ne_contig_free_alloc(&mem->allocs[i]);
> +	}

[Severity: High]
Can a single huge CMA run trigger soft lockups or RCU stalls during
allocation or release on non-preemptible kernels?

ne_alloc_memory_ioctl() does not cap the chunk size passed to cma_alloc(),
so a large request can produce a single run of tens or hundreds of GiB.
ne_contig_free_allocs() only calls cond_resched() between runs, while
cma_release() -> __cma_release_frozen() -> __free_contig_range_common()
loops over every page calling page_ref_freeze() and free_pages_prepare()
(including zeroing under init_on_free=3D1) with no cond_resched().
cma_alloc() similarly walks all pages in split_free_frozen_pages() and
set_pages_refcounted() without rescheduling.

Capping the maximum single-run chunk size in ne_alloc_memory_ioctl() would
bound the unpreempted work in both cma_alloc() and cma_release().

[ ... ]

> +/*
> + * NE_ALLOC_MEMORY searches the CMA areas for all of its runs under this=
 lock,
> + * so one request claims everything it needs before the next one searche=
s.
> + * Without it, two requests that do not both fit split the free space be=
tween
> + * them and both fail.
> + */
> +static DEFINE_MUTEX(ne_contig_search_mutex);

[Severity: Medium]
Should ne_contig_search_mutex be per NUMA node instead of driver-global?

With CONFIG_DMA_NUMA_CMA, dma_get_numa_cma_area() returns a distinct CMA
area per node, so allocations targeting different nodes cannot split each
other's free space.  A single global mutex serializes CMA searches and
failed-search rollbacks across unrelated nodes, degrading parallel enclave
startup on multi-socket hosts.

[ ... ]

> +static unsigned long ne_zero_span_pages(void)
> +{
> +	if (preempt_model_preemptible())
> +		return NE_ZERO_SPAN_PAGES;
> +
> +	return min_t(unsigned long, NE_ZERO_SPAN_PAGES,
> +		     PROCESS_PAGES_NON_PREEMPT_BATCH);
> +}

[Severity: High]
Does this fail to build because PROCESS_PAGES_NON_PREEMPT_BATCH no longer
exists in the tree?

PROCESS_PAGES_NON_PREEMPT_BATCH is not defined anywhere in the repository,
breaking compilation of ne_misc_dev.c whenever CONFIG_NITRO_ENCLAVES is
enabled.  clear_contig_highpages() in mm/memory.c now clears one page at a
time with cond_resched() on non-preemptible kernels.

[ ... ]

> +	file->f_mode |=3D FMODE_PREAD | FMODE_PWRITE;
> +	file->f_flags |=3D O_LARGEFILE;

[Severity: Medium]
Should FMODE_ATOMIC_POS also be set in file->f_mode here?

anon_inode_create_getfile() does not set FMODE_ATOMIC_POS, so
file_needs_f_pos_lock() returns false and fdget_pos() skips acquiring
file->f_pos_lock for write(), writev(), and lseek().  Concurrent write()
calls on a shared descriptor then race on file->f_pos, causing overlapping
writes into the enclave buffer, lost offset updates, and races against
lseek(SEEK_CUR) (which only takes file->f_lock in
generic_file_llseek_size()).

[ ... ]

> +	mem->allocs =3D kvmalloc_array(args->size / NE_MIN_MEM_REGION_SIZE,
> +				     sizeof(*mem->allocs),
> +				     GFP_KERNEL | __GFP_NOWARN);

[Severity: Low]
Should this allocation use GFP_KERNEL_ACCOUNT | __GFP_NOWARN to match
ne_set_user_memory_region_ioctl()?

mem->allocs is sized from userspace args->size (up to 8 MiB for a 512 GiB
request) and retained for the lifetime of the file descriptor, so omitting
GFP_KERNEL_ACCOUNT leaves it uncharged against the caller's memory cgroup.

[ ... ]

> +	remaining =3D args->size;
> +	while (remaining) {
> +		struct ne_contig_alloc *alloc;
> +		struct cma *cma =3D NULL;
> +		struct page *page =3D NULL;
> +		unsigned long chunk;
> +
> +		for (chunk =3D remaining; chunk >=3D NE_MIN_MEM_REGION_SIZE;
> +		     chunk >>=3D 1) {
> +			if (fatal_signal_pending(current)) {
> +				rc =3D -EINTR;
> +				goto err_unlock;
> +			}
> +
> +			chunk =3D rounddown_pow_of_two(chunk);
> +			page =3D ne_alloc_contig_node(chunk >> PAGE_SHIFT,
> +						    args->nid, &cma);
> +			if (page)
> +				break;
> +		}

[Severity: High]
Can resetting chunk to remaining on every outer iteration cause quadratic
CMA search overhead on a fragmented CMA area?

Once a larger power-of-two cma_alloc() has failed, restarting the inner
loop from remaining retries every failed larger size on every subsequent
run.  Each failed cma_alloc() where count <=3D cma->available_count scans t=
he
CMA bitmap (one bit per 4 KiB page for dma_pernuma_cma_reserve()) under
spin_lock_irq(&cma->lock) and can repeatedly trigger
alloc_contig_frozen_range() isolation, drain_all_pages(), and page
migration while holding ne_contig_search_mutex.

Tracking the last successful chunk size and starting each iteration at
min(remaining, max_chunk) avoids retrying sizes that already failed.

> diff --git a/include/uapi/linux/nitro_enclaves.h b/include/uapi/linux/nit=
ro_enclaves.h
> index e266b8a611c92..317db972c0e37 100644
> --- a/include/uapi/linux/nitro_enclaves.h
> +++ b/include/uapi/linux/nitro_enclaves.h

[ ... ]

> + * * EINTR			- A fatal signal arrived while zeroing.
> + * * ENODEV			- The kernel has no contiguous allocator.
> + * * ENOMEM			- No contiguous run of the requested size is

[Severity: Low]
Are the documented descriptions of ENODEV and EINTR accurate here?

Kconfig unconditionally selects CMA and DMA_CMA, and a node without a CMA
area returns -ENOMEM in ne_alloc_memory_ioctl() rather than -ENODEV.
Instead, -ENODEV is returned by ne_enclave_ioctl() when the enclave is
detached because the NE PCI device went away.

-EINTR is also returned if a fatal signal arrives during the CMA search
loop or while waiting on ne_devs.lock, enclave_info_mutex, or
ne_contig_search_mutex, not only while zeroing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D6
