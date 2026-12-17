Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526073;
	b=Uimr6QETXHpEiJqvq14v4XZVKJA5CL5HmPOlWcn6lWzP5kAWH2m7e5b8B71qTOCeP+Rq
	 eUKnqoqJi7lv/CLFCy8ORagRmDh0Jjsf6eCb15mhGDNYAp81HRyqFn5877lkZGoYoUX+Q
	 2jaZ3VdD+9xttqoyqaRqEivmLtkuFKXEAF0nVIVRR0x5BVVK8xXhKsOB30vXMHGZk5XOJ
	 E7jucFZ6ovqm3MBg6okq7Tb5tpxCIrUGtgbjFS2drRxopaP06xSwgz1T1BMs114541yCO
	 knOiBbWe4eqGb2UEHc3hFnHg1xy73rzqNwf/vXIr334xCmd/5nvxomuEpvgzBrGm1pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526073;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6h1UjEbEFDCOfZz9ALhFi+BNH+eyAMOvpP8nzdBjwuk=;
	b=JhfRKAi/Y4AzqjJDF4Kk0/tVPsonptyf4s43bN0fs2Wnwp8UnrRp7nCDf9dHub1eligB
	 H3gq6BOcJkNVtWIQ2vqzx8vHU9CKFBXolMX4YLYmYGpV0sjMAhP1S00ipZMjmvIXvGIav
	 cll2gJQ8xEVD7Rzs95djNnkfFKw1aREHcqAXbkMqRxkFiDwzdo5WZLzHZAcjlT9xcroyY
	 dM/5zEbHNI2cyiwxU6lVWQW6dTPTUr32kDVp2QbaMCmJmBZDhZSPcZokX+3UTonX2AHhK
	 D/SB0Cbjjcau+kGYSPWSeG2izD8DYwEI3v0VlO3BifCtcVFTueoKMoZRErLtcsf8aiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UnwCB7gi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70BC5606A31D
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:47:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UnwCB7gi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 178AF1F000D9;
	Thu, 17 Dec 2026 16:47:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797526073;
	bh=6h1UjEbEFDCOfZz9ALhFi+BNH+eyAMOvpP8nzdBjwuk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UnwCB7giHNuwLoe02RvSeAfk22m38bAuDhfK2b7wYlOr5/C/n4IyGyi+oo9xSkc7N
	 VMENZ7j95JVeDW1kFw4Oe9XN8CrWXvq4Rdk7ywe/e+KZa5AvHYAgwzsvz5E2pTLveL
	 0UzvhynAD2t2T9ex6oBwdBmtfHYZJoj/hWxHBruzDD/BVKOoQBlMyLG8DAWds+7xnn
	 S0xTkoFfyFzMqeJmludtGqMLAbavLrJG1r1DORWsgu4khfWeJD89HT94XD4sUgxuUp
	 QDOacHX4awc6O+VyWhXh8EMe+PBvLlvo0zSJ0TiWrM2ZX84bs7O9k/k1D5YTou8nIy
	 UNrjCr7vq9fmg==
Message-ID: <sashiko-outbox-275690@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 12/14] virtio: do not apply the DMA quirk to a
 VIRTIO_F_DMB device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jasper Wise" <jaspwise@amazon.co.uk>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261217161924.1174113-13-jaspwise@amazon.co.uk>
References: <20261217161924.1174113-1-jaspwise@amazon.co.uk>
 <20261217161924.1174113-13-jaspwise@amazon.co.uk>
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
Date: Thu, 17 Dec 2026 16:47:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] virtio_balloon: virtballoon_validate() does not decline
  VIRTIO_F_DMB
- [Medium] virtio_ring: vring_free_queue() ignores latched
  vq->use_map_api
--

commit 04d975d491281ecc2426f683ab1c87cb3436230a
Author: Alexander Graf <graf@amazon.com>

virtio: do not apply the DMA quirk to a VIRTIO_F_DMB device

This commit updates virtio_has_dma_quirk() to treat VIRTIO_F_DMB the same
as VIRTIO_F_ACCESS_PLATFORM so the DMA bypass quirk does not apply, and
accepts VIRTIO_F_DMB in virtio_features_ok() under restricted memory
access.

