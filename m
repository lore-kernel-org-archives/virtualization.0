Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796562261;
	b=h+d4XRMBf90QK5GwERJyyuqrJmGRupbALsWTY5Oa0kJPMnabQhtqGi0cVS+jG9/9sEzP
	 FZq/3e2RYHN5vcCQsasQo2mlN1FQFdDLc1RAq/dU2dg5tgNh62ckNC81oF7NonAq+ZPfb
	 vQJV/+BIUJU1FdTT4S3egSpxNd202dZE3eeH4A+l/F15CF8M+uXEaCSsIRxEaED0fH0OU
	 AQ67P2LyPGk81vM0MxLtVstbh2T5R9KCMic/nwTXiVkOKkjKeT89taqRAdjRgvtu5So6P
	 4pUVOu9V8a1DwKki9YD+PwRS26ewWT8aaOPLdYGyjT39e4cp50TMWQjgWntyKQCrLdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796562261;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=nQeIySjTJeiJp3Q9V9yk0XpQGOPBsI8OVHzyYY0qrBg=;
	b=Za3pvsaLMCnGBQQ8z/Ubd3kmAX8gksLr9B8IOAIiNUzutceCgFaNsGS7H0fA6OFnF776
	 HEwXM5Dl0fi+x1D/NjLaD0yhiAiHL4CpTL81B1Whri+zj7oOZQexV4fJjQMGV+Tt3fzOe
	 Jue0GTMvCAx5QX+IC12Z1x5+zWsXgeLTnKdyHAh9sP2G1YDW6wjdm9pZOaqM458d7AOJS
	 khlr+Wp7x1GlxNkYlOaLpxkpUszsATsaHmydAEB0CJFeeLLx+DK7fk2rN3NBsTuA5ayrJ
	 gqK3nM9p8YVN/VzEuI2Klf+cSPdfcZJBiXERxhFIsjGK1+ar4cLH6NR7V3vYOEiR0Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+bKo+3x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24BF7606A33F;
	Sun,  6 Dec 2026 13:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+bKo+3x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75BB71F0092B;
	Sun,  6 Dec 2026 13:04:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796562260;
	bh=nQeIySjTJeiJp3Q9V9yk0XpQGOPBsI8OVHzyYY0qrBg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G+bKo+3xO3abIpUYA/3/Q4eCE5hm/75xGFqETUvwb2KXoK/Mg+eVGkBBBeqOsqPNN
	 VhVTV2A/KdQr/ww+V+hL4FPad36+prncgbam4L59cXhZUJwD3lPeQjQehroXu5TG+w
	 PZHeIrIdZDYIFYM2MU8c0RpMclX1f/qvFLep3txs1FV+T3QwXGn3LvUWPUgyvuZ5fP
	 /n0Dl7GLglaLmkIMFD+Adepi4ho/jckwIfKXh5P7XDynTAWLw76sbNbeBOYxJ1hFSk
	 03ngCm53htNAjdIQtaC9kHq3VX2sNEPrjQ9606Mju7hxg8xUAm+XFLaYIfXVWun4Cj
	 gJBsqS7+ROO0A==
Message-ID: <sashiko-outbox-252437@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 8/9] vfio/pci: Add per-BAR excluded ranges and put
 the MSI-X table on them
Reply-To: sashiko-reviews@lists.linux.dev
To: mhonap@nvidia.com
Cc: kvm@vger.kernel.org, virtualization@lists.linux.dev, dri-devel@lists.freedesktop.org, linux-cxl@vger.kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261206123843.1727988-9-mhonap@nvidia.com>
References: <20261206123843.1727988-1-mhonap@nvidia.com>
 <20261206123843.1727988-9-mhonap@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 13:04:20 +0000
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
- [Low] vfio/pci: vfio_pci_core_add_excluded_range() accesses private
  refcount
--

commit b87b2e852f0275eb6075e14599432a2e4d3e5ec1
Author: Manish Honap <mhonap@nvidia.com>

vfio/pci: Add per-BAR excluded ranges and put the MSI-X table on them

This commit adds per-BAR sorted lists of excluded ranges to
struct vfio_pci_core_device and populates them with the MSI-X table
location during vfio_pci_core_init_dev() instead of on each open.

> diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci=
_core.c
> index 92887de0c83cb..84d178d72bcf0 100644
> --- a/drivers/vfio/pci/vfio_pci_core.c
> +++ b/drivers/vfio/pci/vfio_pci_core.c

[ ... ]

> @@ -2165,6 +2149,117 @@ static void vfio_pci_vga_uninit(struct vfio_pci_c=
ore_device *vdev)
>  					      VGA_RSRC_LEGACY_MEM);
>  }
> =20
> +/**
> + * vfio_pci_core_add_excluded_range() - Exclude a BAR sub-range from rea=
d and write
> + * @vdev: vfio PCI device
> + * @bar: BAR index, below PCI_STD_NUM_BARS
> + * @start: offset of the range in @bar
> + * @size: length of the range in bytes
> + * @flags: VFIO_PCI_EXCLUDE_* accesses the range is excluded from
> + *
> + * Ranges on one BAR do not overlap and lie inside the BAR.
> + *
> + * Return: 0, -EINVAL for an invalid or overlapping range, -EBUSY once t=
he
> + * device is registered with vfio, or -ENOMEM.
> + */
> +static int vfio_pci_core_add_excluded_range(struct vfio_pci_core_device =
*vdev,
> +					    int bar, u64 start, u64 size,
> +					    u32 flags)
> +{
> +	const u32 valid =3D VFIO_PCI_EXCLUDE_READ | VFIO_PCI_EXCLUDE_WRITE;
> +	struct vfio_pci_excluded_range *x, *pos;
> +	struct range r, bar_range;
> +	u64 bar_len, end;
> +
> +	if (WARN_ON_ONCE(refcount_read(&vdev->vdev.refcount)))
> +		return -EBUSY;

[Severity: Low]
Should vfio_pci_core_add_excluded_range() avoid reading vdev->vdev.refcount
directly?  In include/linux/vfio.h, refcount is declared under the "Members
below here are private, not for driver use" boundary in struct vfio_device,
and is otherwise only touched by VFIO core in drivers/vfio/vfio_main.c.

Reading device->refcount also does not strictly match the documented
"-EBUSY once the device is registered with vfio" contract: in
vfio_main.c, __vfio_register_dev() adds the device before setting
refcount to 1, and vfio_unregister_group_dev() drops it back to 0.

Tracking registration state on struct vfio_pci_core_device (for example in
vfio_pci_core_register_device()) or exposing a VFIO core helper would avoid
reaching into private struct vfio_device fields.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206123843.1727=
988-1-mhonap@nvidia.com?part=3D8
