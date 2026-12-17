Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526032;
	b=4pvPZqOGyjQtvHpyb/iMIj4mbYClRiJGaqMCJrCoWf0LSRaio7FrruxxCm45N8SiW9Ja
	 fMtiDrd9rqSqp6cYNoZbmE3qliWTlBYKPJ17kGIupRIE6ZoBoVmOZbcfHPJvR7OPi8YK7
	 FD68YGMYIVVK8t7w6zvW1yMYLfy44z5E8oqeJ+hgQittfT995X3dTTHxgD6I6fsqZcMkY
	 /Fjl/ih6mYnptDAaThCfeP3j46eEl//YWevmMY0bRIZk9Q+ls2JqUf/SU7DV5nJbOhkaC
	 aodpRwCybXumHapjt2ddyXVdqDe15eHtqpwPphfoLRXNHdkHmbzYpNhdNYFuI3AWucQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526032;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TZiIdXffXQfhX90ObdhyLEtNN89b8TsEV/xH3xLHi0A=;
	b=gtLIvpwCGkkeZj2a1MOyRiC+etebaH1RplksqUoKI3iEqBrm2pevo06UIDY0CL614AoC
	 3Qra2uD2ABcI4Uk7/lscPqSFypnaPGAb6XVpdy8Yae0WNEt4so8vaPdcyunM/lB+bKAIy
	 8rN4Wnl9+DFFw5g7W8mMalpWnxHbfistkwYa2dCesoEKgBmHvZXtvx6jYIOaKiVA8MK2I
	 hpubqVntXJA4dr2AExOzHKkDV/Z66jfD3anP2fZjAxb0agYDNgxF20UX9ANs+Fr/ytsMy
	 PdQ//S7FGx9V7RxTwryD61XebJZfgCsnT5Ix3S3XVuRtJEFI71IlXJk/gZRrut/jVvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aA0dQKiO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72EF7606A31D
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:47:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aA0dQKiO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2C141F000D9;
	Thu, 17 Dec 2026 16:47:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797526032;
	bh=TZiIdXffXQfhX90ObdhyLEtNN89b8TsEV/xH3xLHi0A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aA0dQKiOw/F1iiGCPGI/6TUPVDJwcl+8PRI9HHRlmdkW8FTIAAvHrVBoYBvVCUNTa
	 79FNNunNedBMX1pF5PTxj5C4yRnvMNon+f3DzXhXl39RSda2tTBpMdxbL5jw5zX5aC
	 JALf2UyZljsuKKgEFMCRgooz1K2GYs/VerdC2bGYsNDFVH2Y6+kQ6cx1R2JBTAqFYA
	 Xjg9s22zXuMb+giYP+yFkJNIQKu1gXGWbz3//sABHpJ5uvDvLnBfaFXbMNPtkMOQe5
	 ut11FPyFBvZ+O7kwzz+EgMPC2Z5dc1+1TpYEIJvuHdonf3u78E4wZCJul0MiJed8Gb
	 qfb43+8PhdK/g==
Message-ID: <sashiko-outbox-275688@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 14/14] virtio: expose device memory buffer occupancy
 over debugfs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jasper Wise" <jaspwise@amazon.co.uk>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261217161924.1174113-15-jaspwise@amazon.co.uk>
References: <20261217161924.1174113-1-jaspwise@amazon.co.uk>
 <20261217161924.1174113-15-jaspwise@amazon.co.uk>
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
Date: Thu, 17 Dec 2026 16:47:11 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] virtio: debugfs init race creates root /dmb and UAFs
  virtio_dmb
- [Medium] virtio: concurrent debugfs removal in
  virtio_dmb_debugfs_exit() UAFs dentry
- [Medium] virtio: gen_pool_avail() race can latch used_pages_hiwater
  above nslots
- [Medium] virtio: false sharing of atomic debugfs counters in struct
  virtio_dmb
- [Low] virtio: 32-bit sign-extension and wrap of alloc_failed in
  debugfs getter
- [Low] virtio: debugfs_dir in struct virtio_dmb is outside
  CONFIG_VIRTIO_DEBUG
- [Low] virtio: unconditional RCU gen_pool walks in virtio_dmb_claim()
  hot path
--

commit cb189c326a7cb7c5c0b62a906ee63a82c5c02e99
Author: Alexander Graf <graf@amazon.com>

virtio: expose device memory buffer occupancy over debugfs

This commit adds a dmb/ debugfs subdirectory per virtio device exposing
pool size, current occupancy, high-water occupancy, and failed buffer
mapping counts when CONFIG_VIRTIO_DEBUG is enabled.  It also clears
dev->debugfs_dir in virtio_debug_device_exit() so teardown skips removing
dmb/ once the parent directory is gone.

> diff --git a/drivers/virtio/virtio_dmb.c b/drivers/virtio/virtio_dmb.c
> index d71168c358ac3..ea76dd3c45d9b 100644
> --- a/drivers/virtio/virtio_dmb.c
> +++ b/drivers/virtio/virtio_dmb.c

[ ... ]