> diff --git a/drivers/virtio/virtio.c b/drivers/virtio/virtio.c
> index 021e842ceac13..e87f2de2ff475 100644
> --- a/drivers/virtio/virtio.c
> +++ b/drivers/virtio/virtio.c
> @@ -216,9 +216,15 @@ static int virtio_features_ok(struct virtio_device *=
dev)
>  			return -ENODEV;
>  		}
> =20
> -		if (!virtio_has_feature(dev, VIRTIO_F_ACCESS_PLATFORM)) {
> +		/*
> +		 * VIRTIO_F_ACCESS_PLATFORM and VIRTIO_F_DMB both ensure that
> +		 * the device does not access guest memory directly, bypassing
> +		 * the platform DMA topology.
> +		 */
> +		if (!virtio_has_feature(dev, VIRTIO_F_ACCESS_PLATFORM) &&
> +		    !virtio_has_feature(dev, VIRTIO_F_DMB)) {
>  			dev_warn(&dev->dev,
> -				 "device must provide VIRTIO_F_ACCESS_PLATFORM\n");
> +				 "device must provide VIRTIO_F_ACCESS_PLATFORM or VIRTIO_F_DMB\n");
>  			return -ENODEV;
>  		}
>  	}

[Severity: Critical]
Does accepting VIRTIO_F_DMB here and in virtio_has_dma_quirk() allow
virtio_balloon to probe with DMB enabled?

virtballoon_validate() clears VIRTIO_F_ACCESS_PLATFORM so
virtio_features_ok() rejects the balloon under restricted memory access
and vring_use_map_api() stays false.  Because it does not also clear
VIRTIO_F_DMB, a balloon offering DMB now probes with virtio_dmb_map_ops.

When virtballoon_free_page_report() or get_free_page_and_send() submits
freed pages via virtqueue_add_inbuf(), virtio_dmb_op_map_page() copies
residual private guest RAM into the decrypted DMB region and publishes a
DMB offset instead of a guest physical address (or fails with -ENOMEM).

On completion, virtio_dmb_op_unmap_page() copies host-written DMB bytes
back into the freed pages.  Under init_on_free=3D1, post_alloc_hook() skips
zeroing, letting an untrusted host corrupt subsequent __GFP_ZERO
allocations.

Should virtballoon_validate() clear VIRTIO_F_DMB alongside
VIRTIO_F_ACCESS_PLATFORM, as virtio_gpu_validate() does?

> diff --git a/include/linux/virtio_config.h b/include/linux/virtio_config.h
> index 9b6198fdd3f88..ab0aa9a391b5a 100644
> --- a/include/linux/virtio_config.h
> +++ b/include/linux/virtio_config.h
> @@ -273,8 +273,19 @@ static inline bool virtio_has_dma_quirk(const struct=
 virtio_device *vdev)
>  	/*
>  	 * Note the reverse polarity of the quirk feature (compared to most
>  	 * other features), this is for compatibility with legacy systems.
> +	 *
> +	 * VIRTIO_F_ACCESS_PLATFORM says that the device is subject to the
> +	 * platform DMA topology and the driver maps every address it
> +	 * publishes through that topology.  The device performs no direct
> +	 * guest memory access, so the quirk does not apply.
> +	 *
> +	 * VIRTIO_F_DMB says that the device holds the virtqueues and the
> +	 * buffers they reference in a region it owns, and routes its data
> +	 * DMA through the IOMMU in front of that region.  The driver maps
> +	 * through that IOMMU, so the quirk does not apply either.
>  	 */
> -	return !virtio_has_feature(vdev, VIRTIO_F_ACCESS_PLATFORM);
> +	return !(virtio_has_feature(vdev, VIRTIO_F_ACCESS_PLATFORM) ||
> +		 virtio_has_feature(vdev, VIRTIO_F_DMB));
>  }

[Severity: Medium]
Can making virtio_has_dma_quirk() depend on VIRTIO_F_DMB cause
vring_free_queue() to free a DMB-allocated ring with free_pages_exact()?

On a device negotiating VIRTIO_F_DMB without VIRTIO_F_ACCESS_PLATFORM,
vring_alloc_queue() allocates ring memory from dmb->pool and latches
vq->use_map_api =3D true.

If virtqueues stay live across resume or reset (as in virtio_nsm_driver,
which has no .freeze callback) and re-negotiation clears VIRTIO_F_DMB,
virtio_dmb_init() leaves vdev->map set until driver removal.

When the driver is later unbound, vring_free() calls vring_free_queue(),
which re-evaluates vring_use_map_api(vdev) instead of using the latched
vq->use_map_api:

drivers/virtio/virtio_ring.c:vring_free_queue() {
	if (vring_use_map_api(vdev))
		virtqueue_map_free_coherent(vdev, map, size,
					    queue, map_handle);
	else
		free_pages_exact(queue, PAGE_ALIGN(size));
}

With both VIRTIO_F_ACCESS_PLATFORM and VIRTIO_F_DMB clear, this passes the
memremap() DMB pointer to free_pages_exact(), corrupting the page
allocator, and leaves the ring allocation in dmb->pool so
virtio_dmb_destroy() -> gen_pool_destroy() hits BUG_ON().

Should vring_free() pass the latched vq->use_map_api to
vring_free_queue()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217161924.1174=
113-1-jaspwise@amazon.co.uk?part=3D12
