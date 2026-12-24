Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114127;
	b=IbNnDG36HW8Qhu8gzZL53w3fzbbAUYSzZbLXazBYRWOcbS39Uas3o20ZNhTT53pAEnBc
	 wJCDr0GQ1tAfKv0S8hTXIHPDLUx0sd2/gadC6BBRYut2K5FLmzDDutbElLxf1DwdbtBxG
	 qXO8Rt2bfsvFYqLAFQIV04BjntwFuUPEzHoGqS3FEhJvbnqZyajSnby+xmNybv19hKLIU
	 H3iNz9rfBnGTPJdEuQYZFqH8y39z1YGroq31eZAZLzqV1VpuHmgwY6sTNBFkJrEd6PNyp
	 xduaYBYvohx3Ud9nv/awsvx7LfHxodyC97UId6BSjDMDNK1UV0JGjRvJniZBbGYAvow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114127;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tHW5VKdeVllBiGrY0VDr6Jva7JrX+H21dbede72valo=;
	b=nDNwNVFh6LMivNdo8z0vp9xZgehVIPGBuyvXe6u5eRe8S6O8rehsL0dKg8+TnrgAb7aN
	 LeijhRyHg5b2FBAey2DtwUZ5ROyYSOjgZSO6wVj0chnyjxtEVNZBdeanfUSgs0JO8linu
	 3hu3F3RO+MDM72FSFIAciTBAVuSlsy+vjAlmtbOw58W63bX7igd9OIZSrP0Km3d8RBLHP
	 C3lUHanREjJUDTTqBRSn79QpM8N3zLCtrS8HwrEXjhj1JfrEUdHVubQOC769indbTf1E7
	 2yRo1gez4Pf8yHJe788pGoVgoAMqIB/YSnUQoVwBC4DmebGKA6ABX9hN93boQXWrSiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O4bUD1ul;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E382606A31A;
	Thu, 24 Dec 2026 12:08:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O4bUD1ul
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89F0A1F000D9;
	Thu, 24 Dec 2026 12:08:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114127;
	bh=tHW5VKdeVllBiGrY0VDr6Jva7JrX+H21dbede72valo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O4bUD1ulQIozJR9BUNbzj/EjzzfGx1Q69I78HusehM9pcHOHjzfpfG1JvJ9ZhjagR
	 DeQ+6twFUE9m9tZVXEtZuXeD9wQ4d/TzVi/daOS3ckoSvgkNXR3/nXMFqjZB6/PpTy
	 Cs9T4sGpprrLlQysREz0gS0B5N+HuY3JjBETVIq45f2r02e2wx7aQD4uYHAoM7QzZr
	 2dZ5dT/V7mUkI6xymgxEZs0G6TJubhPBmhqzrDS6qvdZ9hVe/zFS5oyelb9A2M8H38
	 e+VjU1fBgShYpg83AxBd872HNe5GwehW2rg/itULozPXDS+tuO3FDdbwvsF/SYtZ6/
	 GWRO2/xAw6ktw==
Message-ID: <sashiko-outbox-287271@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 4/4] iommu/of: Add support for "iommu-ranges" on a
 device node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vikash Garodia" <vikash.garodia@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, devicetree@vger.kernel.org, kvm@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261224-add_iommu_ranges-v9-4-9bf2b7ef71c7@oss.qualcomm.com>
References: <20261224-add_iommu_ranges-v9-0-9bf2b7ef71c7@oss.qualcomm.com>
 <20261224-add_iommu_ranges-v9-4-9bf2b7ef71c7@oss.qualcomm.com>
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
Date: Thu, 24 Dec 2026 12:08:46 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] iommu/of: of_iommu_derive_resv_regions() translates IOVAs via
  dma-ranges
- [Medium] iommu/of: off-by-one trailing reserved region omits
  PHYS_ADDR_MAX
- [Medium] iommu/of: OOB read on truncated iommu-ranges in
  of_iommu_derive_resv_regions()
--

commit 173e127d7ba5b96fa4550209128df8025ead9eaa
Author: Vikash Garodia <vikash.garodia@oss.qualcomm.com>

