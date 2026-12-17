Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525966;
	b=5NA8w6LxnI81JFYFCBUzKzAUbAtBymwz6EjjWz5LGFcdT+oYRoEheBW3Dzs4M+u6gi5/
	 7PYyMJdOwloZD7RBkSp1f+8sjTY77EjJPG5Mzr7TDvVGLdWvpicLxnk0gpMJkJqgTxs2t
	 7Z3IwOzPA2T0GnNj3NLR36KVD0R25eEWlErvqg98HQDji3G2IgOqA784uTPehe0zIJid4
	 uuDuq76yQrUEos0oRkK1mp9FWlWNmIAMZj6L91NK/X1Ff5xIor+HXRwvPhJGhlnL6PClx
	 MoTVTDZnio/9aZBN7hYaHPwTnMntyZpoB3vYZvUKQblm309f+t+eU0euq22/fGdSUsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525966;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GaIEPs5gpsgeL9FBAsOZ+W4V8tnwLHT+6zj/91E0jFw=;
	b=a2NN/Am7Vv3RtSDrlFe3defHNjYvDLJOyu20g5VPOkvMDVIDrlw2N2vBcAYv9jTuOy9+
	 Bc0yIPKThKXnGNGF0KbBToKxp6zxO7bUKg8pzDry8ZLUbxU24BgqD4+Q41PJp8tMI48ch
	 D8SOM+b19ijqdXyu72F8/ITTQnNdNiDwt8ky5P40q99P5PjwD2ovaCLQN8aCt9ZcLV6Va
	 PVa4gY3vDgZtD+aMIXJLvYrQwhFhHeppaCz+Su6FFVWXn7F2a9yDLPHqQoOyeYvzN559y
	 n6pjVxvTyfXzbFP40HwSOmOfew2uVt4ExqbIXa7e3yYGNvMdKLP5+O/5SY8bU1uZAgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fpUB/MdK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A8CE606A31D
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fpUB/MdK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 823CE1F000D9;
	Thu, 17 Dec 2026 16:46:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797525965;
	bh=GaIEPs5gpsgeL9FBAsOZ+W4V8tnwLHT+6zj/91E0jFw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fpUB/MdKbFKzxUr2o2HfPUnuL1gej231k/VksbdCZDLqZGnEF+KOmvNi6/jqq+lOY
	 x+5q/SsZ74sk4lllkP592Wnm6pAgc5IKaZv/uo4SWM8bmM2qSUvt7Exjvxigo0Q8KQ
	 5qbFyQ4nkSr1ZvkQ3c+nLI+ABGdFWVEug/2DhsK1mGpOrjVn2SYY+7lgcKa23DdiVF
	 HqTjrNYV2bk8oSV87nHG7xI4GS5aH0agqZykArAfM2X2nzEsFTK8z77J4ceegwG3k/
	 O2Se667fbkGbSib9qp7vDQfOmjXVR28mR+2knLZR1NBV69bJppfpCFFuiDE1wLe8va
	 GCsNdTT551pGA==
Message-ID: <sashiko-outbox-275686@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 09/14] virtio: add a device memory buffer region
 allocator
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jasper Wise" <jaspwise@amazon.co.uk>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261217161924.1174113-10-jaspwise@amazon.co.uk>
References: <20261217161924.1174113-1-jaspwise@amazon.co.uk>
 <20261217161924.1174113-10-jaspwise@amazon.co.uk>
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
Date: Thu, 17 Dec 2026 16:46:05 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] virtio: gen_pool_destroy() BUG_ON and pool leak on un-detached
  buffers
- [High] virtio: virtio_dmb_init() maps unvalidated RAM or foreign MMIO
  regions
- [Medium] virtio: missing HAS_IOMEM dependency for CONFIG_VIRTIO_DMB
  breaks link
- [Medium] virtio: single first-fit gen_pool causes multi-queue
  contention in dmb
- [Medium] virtio: PAGE_SHIFT DMB pool granularity causes 4x-64x
  capacity blowup
- [Medium] virtio: virtio_dmb_init() omits region.addr alignment check,
  yielding handles < 16
- [Low] virtio: unbounded kvcalloc() in virtio_dmb_init() triggers
  WARN_ON_ONCE
--

