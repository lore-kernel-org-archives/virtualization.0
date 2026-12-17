Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525813;
	b=4ooMCEUhRnNFlhka5v9jAyINpqJiC31+vVHnhPnVmbUyBj1L8onBJdbC9cEbRQQoWQA2
	 X/UvqvyCNlO/wVCfpo6Ml4D2Fbtun1rhVpzsW/xvEa9z1UBH1VUP8gIXU4ZqaEvjSJKLf
	 REWsp5RT4SqTWfoq6SlOVONdtuJAj80fVeejVCmTauPdT0gsx+CnvPcrvmC8P30YS23mc
	 HFcRqyrHBcEa7mYm77caCFKelT3RJwmDl3tq7ICqHu6TpAh74rQJwhIAHfUHTOPyCiB/I
	 GyyLRVr4BFG6Rie82VA9Eo1f6dHBjksDekb2DdfoJRJ0FQ0xEM0E9TyQ2ErXskt41nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525813;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=emBHp6wl4+9w1H0sdLy5Molp7Raxtlqw1ZJwFQZcL7g=;
	b=i1HxZ9UAL2wDDCO3K/166CIhOLNPWHDqUrsmU81mM6obQdEdHUT057rbPt3kzbaWzE9T
	 YhLomVdvxNUFG6vz+MYzbg90k7KLIBEdBt71O4loNg0HdY+XrefJIAwipsyUtdP0WHwrR
	 CwMRQwoXbo08+rD6OvZViUhXB4nehFx5PX3Hc6T+R9Bxb9zzNxjfDIZLSJ/oAVyM+P9TZ
	 uX2sTz9UIsK/DjnaMH5mBTX0RCGrKq+ANzQCGTNdLhDcJnkw0+CKdgSVAP2JtKRFzWKOR
	 7yqquhH62wXeDaRdXJa0J3ZZZq3caCm2c+Yx3xz7LH5VVLDjH2RUkIGpjowFoZMJ4Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EKtyjb5t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A44606A31D
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:43:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EKtyjb5t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B3C71F000DA;
	Thu, 17 Dec 2026 16:43:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797525813;
	bh=emBHp6wl4+9w1H0sdLy5Molp7Raxtlqw1ZJwFQZcL7g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EKtyjb5tsVRBPZkujzRCo4TPxnvaSVn8+Nz8Krfc7EvhJiXIzeVuYx4gbfVLBeybh
	 KDTr2JNxCLlg3RhGx3OErgbVKurgIuS7dpeEwppbuTGj7Xwx5rfIveY2/vFTWqs4ot
	 kx0TB9sN1cuPguVsDA/ep1Ckn/M3MPV9UcW8dQJ3bYzyPH4uvZDwVNjFzq1DClWuVi
	 UWUZCI9CtguCSF4GDm8ejbOLAytwAbx4L2lqlzqo2OUfgKGnLf9+yjwp62TfPN0ZBB
	 Vm4JApX3cNtTtv52ms/g/47sScfk7XuwP0geLqXwlvvomq8Lqh4wPAd+tad6zzsrc4
	 zZeOKrJVy27lg==
Message-ID: <sashiko-outbox-275684@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 01/14] virtio_pci: report the length actually mapped
 for a capability
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jasper Wise" <jaspwise@amazon.co.uk>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261217161924.1174113-2-jaspwise@amazon.co.uk>
References: <20261217161924.1174113-1-jaspwise@amazon.co.uk>
 <20261217161924.1174113-2-jaspwise@amazon.co.uk>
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
Date: Thu, 17 Dec 2026 16:43:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] virtio_pci: vp_modern_map_capability() clamps length to 0 at
  BAR end
--

commit 25de2b4065821c61e7006d14656b30108e5fa805
Author: Jasper Wise <jaspwise@amazon.co.uk>

virtio_pci: report the length actually mapped for a capability

This commit clamps the capability length in vp_modern_map_capability() to
the remaining bytes of the BAR and writes *len after the BAR range check.

> diff --git a/drivers/virtio/virtio_pci_modern_dev.c b/drivers/virtio/virt=
io_pci_modern_dev.c
> index 413a8c3534638..062053f516bd7 100644
> --- a/drivers/virtio/virtio_pci_modern_dev.c
> +++ b/drivers/virtio/virtio_pci_modern_dev.c

[ ... ]

> @@ -78,9 +79,6 @@ vp_modern_map_capability(struct virtio_pci_modern_devic=
e *mdev, int off,
>  	if (length > size)
>  		length =3D size;
> =20
> -	if (len)
> -		*len =3D length;
> -
>  	if (minlen + offset < minlen ||
>  	    minlen + offset > pci_resource_len(dev, bar)) {
>  		dev_err(&dev->dev,
> @@ -91,6 +89,14 @@ vp_modern_map_capability(struct virtio_pci_modern_devi=
ce *mdev, int off,
>  		return NULL;
>  	}
> =20
> +	/* pci_iomap_range() maps no further than the end of the BAR. */
> +	remaining =3D pci_resource_len(dev, bar) - offset;
> +	if (length > remaining)
> +		length =3D remaining;
> +
> +	if (len)
> +		*len =3D length;
> +
>  	p =3D pci_iomap_range(dev, bar, offset, length);

[Severity: Medium]
Can this clamp length to 0 when offset equals pci_resource_len(dev, bar)?

When vp_modern_probe() maps VIRTIO_PCI_CAP_DEVICE_CFG with minlen =3D 0, a
device reporting length > 0 and offset equal to the BAR size passes the
range check with remaining =3D=3D 0.  This clamps length to 0, stores
mdev->device_len =3D 0, and calls pci_iomap_range() with maxlen =3D 0.

On s390, pci_iomap_range() in arch/s390/pci/pci.c does not reject
offset >=3D pci_resource_len(pdev, bar) and returns a non-NULL pointer.
Probe then installs virtio_pci_config_ops with mdev->device_len =3D=3D 0,
and vp_get() or vp_set() hits BUG_ON(offset + len > mdev->device_len).

Rejecting !remaining (or checking offset >=3D pci_resource_len(dev, bar))
before clamping avoids passing a zero length to pci_iomap_range() and
fails probe cleanly on s390 as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217161924.1174=
113-1-jaspwise@amazon.co.uk?part=3D1
