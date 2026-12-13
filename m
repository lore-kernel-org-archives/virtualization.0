Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797144723;
	b=XjVIQAVx9IjsYehuXEiN0Efiuh8UFbETPQSR5OZqFDpCWh+nxKDE0Pc1Ud5/8tMt84HE
	 AiGDvFd6hjsOcDAFBoQ+wpm7frwTJJXflQurtbE542royxrv2Nbt+80pKeorLk/wyNvqM
	 yyoHpZnYkdBwQhTqv9UtqPZpi1Nr7+FQwTqCTVvd6ZNK0ECeq8F69OPY491osDs+4ENqg
	 Cj35KGR66zWQz9cvJFiM+nTusDrK7/3CaY7CBUDWc8VqcDKOXGtqblqpy0b4UtVQzaIqD
	 b6grtEcJxpksCH820r6JN5hTycNy+IV7Z56+bTWD0utTc+JS5t8ASWSDFJYaq3WgQBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797144723;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AZvriYpQF+OaozEBB1GnEnrU09igaNaRrnah2bKvzYY=;
	b=Uki/iCfMZJJBIHA6CYjCFS1xaR6RuIiNC2EwhGe8KmlaLRkD2ofMKmmIjZzfimKzGUJN
	 6Z6lcQVb01HsDsublcezLJ6X9xGkBg5nZqlZIfHlHvydOpDzL4bpk64dnV4Y6mzaHVuC5
	 wQHUAMv3fJw7l1cykFkuuo1OuZiW1X1cuFSYBD+mh8fZi9S5CZq2unqQEoXuo2uAhidCp
	 Zvuq7beIgG+GqbP3zZO8nwX7qpRsAAX2FiMyqAP2QGNhagBjGTNNx+C3salJ+PBjZo4Bs
	 NQiVJn1Akio97Oen/wpB5cJhvC2dQrGqKU9uNAaYgJbBX6QP1J9kKLg68AB+gRlIRig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IcfKv7gN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 113E3606A31D
	for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 06:52:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IcfKv7gN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B35881F01563;
	Sun, 13 Dec 2026 06:52:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797144722;
	bh=AZvriYpQF+OaozEBB1GnEnrU09igaNaRrnah2bKvzYY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IcfKv7gNyoZ+uqlZZBddgggrmOhcYRO/lvwPq8XyfbjRqD1vh3JXb6YOO0JsBWOfj
	 zIP05YjytJYMeJYDQCJGwUhwrYwjnjOxbptqTAaTL/KKzDaATHHoQpdm6U0e/svKeh
	 C+k+U0O6J6JrpulAG5MMKf0wwt66OYqcqR48gsntur3q4m9xRvM/FRu6Cm3fBqB87b
	 Rj0CI8t9TYhlkNYBuGJ2R8SbR6UiiW+6R3GImlM4Nu7pJivueYdpllcpePrXizUoOy
	 CN22Uq3IMRxOUYcC3BRc0gxfzKxFM5/0KGxUoWJuKAGGnwG4hPpQ+wIEVTdkncWZeT
	 2Ya0PQyB4Wk3Q==
Message-ID: <sashiko-outbox-266370@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] iommu/virtio: Set vdev->priv before filling the event
 queue
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuho Choi" <oss.patchbox@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261213063823.1524567-2-oss.patchbox@gmail.com>
References: <20261213063823.1524567-2-oss.patchbox@gmail.com>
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
Date: Sun, 13 Dec 2026 06:52:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] iommu/virtio: Fixes tag cites wrong commit edcd69ab9a32 instead
  of 169a126c6e88
It also noticed 1 related pre-existing issue this patch does not
introduce:
- [High] iommu/virtio: 32-bit truncation of input_end in viommu_probe()
  [1]
--

commit 6115cfa22a36181bd5daa08368b2c7132485a936
Author: Yuho Choi <oss.patchbox@gmail.com>

> iommu/virtio: Set vdev->priv before filling the event queue
>
> viommu_probe() posts the event buffers after DRIVER_OK, but sets
> vdev->priv only after iommu_device_sysfs_add().  If the device reports a
> fault in between, viommu_event_handler() gets a NULL viommu from
> vdev->priv and dereferences it.
>
> Set vdev->priv before the device is made ready.
>
> Fixes: edcd69ab9a32 ("iommu: Add virtio-iommu driver")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>

[Severity: Low]
Should the Fixes tag cite 169a126c6e88 ("iommu/virtio: Add event queue")
instead of edcd69ab9a32 ("iommu: Add virtio-iommu driver")?

edcd69ab9a32 ("iommu: Add virtio-iommu driver") only had the request
virtqueue with a NULL callback.  The event queue, viommu_event_handler(),
and viommu_fill_evtq() were added later in 169a126c6e88 ("iommu/virtio:
Add event queue").

> diff --git a/drivers/iommu/virtio-iommu.c b/drivers/iommu/virtio-iommu.c
> index 7fde3ddf231af..d8883316cc513 100644
> --- a/drivers/iommu/virtio-iommu.c
> +++ b/drivers/iommu/virtio-iommu.c
> @@ -1221,6 +1221,7 @@ static int viommu_probe(struct virtio_device *vdev)
>  		viommu->first_domain++;
>  	}
> =20
> +	vdev->priv =3D viommu;
>  	virtio_device_ready(vdev);

[Severity: High]
This problem wasn't introduced by this patch, but earlier in
viommu_probe(), does initializing u64 input_end to -1UL truncate the
default IOMMU aperture to 4GB on 32-bit architectures [1]?

On 32-bit systems, -1UL zero-extends to 0x00000000FFFFFFFF in u64.  If
the device does not advertise VIRTIO_IOMMU_F_INPUT_RANGE,
viommu->geometry.aperture_end stays capped at 4GB instead of -1ULL,
causing DMA mappings above 4GB to fail on LPAE or PAE systems.

[1] https://sashiko.dev/#/bug/linux-d6a6f3ed-6775-4a2e-a1ba-33ad38530bc3

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213063823.1524=
567-2-oss.patchbox@gmail.com?part=3D1