commit 02145325121607c24b10ee12eeafe9c2b7c7e67e
Author: Alexander Graf <graf@amazon.com>

virtio: add a device memory buffer region allocator

This commit adds CONFIG_VIRTIO_DMB, virtio_dmb_init(), virtio_dmb_destroy(),
and virtio_dmb_map_ops to manage a device-owned shared memory region with a
page-granular gen_pool for VIRTIO_F_DMB devices.  It also adds a
get_dmb_shm_id() callback to struct virtio_config_ops and a dmb member to
union virtio_map.

Link: https://lore.kernel.org/virtio-comment/20261109143451.60558-1-jaspwis=
e@amazon.co.uk/

> diff --git a/drivers/virtio/Kconfig b/drivers/virtio/Kconfig
> index ce5bc0d9ea287..64734fd833026 100644
> --- a/drivers/virtio/Kconfig
> +++ b/drivers/virtio/Kconfig
> @@ -188,6 +188,23 @@ config VIRTIO_DEBUG
> =20
>  	  If unsure, say N.
> =20
> +config VIRTIO_DMB
> +	bool "Device Memory Buffer support"
> +	depends on VIRTIO
> +	select GENERIC_ALLOCATOR
> +	default y

[Severity: Medium]
Does CONFIG_VIRTIO_DMB need "depends on HAS_IOMEM"?

virtio_dmb.c calls memremap() and memunmap(), which are only built into
kernel/iomem.o when CONFIG_HAS_IOMEM=3Dy and have no stubs in include/linux=
/io.h
when it is disabled.  On ARCH=3Dum, CONFIG_VIRTIO_UML selects VIRTIO while
NO_IOMEM defaults to y, so defaulting VIRTIO_DMB to y causes a link failure
on undefined references to memremap and memunmap.

> diff --git a/drivers/virtio/virtio_dmb.c b/drivers/virtio/virtio_dmb.c
> new file mode 100644
> index 0000000000000..d71168c358ac3
> --- /dev/null
> +++ b/drivers/virtio/virtio_dmb.c

[ ... ]

> +	/*
> +	 * gen_pool_destroy() ends at a BUG_ON() for a pool with an allocation
> +	 * outstanding (lib/genalloc.c:255).  Every allocation belongs to a
> +	 * virtqueue, and the refusal above establishes that none is left, which
> +	 * is also why the records are empty by now.
> +	 */
> +	gen_pool_destroy(dmb->pool);

[Severity: High]
Can gen_pool_destroy() hit BUG_ON(bit < end_bit) here when a driver deletes
its virtqueues without detaching all queued buffers?

vring_del_virtqueue() removes the virtqueue from vdev->vqs and frees only t=
he
ring areas without unmapping buffers still queued in the ring.  Several
in-tree drivers call del_vqs() with buffers still queued: for example,
virtinput_remove() detaches only vi->sts and leaves vi->evt buffers mapped,
and virtio_rtc and virtio-rng follow the same pattern.  When
virtio_dmb_destroy() runs after drv->remove(), virtio_dmb_vqs_live() returns
false and gen_pool_destroy() panics on the remaining bits.

The same missing detachment also leaks pool pages across suspend/resume:
virtio_dmb_init() reuses an unchanged dmb when the region has not moved, so
buffers left mapped before del_vqs() (such as in virtinput_freeze()) remain
allocated in dmb->pool on every cycle until the pool is exhausted.

[ ... ]

> +	skew =3D offset_in_page(region.addr);
> +	base_off =3D PAGE_SIZE - skew;

[Severity: Medium]
Should virtio_dmb_init() reject a region.addr that is not 16-byte aligned?