> @@ -101,6 +107,11 @@ struct virtio_dmb {
>  	void			*base_va;
>  	u64			 base_off;
>  	unsigned int		 nslots;
> +#ifdef CONFIG_VIRTIO_DEBUG
> +	atomic_long_t		 used_hiwater;
> +	atomic_long_t		 alloc_failed;
> +#endif

[Severity: Medium]
Does placing used_hiwater and alloc_failed here introduce cacheline false
sharing with the read-mostly mapping fields in struct virtio_dmb?

On 64-bit kernels, allocs, base_va, base_off, and nslots share the same
64-byte cacheline as used_hiwater and alloc_failed.  Under pool
saturation, every failing virtio_dmb_op_map_page() runs a global
atomic_long_inc(&dmb->alloc_failed), bouncing that cacheline across cores
and invalidating the fields that concurrent CPUs read in
virtio_dmb_resolve() and virtio_dmb_release() while unmapping buffers.

Separating used_hiwater onto its own cacheline and using per-CPU counters
for alloc_failed summed on read would avoid both false sharing and global
atomic contention.

> +	struct dentry		*debugfs_dir;

[Severity: Low]
Should debugfs_dir be inside the #ifdef CONFIG_VIRTIO_DEBUG block above?
All references to dmb->debugfs_dir are guarded by CONFIG_VIRTIO_DEBUG, so
leaving it outside keeps an unused pointer in struct virtio_dmb when
virtio debugging is disabled.

>  	u16			 shm_id;
>  };
> =20
> @@ -114,6 +125,52 @@ static size_t virtio_dmb_pool_size(const struct virt=
io_dmb *dmb)
>  	return (size_t)dmb->nslots << PAGE_SHIFT;
>  }
> =20
> +#ifdef CONFIG_VIRTIO_DEBUG
> +
> +/*
> + * Pages allocated now.  gen_pool_avail() sums its chunks' free counts u=
nder
> + * RCU, so this needs no counter of its own and no lock, and it is exact
> + * between two claims rather than approximate.
> + */
> +static unsigned long virtio_dmb_used(struct virtio_dmb *dmb)
> +{
> +	return (gen_pool_size(dmb->pool) - gen_pool_avail(dmb->pool))
> +		>> PAGE_SHIFT;
> +}
> +
> +/*
> + * Raise the high-water mark to the occupancy a claim has just establish=
ed.
> + * Two racing claims each observe a real total and the larger wins, so t=
he
> + * figure is a occupancy the pool genuinely held rather than a sum of re=
adings
> + * taken at different moments.
> + */
> +static void virtio_dmb_note_used(struct virtio_dmb *dmb)
> +{
> +	long old =3D atomic_long_read(&dmb->used_hiwater);
> +	long now =3D virtio_dmb_used(dmb);
> +
> +	while (now > old &&
> +	       !atomic_long_try_cmpxchg(&dmb->used_hiwater, &old, now))
> +		;
> +}

[Severity: Medium]
Can concurrent frees and allocations across virtqueues cause
virtio_dmb_used() to exceed dmb->nslots and permanently latch an
impossible value into used_hiwater?

In lib/genalloc.c, gen_pool_free_owner() clears chunk->bits before
crediting chunk->avail via atomic_long_add().  On a multi-queue device
with an 8-page pool holding 4 allocated pages (bits 0..3):

CPU0                      CPU1                      CPU2
gen_pool_free_owner(4p)
  bitmap_clear_ll(0..3)
                          gen_pool_alloc(4p)
                            bitmap_set_ll(0..3)
                                                    gen_pool_alloc(4p)
                                                      bitmap_set_ll(4..7)
                                                      avail -=3D 4p (0)
                          avail -=3D 4p (-4p)
                          virtio_dmb_note_used()
                            virtio_dmb_used() -> 12 <-- > nslots, latched
  avail +=3D 4p (0)

Because chunk->avail dips negative, unsigned subtraction in
virtio_dmb_used() wraps to 12 pages and virtio_dmb_note_used() latches it
into used_pages_hiwater until manually reset.  Even without dipping
negative, overlapping frees and allocations can double-count pages and
latch an occupancy the pool never held.

[ ... ]

> @@ -181,6 +238,8 @@ static void *virtio_dmb_claim(struct virtio_dmb *dmb,=
 size_t len,
>  	rec->len =3D len;
>  	rec->src =3D src;
> =20
> +	virtio_dmb_note_used(dmb);
> +
>  	*out =3D rec;
>  	return (void *)va;
>  }

[Severity: Low]
Does calling virtio_dmb_note_used() unconditionally here add unnecessary
hot-path overhead on every scatterlist element mapped through DMB?

When CONFIG_VIRTIO_DEBUG is enabled, every vring_map_one_sg() call runs
two out-of-line RCU list traversals in gen_pool_size() and
gen_pool_avail(), plus an atomic read or cmpxchg on used_hiwater.
gen_pool_size() is also redundant for a single fixed-size chunk already
known as virtio_dmb_pool_size(dmb), and swiotlb gates its hiwater
tracking behind a default-nop static_call so it costs nothing unless
opted in.

[ ... ]