iommu/of: Add support for "iommu-ranges" on a device node

This commit adds of_iommu_derive_resv_regions() to parse the "iommu-ranges"
property on a device node and derive reserved IOMMU regions for all IOVA
ranges outside of them.

Link: https://lore.kernel.org/all/CAL_JsqLGOz7Fh=3DAsM+g84=3DUko10YXU4QN1bu=
ApD3CJMkOmsebA@mail.gmail.com/

> diff --git a/drivers/iommu/of_iommu.c b/drivers/iommu/of_iommu.c
> index 6675fc900e6c2..32f91c1c8125f 100644
> --- a/drivers/iommu/of_iommu.c
> +++ b/drivers/iommu/of_iommu.c
> @@ -190,6 +190,108 @@ iommu_resv_region_get_type(struct device *dev,

[ ... ]

> +static void of_iommu_derive_resv_regions(struct device *dev, struct list=
_head *list)
> +{

[ ... ]

> +	maps =3D of_get_property(dev->of_node, "iommu-ranges", &size);
> +	if (!maps)
> +		return;
> +
> +	end =3D maps + size / sizeof(__be32);
> +
> +	while (maps < end) {
> +		phys_addr_t iova, iova_end;
> +		resource_size_t length;
> +
> +		maps =3D of_translate_dma_region(dev->of_node, maps, &iova, &length);

[Severity: High]
Should this read raw address and size cells instead of calling
of_translate_dma_region()?

of_translate_dma_region() calls of_translate_dma_address(), which
translates through ancestor dma-ranges into CPU physical address space.
iommu-ranges describes device-local IOVAs rather than CPU physical
addresses, and parent dma-ranges does not apply to IOMMU masters.

On DTs with a windowed or offset ancestor dma-ranges (for example in
qcom/sm8550.dtsi or mediatek/mt8186.dtsi), valid IOVAs either fail with
OF_BAD_ADDR and abort all reservations, or get shifted so the wrong
IOVA ranges are reserved.

[Severity: Medium]
Can a truncated iommu-ranges property cause an out-of-bounds read here?

The loop only checks maps < end, but of_translate_dma_region() takes no
buffer bound and unconditionally reads na + ns cells.  If fewer than
na + ns cells remain, it reads past the end of the property buffer and
silently adds a range built from out-of-bounds memory.

A 1-to-3-byte property also truncates size / sizeof(__be32) to zero and
is silently ignored.  Verifying that size is a non-zero multiple of
(na + ns) * sizeof(__be32) before looping would prevent reading past
the property.

[ ... ]

> +		if (pos->end >=3D PHYS_ADDR_MAX - 1)
> +			goto exit;
> +
> +		if (pos->end >=3D next)
> +			next =3D pos->end + 1;
> +
> +		list_del(&pos->node);
> +		kfree(pos);
> +	}
> +
> +	region =3D iommu_alloc_resv_region(next, PHYS_ADDR_MAX - next, 0,
> +					 IOMMU_RESV_RESERVED, GFP_KERNEL);

[Severity: Medium]
Does the trailing reserved region leave PHYS_ADDR_MAX unreserved?

Consumers of struct iommu_resv_region compute the inclusive end as
start + length - 1, so length PHYS_ADDR_MAX - next ends at
PHYS_ADDR_MAX - 1, and exiting on pos->end >=3D PHYS_ADDR_MAX - 1
likewise skips the last byte.

On IOMMUs with aperture_end equal to PHYS_ADDR_MAX, VFIO and iommufd
then expose a bogus 1-byte usable IOVA range
[PHYS_ADDR_MAX, PHYS_ADDR_MAX] to userspace.

Using PHYS_ADDR_MAX - next + 1 (and checking pos->end =3D=3D PHYS_ADDR_MAX)
fixes the boundary, though iommu_insert_resv_region() would also need
to guard top_end + 1 against unsigned wraparound.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-add_iommu_=
ranges-v9-0-9bf2b7ef71c7@oss.qualcomm.com?part=3D4
