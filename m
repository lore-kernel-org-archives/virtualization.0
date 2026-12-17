Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526090;
	b=QsZiuXkQ7H8rFJ5SWrjVIgFlgwSxWM/hHMnIHRJICQQ8YwmkOVfm4/N8zz0X6h7hPDbo
	 8Pt0UAG2EKqCaseAWpw4SqT068/2Cqjp1MHDbS+vcEjuzoFp72YOsoHHoIWOC29UBWavk
	 4yzC/l2kBbCcduJ2WXQpgq29hy6Dg05UU2JtINOyDfaYCWB1VvL4Y53sUpeyiaNHgWShz
	 6K7ndCq4Pu8mi4IoeqKQZ/NUDlFZ4g2wjAZEvsnhqzvKhBz5AT+m3dLAarBbDCMIGVI1e
	 eByIcZIhJtjNbIRsrC3/YU7X3XWvZReRMJIbJUJ7BbsRN1J6sm4NS4EJuycldzjXzog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526090;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Lk+36q1Po4zLWadleUSMehDhjewfCWzS44yYULy/pNQ=;
	b=aFjMeaScFRe7rR+rNAP8wGheRHcbC76Y3/tSXQX5YAIvRvlnouo8zNzFjgaAZNMmPEyU
	 H063RIEqXUWHYCU8bxWOWdnZsadbdkCQfpaamEOPIJQdj+Let4Z1lgaSHybac7eqVxC3O
	 yhxXb77pRAvx87Fd2WLDoNh1WC16Wd7hjZjCDKL9gYcB9LYXfv7KGpHMkDDjYjgpLl3QV
	 602Z61PrhJusDvh/jWkwdre2m3wUX4/K0l8NTlIjgAAndj0KXDQnxHmkomxVRn5sRIJ3w
	 bOLMK5ktDei1zPb2toQIRAOZSbPxllh95ipWBK2o45+50WZGFBtdAKxv/+q1I+lqqEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W7SxLQqt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 238AB606A31D
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:48:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W7SxLQqt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7382A1F000D9;
	Thu, 17 Dec 2026 16:48:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797526089;
	bh=Lk+36q1Po4zLWadleUSMehDhjewfCWzS44yYULy/pNQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W7SxLQqtdwEaeBROo4TyKhyqdkXZoFfzOP9e4l5ZIqRWSZvBLhlfJayRRH6RMv0Eg
	 1lAm4nBl/KPDNXNw4TGmnP8msY9vTf44eRoEKTjtGzIWq7BIM17zWR+AS7+0SHj8Dm
	 ucv4bRlulKIK/MLxBQzt8BUVACfYGdptd4Mfuw4YyzWtVlL09DR7c/j7kgbjAsMQvB
	 AYbo9YRgxjRVhEiRMFS6VC4TTnNq4333b49xPVUDPs/Rf3dGhq/0U0R/2faBZ6GH7U
	 7cYz+9KKhi1TSAGvAjhxCJfpu6taePK3xg/Z4QUPRjV0PhEDBbX2RnfOzb70kbX1Gr
	 KboY2N7pwNhjQ==
Message-ID: <sashiko-outbox-275692@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 10/14] virtio: locate the device memory buffer after
 feature negotiation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jasper Wise" <jaspwise@amazon.co.uk>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261217161924.1174113-11-jaspwise@amazon.co.uk>
References: <20261217161924.1174113-1-jaspwise@amazon.co.uk>
 <20261217161924.1174113-11-jaspwise@amazon.co.uk>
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
Date: Thu, 17 Dec 2026 16:48:09 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] virtio: virtio_dmb_destroy() triggers gen_pool_destroy() BUG_ON
  on unbind
- [Medium] virtio: virtio_dmb_init() in virtio_features_ok() fails
  restore with -EBUSY
- [Medium] virtio: unlocked DMB lifecycle race between PCI reset and
  unbind/remove
- [Medium] virtio: virtio_dmb_init() allows memremap() over System RAM
  or foreign MMIO
--

commit 0f603e4e36d6d7adcf17c5ccdf6137233ba14dc0
Author: Alexander Graf <graf@amazon.com>

virtio: locate the device memory buffer after feature negotiation

This commit wires virtio_dmb_init() into virtio_features_ok() so the Device
Memory Buffer is initialized once feature negotiation succeeds, and calls
virtio_dmb_destroy() in virtio_dev_remove() and the probe and restore error
paths.

Link: https://lore.kernel.org/virtio-comment/20261109143451.60558-1-jaspwis=
e@amazon.co.uk/

> diff --git a/drivers/virtio/virtio.c b/drivers/virtio/virtio.c
> index c8be1a3f479d6..021e842ceac13 100644
> --- a/drivers/virtio/virtio.c
> +++ b/drivers/virtio/virtio.c

[ ... ]

> @@ -231,7 +233,14 @@ static int virtio_features_ok(struct virtio_device *=
dev)
>  			status);
>  		return -ENODEV;
>  	}
> -	return 0;
> +
> +	/*
> +	 * Negotiation is complete, so a Device Memory Buffer may now be
> +	 * located.  Reached from probe, from resume and from reset
> +	 * completion, all of which have to end with the state matching what
> +	 * the device reports now.
> +	 */
> +	return virtio_dmb_init(dev);
>  }