> +static int virtio_dmb_alloc_failed_get(void *data, u64 *val)
> +{
> +	struct virtio_dmb *dmb =3D data;
> +
> +	*val =3D atomic_long_read(&dmb->alloc_failed);
> +
> +	return 0;
> +}

[Severity: Low]
Can alloc_failed sign-extend and wrap on 32-bit kernels?

Because alloc_failed is an unbounded atomic_long_t, assigning the signed
long return of atomic_long_read() to u64 *val sign-extends values from
2^31 upward (printing 0xffffffff80000000 and above) before wrapping to 0
at 2^32.  Using atomic64_t avoids both.

> +DEFINE_DEBUGFS_ATTRIBUTE(virtio_dmb_alloc_failed_fops,
> +			 virtio_dmb_alloc_failed_get, NULL, "%llu\n");
> +
> +static void virtio_dmb_debugfs_init(struct virtio_dmb *dmb)
> +{
> +	struct dentry *dir;
> +
> +	dir =3D debugfs_create_dir("dmb", dmb->vdev->debugfs_dir);
> +	dmb->debugfs_dir =3D dir;

[Severity: Medium]
Can racing virtio_dmb_debugfs_init() with unregister_virtio_device()
create an orphaned /sys/kernel/debug/dmb directory whose files
use-after-free struct virtio_dmb?

unregister_virtio_device() calls virtio_debug_device_exit(dev) before
device_unregister(&dev->dev) and without holding device_lock(&dev->dev),
so a concurrent driver bind or probe can run virtio_dmb_debugfs_init()
after dev->debugfs_dir is cleared.  Passing a NULL parent to
debugfs_create_dir() makes debugfs_start_creating() place "dmb" in the
debugfs root:

CPU0                                CPU1
unregister_virtio_device()
  virtio_debug_device_exit()
    debugfs_remove_recursive(...)
    dev->debugfs_dir =3D NULL
                                    virtio_dev_probe()
                                      ...
                                        virtio_dmb_debugfs_init()
                                          debugfs_create_dir("dmb", NULL)
                                            <-- created at debugfs root
  device_unregister()
    virtio_dev_remove()
      virtio_dmb_destroy()
        virtio_dmb_debugfs_exit()
          if (vdev->debugfs_dir)    <-- false, skips removal
        gen_pool_destroy(dmb->pool)
        kfree(dmb)                  <-- debugfs files now use-after-free

Reading or writing the leaked /sys/kernel/debug/dmb/* files then
dereferences freed dmb and dmb->pool.  If virtio_dmb_debugfs_init()
instead loads dev->debugfs_dir while virtio_debug_device_exit() is still
removing it, passing the borrowed parent dentry to debugfs_create_dir()
can use-after-free the parent dentry.

Calling virtio_debug_device_exit(dev) after device_del(&dev->dev) and
before put_device(&dev->dev), or synchronizing dev->debugfs_dir teardown
with probe and remove, would prevent this race.

> +
> +	debugfs_create_u32("pages", 0400, dir, &dmb->nslots);
> +	debugfs_create_file("used_pages", 0400, dir, dmb,
> +			    &virtio_dmb_used_fops);
> +	debugfs_create_file("used_pages_hiwater", 0600, dir, dmb,
> +			    &virtio_dmb_hiwater_fops);
> +	debugfs_create_file("alloc_failed", 0400, dir, dmb,
> +			    &virtio_dmb_alloc_failed_fops);
> +}
> +
> +static void virtio_dmb_debugfs_exit(struct virtio_dmb *dmb)
> +{
> +	/* Removing the device's directory has already removed this one. */
> +	if (dmb->vdev->debugfs_dir)
> +		debugfs_remove_recursive(dmb->debugfs_dir);
> +	dmb->debugfs_dir =3D NULL;
> +}

[Severity: Medium]
Can virtio_dmb_debugfs_exit() pass a freed or invalidated dmb->debugfs_dir
dentry to debugfs_remove_recursive() when racing with
unregister_virtio_device()?

virtio_debug_device_exit() leaves dev->debugfs_dir non-NULL for the
entire duration of debugfs_remove_recursive(dev->debugfs_dir), which can
block waiting for open debugfs files to drain.  Because
debugfs_create_dir() returns a borrowed dentry pointer with no extra
reference, a concurrent driver unbind can check dev->debugfs_dir while
the parent removal is tearing down the child:

CPU0                                CPU1
unregister_virtio_device()
  virtio_debug_device_exit()
    debugfs_remove_recursive(dev)
      __simple_recursive_removal()
        d_make_discardable(dmb)
        dput(dmb)                   virtio_dev_remove()
                                      virtio_dmb_destroy()
                                        virtio_dmb_debugfs_exit()
                                          if (vdev->debugfs_dir)
                                            debugfs_remove_recursive(dmb)
                                              dget(dmb) <-- use-after-free
    dev->debugfs_dir =3D NULL

This can cause a dentry use-after-free in dget() or a NULL d_inode
dereference inside __simple_recursive_removal().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217161924.1174=
113-1-jaspwise@amazon.co.uk?part=3D14