Neither vp_get_shm_region() nor vm_get_shm_region() enforces alignment on
region.addr.  If offset_in_page(region.addr) is larger than PAGE_SIZE - 16,
base_off falls in 1..15, so slot 0 gets a bus handle below 16 (outside the
transparent IOMMU's [16, region.len) mapped range), breaking device DMA.  F=
or
any non-16-byte-aligned region.addr, every handle from virtio_dmb_handle()
also violates Virtio's 16-byte descriptor table alignment requirement.

In addition, virtio_dmb_op_mapping_error() only rejects 0 and
DMA_MAPPING_ERROR rather than handles below 16.

[ ... ]

> +	dmb->map_claimed =3D request_mem_region(region.addr, map_len,
> +					      "virtio-dmb") !=3D NULL;
> +	if (!dmb->map_claimed)
> +		dev_dbg(&vdev->dev,
> +			"device memory buffer region at 0x%llx already reserved\n",
> +			region.addr);
> +
> +	/*
> +	 * MEMREMAP_WB - All transports require VIRTIO_DMB_MEM_TYPE_COHERENT
> +	 * which indicates that the DMB SHM region is cache coherent.
> +	 * MEMREMAP_DEC - The DMB region is shared memory to a hypervisor so
> +	 * that both sides can see it.
> +	 */
> +	dmb->map_va =3D memremap(region.addr, map_len,
> +			       MEMREMAP_WB | MEMREMAP_DEC);

[Severity: High]
Can a hostile device or hypervisor point region.addr at guest System RAM or
another device's MMIO here?

virtio_dmb_init() ignores request_mem_region() failure and calls memremap()
without checking region_intersects(..., IORESOURCE_SYSTEM_RAM, ...) or
verifying device ownership of the range.  vp_get_shm_region() does not check
IORESOURCE_MEM on the BAR (so an I/O port BAR can supply a low address
overlapping System RAM), and vm_get_shm_region() reads a raw 64-bit address
directly from device registers.

When the range intersects System RAM, memremap() returns the direct-map
virtual address on arm64 (including CCA Realm guests) and non-encrypted x86,
and still permits PageReserved RAM or foreign MMIO on x86 SEV/TDX.
virtio_dmb_op_alloc() then zeroes that memory with memset() and
virtio_dmb_op_map_page() overwrites it with request data, corrupting guest
kernel memory or foreign device registers.

[ ... ]

> +	dmb->allocs =3D kvcalloc(dmb->nslots, sizeof(*dmb->allocs), GFP_KERNEL);

[Severity: Low]
Can this kvcalloc() trigger WARN_ON_ONCE in __kvmalloc_node_noprof() for a
very large region?

The earlier slots check allows up to UINT_MAX pages, so on 64-bit systems
where sizeof(*dmb->allocs) is 16, any region larger than 512 GiB (with 4 KiB
pages) produces a byte size above INT_MAX.  Without __GFP_NOWARN,
__kvmalloc_node_noprof() emits a WARN_ON_ONCE before returning NULL after
memremap() has already mapped the region.  Capping slots by
INT_MAX / sizeof(*dmb->allocs) before mapping avoids the warning and the
wasted mapping.

[ ... ]

> +	dmb->pool =3D gen_pool_create(PAGE_SHIFT, -1);

[Severity: Medium]
Will a PAGE_SHIFT minimum allocation order cause severe capacity amplificat=
ion
in the DMB region?

virtio_ring maps every scatterlist entry and indirect descriptor table
individually via virtio_dmb_op_map_page().  In virtblk_add_req(), a single
4 KiB block I/O submits a 16-byte out_hdr, a 4 KiB data buffer, a 1-byte
in_hdr.status, and a 48-byte indirect table, consuming 4 full pages per
request: 16 KiB on 4 KiB-page systems (4x) and 256 KiB on 64 KiB-page syste=
ms
such as arm64 or ppc64 (64x).  This prematurely exhausts the finite DMB reg=
ion
and stalls I/O queues.

[ ... ]

> +	err =3D gen_pool_add_virt(dmb->pool, (unsigned long)dmb->base_va,
> +				base_off, virtio_dmb_pool_size(dmb), -1);

[Severity: Medium]
Does using a single device-wide, single-chunk first-fit gen_pool create
hot-path contention across multi-queue virtio devices?

Every scatterlist entry hits gen_pool_alloc() on map and gen_pool_free() on
unmap.  gen_pool_first_fit() always scans linearly from bit 0 past resident
virtqueue rings and long-lived RX buffers, directs all CPUs to the same low=
est
free bit (causing cmpxchg collisions and retries), and atomically updates
chunk->avail in the same cacheline as bits[0].  Adjacent 16-byte entries in
dmb->allocs[] also share a 64-byte cacheline, adding false sharing across
CPUs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217161924.1174=
113-1-jaspwise@amazon.co.uk?part=3D9