[Severity: Medium]
Can calling virtio_dmb_init() from virtio_features_ok() fail resume with
-EBUSY for drivers that keep virtqueues across freeze?

virtio_device_restore_priv() calls virtio_features_ok() before
drv->restore().  viortc_freeze() leaves virtqueues intact so alarms can
wake the system, and viortc_restore() deletes them via del_vqs() as its
first step.  If the DMB region moves across hibernate/resume or
VIRTIO_F_DMB is withdrawn on re-negotiation, virtio_dmb_init() sees the
old queues on dev->vqs and returns -EBUSY, marking the device
VIRTIO_CONFIG_S_FAILED without ever running drv->restore().

[Severity: Medium]
Does virtio_dmb_init() prevent memremap() from mapping System RAM or
foreign MMIO when a device reports a bad shared memory region?

virtio_dmb_init() ignores request_mem_region() failure and does not check
region_intersects(..., IORESOURCE_SYSTEM_RAM, IORES_DESC_NONE) before
calling memremap(region.addr, map_len, MEMREMAP_WB | MEMREMAP_DEC).
vp_get_shm_region() also does not verify IORESOURCE_MEM on the PCI BAR.

A misconfigured or hostile device pointing VIRTIO_PCI_CAP_SHARED_MEMORY_CFG
at an IORESOURCE_IO BAR passes an I/O port address that intersects x86
lowmem System RAM.  On non-encrypted x86, memremap(MEMREMAP_WB) returns
__va(region.addr) and the DMB allocator overwrites live kernel RAM; on
x86 SEV/TDX, it falls through to ioremap_cache() and triggers
WARN_ONCE("ioremap on RAM").  Checking IORESOURCE_MEM in
vp_get_shm_region() and rejecting IORESOURCE_SYSTEM_RAM intersections in
virtio_dmb_init() would close this.

[ ... ]

> @@ -379,6 +389,8 @@ static void virtio_dev_remove(struct device *_d)
>  	/* Driver should have reset device. */
>  	WARN_ON_ONCE(dev->config->get_status(dev));
> =20
> +	virtio_dmb_destroy(dev);
> +
>  	/* Acknowledge the device's existence again. */
>  	virtio_add_status(dev, VIRTIO_CONFIG_S_ACKNOWLEDGE);
>  }

[Severity: High]
Can virtio_dmb_destroy() panic in gen_pool_destroy() on driver unbind?

virtio_dmb_destroy() checks only virtio_dmb_vqs_live(vdev) before calling
gen_pool_destroy(dmb->pool), assuming an empty dev->vqs list means no DMB
pool allocations remain.  However, vring_del_virtqueue() frees only the
ring areas and does not unmap data buffers left in desc_extra.

Several drivers call del_vqs() without detaching unused buffers first=E2=80=
=94for
example, virtinput_remove() detaches vi->sts but never detaches mapped
event buffers on vi->evt (and virtio_balloon, virtio_rtc, and virtio-rng
do similarly).  Unbinding such a driver leaves allocated bits in dmb->pool
and hits BUG_ON(bit < end_bit) in gen_pool_destroy().  Keeping dmb alive
across freeze/restore also leaks those pages on every suspend/resume cycle
until the pool is exhausted.

> @@ -665,6 +677,7 @@ static int virtio_device_restore_priv(struct virtio_d=
evice *dev, bool restore)
> =20
>  err:
>  	virtio_add_status(dev, VIRTIO_CONFIG_S_FAILED);
> +	virtio_dmb_destroy(dev);
>  	return ret;
>  }

[Severity: Medium]
Can virtio_dmb_init() and virtio_dmb_destroy() race between PCI reset and
virtio driver unbind?

Both functions mutate vdev->map and vdev->vmap without locking, relying on
callers holding the virtio device lock.  However, virtio_dev_remove()
holds only child device_lock(&vdev->dev), while pci_reset_function() ->
virtio_pci_reset_done() -> virtio_device_restore_priv() holds only parent
pci_dev_lock(pci_dev) and never locks &vdev->dev.

Because vring_del_virtqueue() unlinks the virtqueue from vdev->vqs before
vring_free() releases its DMB allocations, a concurrent reset error path
can tear down the DMB mid-removal:

CPU0 (sysfs unbind)               CPU1 (PCI reset)
device_lock(&vdev->dev)           pci_dev_lock(pci_dev)
virtio_dev_remove()               virtio_device_restore_priv()
  drv->remove()                     ... -> err:
    vring_del_virtqueue()           virtio_dmb_destroy(dev)
      list_del(&_vq->list)            !virtio_dmb_vqs_live()
                                      vdev->map =3D dmb->prev_map
                                      gen_pool_destroy()  <-- BUG_ON
                                      kfree(dmb)
      vring_free(_vq)
        dma_free_coherent(dmb)  <-- use-after-free

Two concurrent virtio_dmb_destroy() calls from these paths can also load
the same vdev->vmap.dmb and double free struct virtio_dmb.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217161924.1174=
113-1-jaspwise@amazon.co.uk?part=3D10
