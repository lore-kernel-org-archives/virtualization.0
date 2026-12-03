Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312420;
	b=k1SQNPzi7uwBJjrmArHjv4MiJa0roX8IFLLpWgpg/3xCDNWhsVcngoKWRVATcRJB8AAt
	 lSLcrmGG4p7QkTYr/wZ/6vV0h/Hjmic2pTsEL8ZjbajP6uNVYKNTSqAI7D6hjPFJardf+
	 aXxYkd1GGNL/NOGAs1N693443rnPEBkn7xU/mXCeXDLEUndJEG1IlxihD9REVx39s9Qfo
	 cDVvAsVEWaOXehYN+HgaZre2vqvo8vPKPF7lqfU0YpFHdN02d1p8LP0qhDXBXg4D5IjvB
	 4s48Ookl+8xEMEqbyuu9EUmqWrTMp+HnMfNz2L5+q8jkbL0Wp/e2qA3MZUmh4Ils5/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312420;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=M+gnHzjV9tSj1C1+pJ9zlc5zOKIk9l0MVt2B+Dtb+bo=;
	b=oSivylYqmt1GsCThJgk/E4hojSM2lcORWhVYW9RLZt7FePZafJ7ur7eKE1I0rBQGcezV
	 bccztHsgSpA1Ja53Bv7EIsXLcNrWZrNeKEN+3GL0skODlt0tnzc5IN6K3Lfq48Oh3jMHz
	 GwDIcY3Paakgbf3xOyYrS5h3RBNB/q9KV2bmHn+MMfMiYjFzd9mLb0VuSDSTgRV98QLI5
	 4ogvn4mwKejWj+UyUVNnrUq+2Vth57/hJRDFR5qJUH3O0N5U2ektLWe08SBcmIL/1deIW
	 bWZQQaFP2M1sfXGhLf3QkPTHsuFCdXm2tBm9vmM9xzbH1NQfv1YkvNERjDjlheyh2LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fad2An9X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5255606A322
	for <virtualization@lists.linux.dev>; Thu,  3 Dec 2026 15:40:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fad2An9X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D7D11F0092C;
	Thu,  3 Dec 2026 15:40:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796312419;
	bh=M+gnHzjV9tSj1C1+pJ9zlc5zOKIk9l0MVt2B+Dtb+bo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fad2An9XQm5vDhFee+LsRwJ114ygMJhuYh6CEfF0+XhFWBwuh2f8b9tSBLGeLzAMs
	 lqunO5fknDYW5670SjXS0jPmVPTEuemY7ajbgtWsRtK2KZbxqK3arrq9yzgHKtGwwB
	 AUK6AzN1Ueoy+8vHB4okm6qK7XjErzQYpTZ169fqfe0WrJ++WTvdVYEZS+INgYLVsR
	 pOlV3dK/AUzZoGMtb4AYOn/0d/04jKcX09TubPXZiJk9lkcMmOhw69JmXf4f+6cTwj
	 JXMtAfn235MV7UrRx60PvhFAZ/mwP9pyoK/RyCIxrcdzRwlb7ueqff8u5NHr1ER3oJ
	 xF9NZDmyuAkLg==
Message-ID: <sashiko-outbox-248133@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] vdpa/vp_vdpa: Wait for device reset to complete
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuho Choi" <oss.patchbox@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261203152530.1953781-2-oss.patchbox@gmail.com>
References: <20261203152530.1953781-2-oss.patchbox@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 15:40:18 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] vdpa/vp_vdpa: unbounded loop in vp_vdpa_reset() hangs on PCI
  surprise removal
--

commit 70fcb12db8da3c2444a449999ffa84aee5127406
Author: Yuho Choi <oss.patchbox@gmail.com>

vdpa/vp_vdpa: Wait for device reset to complete

This commit adds a polling loop in vp_vdpa_reset() to wait until
device_status reads back 0 after writing 0.

> diff --git a/drivers/vdpa/virtio_pci/vp_vdpa.c b/drivers/vdpa/virtio_pci/=
vp_vdpa.c
> index 646efd9384fba..eba82ff253ea3 100644
> --- a/drivers/vdpa/virtio_pci/vp_vdpa.c
> +++ b/drivers/vdpa/virtio_pci/vp_vdpa.c

[ ... ]

> @@ -236,6 +237,9 @@ static int vp_vdpa_reset(struct vdpa_device *vdpa)
>  	u8 s =3D vp_vdpa_get_status(vdpa);
> =20
>  	vp_modern_set_status(mdev, 0);
> +	/* Wait for the reset to complete */
> +	while (vp_modern_get_status(mdev))
> +		fsleep(1000);
> =20
>  	if (s & VIRTIO_CONFIG_S_DRIVER_OK)
>  		vp_vdpa_free_irq(vp_vdpa);

[Severity: High]
Can this loop hang indefinitely when the PCI device is surprise-removed?

After surprise removal, MMIO reads in vp_modern_get_status() return 0xff,
which never satisfies the exit condition.  The uninterruptible loop then
spins forever without reaching vp_vdpa_free_irq().

Because PCI hot-unplug reaches vp_vdpa_reset() through vp_vdpa_remove() ->
vdpa_mgmtdev_unregister() -> vdpa_reset() while holding the global
vdpa_dev_lock and vdev->cf_lock for write, this hang permanently deadlocks
host-wide vDPA management and PCI removal, and skips the rest of teardown.

Unlike vp_reset(), vdpa_config_ops.reset returns an int.  Checking for
0xff or !pci_device_is_present(mdev->pci_dev) and bounding the wait with a
timeout while still calling vp_vdpa_free_irq() would avoid this deadlock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203152530.1953=
781-2-oss.patchbox@gmail.com?part=3D1
