Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796774320;
	b=Mf+piCXcSCb5YopTG/O+3h/15AtWc7GH/zxhogIatoNoInnhccip2hcECnl1k2+OSIsp
	 gD6sH5UM68uSP3wpoNXxK8xgJs8sBKFje5uznkJq9euO7W8cg0elhYbJavNUrys3NKS0F
	 Zw1923e7xS6HsHBc0VitLWJw4pJi2AkXa8GCrf+nQLDoq5a9jq1bVF2MnzlNmu0FAiukq
	 Vi7iT27fQCWi7qOMKttA0j5lrDkfUJjYd+mqn5+nr+8T/r+b43+FxeXGNAx5LTe5qK7sh
	 HCC77+NFq6/GxQhx3KNzqKiQVvSVONBXkzBGfoisCP4Nok6uz0LUIMhuq2uQfYsMbzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774320;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x3PuC58KClm9ZCG9ouGbugqh2m5jDRhGAWWCxJnoNrI=;
	b=YHW48fwQ3d8yTIMxy3+16yzkdBOH0YMdrlT+r2edDyDjhq3c3X2NMeoHpXgcw8uBdXba
	 mFn7BQnYybiqYwCoisVp3eBaVSbQoTFUbsFPxtgXnDHQBSngckL8z9fqPZpQoddi5ninc
	 j1nwFLWkmhRYJZ1RdI0GNWCi6Nq4CQLZ++3vLX8UWCE+fleZ0gZ2dDptNRGbkXRWt/f0D
	 4j3cmmXAXkUdxRHLMXH4dVMaJXTph6mduelQTzE3pbsEzaA2+9qnDQjhHSZHQcgnD1Gle
	 zccaaEq/FBtta6HCEHlxzKdCS3dOlAE5Sqf9DyJg/lAyzwMXJ8kyLv3UZ/YvL0lPOoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YFui6IUl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3760606A32D
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 23:58:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YFui6IUl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69E941F0092B;
	Tue,  8 Dec 2026 23:58:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796774320;
	bh=x3PuC58KClm9ZCG9ouGbugqh2m5jDRhGAWWCxJnoNrI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YFui6IUl4LQCL8IOprcJnd40Ly1dhoOW6PsUqgnNt4MQW/6FhEZ/v/AnkZbAzm5aj
	 bBSmM2zcHT860pK/rsU2CxoskxIDCF6tghGUPMfIXU/pWyEWSDQYySEKuK7huAcitX
	 Yzt+3fWJwREWlyE5DIMJbLIOqMGP6EmsYQ/h2Tzhmv5lpyW2GHAFTBq/1WIGNYrO9T
	 Xpug4EGl/IzcYNOBD3CK8aMAf1hcnCIyDgSY0XslUA15BLWlATca8lkMAHZQvqWVEj
	 GGH4RCtykK1ONp9oeOoV8/712UaRxz9pU05f+3Miz1KVZUc/wvD/pc+ZFw9mcHT5ix
	 JvHcNqEqvVf/g==
Message-ID: <sashiko-outbox-257697@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] virtio_pci: clear vqs[] on error in
 vp_find_vqs_{msix,intx}()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Elkin Cruz" <elkin@google.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261208234408.1910503-1-elkin@google.com>
References: <20261208234408.1910503-1-elkin@google.com>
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
Date: Tue, 08 Dec 2026 23:58:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] virtio: clear vqs[] on error in virtio_find_vqs() for all
  transports
--

commit 38412232e0695a62902a36235ab5be9feb08fc5c
Author: Elkin Cruz <elkin@google.com>

virtio_pci: clear vqs[] on error in vp_find_vqs_{msix,intx}()

This commit stages each virtqueue pointer in a local variable before storing
it into vqs[] in vp_find_vqs_msix() and vp_find_vqs_intx(), and clears the
populated vqs[] slots to NULL on error after calling vp_del_vqs().

> diff --git a/drivers/virtio/virtio_pci_common.c b/drivers/virtio/virtio_p=
ci_common.c
> index 79d3395f37050..fb68c7cb74779 100644
> --- a/drivers/virtio/virtio_pci_common.c
> +++ b/drivers/virtio/virtio_pci_common.c

[ ... ]

> @@ -457,6 +459,8 @@ static int vp_find_vqs_msix(struct virtio_device *vde=
v, unsigned int nvqs,
> =20
>  error_find:
>  	vp_del_vqs(vdev);
> +	while (--i >=3D 0)
> +		vqs[i] =3D NULL;
>  	return err;
>  }

[ ... ]

> @@ -518,6 +523,8 @@ static int vp_find_vqs_intx(struct virtio_device *vde=
v, unsigned int nvqs,
>  	return 0;
>  out_del_vqs:
>  	vp_del_vqs(vdev);
> +	while (--i >=3D 0)
> +		vqs[i] =3D NULL;
>  	return err;
>  }

[Severity: Medium]
Should vqs[] be cleared on error centrally in virtio_find_vqs() instead of
only in virtio_pci?

Other virtio transports, such as vm_find_vqs() in
drivers/virtio/virtio_mmio.c and virtio_vdpa_find_vqs() in
drivers/virtio/virtio_vdpa.c, still write ERR_PTR() into vqs[i] and leave
freed virtqueue pointers in vqs[0..i-1] on failure.

On virtio_mmio, which also supports PM freeze/restore, a failed
vm_find_vqs() during virtio_can_restore() still leaves virtio_can_del_vq()
passing an ERR_PTR() or freed virtqueue to virtqueue_detach_unused_buf() on
a later remove or freeze.

The partial while (--i >=3D 0) loop also duplicates the unwind logic across
the MSI-X and INTx paths and leaves vqs[i..nvqs-1] untouched on early
failures if a caller did not pre-zero the array.

virtio_find_vqs() in include/linux/virtio_config.h is the sole caller of
vdev->config->find_vqs() in the kernel, so clearing vqs[0..nvqs-1] there on
error would fix all transports and early failure paths uniformly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208234408.1910=
503-1-elkin@google.com?part=3D1
