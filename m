Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114189;
	b=Txpt5zpEgjDmsjOLbn/0SKWG55Bvi7Rt9LPXgwD3fW/KOVFHS4XEg/z8tVHopleMS180
	 iD4X6NccAiEGe5L6/31XNst/uxLsLjqrqfoLWCyH0sROCAEWazFNHJuGdqBWlzYFHWxoC
	 C6SvD4DXrHW2v9T/miMqNq9YKmS0DDwlWkbHSeforc0OIlxQbxvHfmzAZIAbNNVxYDaGg
	 x7wwG0UiiARz2h7f1qTAGOAlLg4Uj+cFfHVKB4GaP5tFBin7PpYC8M/ENWDhLOZdryOk5
	 PQR+iqDlCh8XL4t3ucncvI8N0aiKminPB5Ih/FHbM55KzRIHguzYAkDVURFWcD1ci4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114189;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=04fdGkDVdwgJyN8xzj8WepdICtKAZpk/KccAPciFOsY=;
	b=Z6hF0dZQ3o04pecQbpPx1Sy05YTNXBCqHVRTQjW/uEYOAg8X7XCvcZbNBv63affvZVTx
	 o8ZOh416Z2FLpMJwUebMgZtHZugKvMKHhNYh+KHfFXUWUp/8SQrInceBYvEpYqrn7eygU
	 +IB0KC3ZYUQzoiOVuKuHDnzzweNuU4lGq00ana+BPLdAIFvghl0VJbi6wDd+vCgLbBnv4
	 yjLx6H1SPQF005158swuODbGWcD/k//tfwReBrE4Crr8ZqRNQPOPxQLB0stJW9LsWvq4K
	 4FYndg2+S8zdDLV/u6vVyv2DY5bF/1Kb/PT/sOGRPe9yUmk1X9aQyNTBF/VuGY7cmQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OC3K2pIv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F9AB606A31A;
	Thu, 24 Dec 2026 12:09:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OC3K2pIv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFBD81F000D9;
	Thu, 24 Dec 2026 12:09:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114189;
	bh=04fdGkDVdwgJyN8xzj8WepdICtKAZpk/KccAPciFOsY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OC3K2pIv9tOZ9Hs59IkM2Yh+apCrEYTdeHVBFjKlFXUk6uY2QkoM1N0dVSNRUIIZv
	 ADZxpknnuVqVovJyNb38pdohf2JzRruQXjb8Q2oi3XC18tV1MZulChtdDPKsFM8BzC
	 bSWilYCa6M1rKTuVe8AP/OifYvCcYty4IyaNF2O9czleTr8aL/VUsgTVFnyqGWN5Y1
	 2zVBlTtf0QuRzYjjGpXDjWL8SS2KcwqM1RS5I3qhDFkDCfJOknFsPHctqTtdtyi7l3
	 VP+6E3b9gZ+kIZUubrFvrudY/f8JMUO1zCG42AY3x/6LyckhnIXV7m7LuldnXL4FvT
	 9WkK0oESJJUfA==
Message-ID: <sashiko-outbox-287278@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 2/4] iommu: Use resource_size_t for reserved region
 length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vikash Garodia" <vikash.garodia@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, devicetree@vger.kernel.org, kvm@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261224-add_iommu_ranges-v9-2-9bf2b7ef71c7@oss.qualcomm.com>
References: <20261224-add_iommu_ranges-v9-0-9bf2b7ef71c7@oss.qualcomm.com>
 <20261224-add_iommu_ranges-v9-2-9bf2b7ef71c7@oss.qualcomm.com>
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
Date: Thu, 24 Dec 2026 12:09:48 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] iommufd: reserved region truncation in
  iopt_table_enforce_dev_resv_regions()
- [Medium] iommu: 32-bit overflow in
  iommu_create_device_direct_mappings()
- [Low] iommu/dma: 64-bit length truncated in
  cookie_init_hw_msi_region()
--

commit 81006e1df98577cd889a5c9a26500c12a50d94d5
Author: Vikash Garodia <vikash.garodia@oss.qualcomm.com>

iommu: Use resource_size_t for reserved region length

This commit widens reserved region length fields and parameters from size_t
to resource_size_t across the IOMMU, OF, and VFIO code so regions larger
than 4GiB are not truncated on 32-bit LPAE systems.

[ ... ]

> diff --git a/drivers/iommu/virtio-iommu.c b/drivers/iommu/virtio-iommu.c
> index ec30e02048a58..3956f2cd15e86 100644
> --- a/drivers/iommu/virtio-iommu.c
> +++ b/drivers/iommu/virtio-iommu.c
> @@ -483,7 +483,7 @@ static int viommu_add_resv_mem(struct viommu_endpoint=
 *vdev,
>  			       struct virtio_iommu_probe_resv_mem *mem,
>  			       size_t len)
>  {
> -	size_t size;
> +	resource_size_t size;
>  	u64 start64, end64;
>  	phys_addr_t start, end;
>  	struct iommu_resv_region *region =3D NULL, *next;

[Severity: Low]
Can cookie_init_hw_msi_region() now truncate the length of an
IOMMU_RESV_MSI region on 32-bit LPAE?

With size widened to resource_size_t, viommu_add_resv_mem() accepts
VIRTIO_IOMMU_RESV_MEM_T_MSI regions of 4GiB or larger instead of returning
-EOVERFLOW.  iova_reserve_iommu_regions() then passes the region to
cookie_init_hw_msi_region(), which passes 64-bit (end - start) to
iova_align().

Because iova_align() takes and returns a 32-bit size_t on 32-bit LPAE,
(end - start) is truncated modulo 4GiB.  For a 4GiB MSI region, num_pages
becomes 0 and cookie_init_hw_msi_region() silently skips populating
cookie->msi_page_list while returning 0.

[ ... ]

> diff --git a/include/linux/iommu.h b/include/linux/iommu.h
> index ef5043752a365..1d8f9381a358e 100644
> --- a/include/linux/iommu.h
> +++ b/include/linux/iommu.h
> @@ -306,7 +306,7 @@ enum iommu_resv_type {
>  struct iommu_resv_region {
>  	struct list_head	list;
>  	phys_addr_t		start;
> -	size_t			length;
> +	resource_size_t		length;
>  	int			prot;
>  	enum iommu_resv_type	type;
>  	void (*free)(struct device *dev, struct iommu_resv_region *region);

[Severity: Medium]
Can iommu_create_device_direct_mappings() now overflow map_size or truncate
IOVAs on 32-bit LPAE?

drivers/iommu/iommu.c:iommu_create_device_direct_mappings() {
    ...
	dma_addr_t start, end, addr;
	size_t map_size =3D 0;
    ...
	if (!phys_addr) {
		map_size +=3D pg_size;
		continue;
	}
map_end:
	if (map_size) {
		ret =3D iommu_map(domain, addr - map_size,
				addr - map_size, map_size,
				entry->prot, GFP_KERNEL);
    ...
}

On 32-bit LPAE, entry->length, start, end, and addr are 64-bit, while
map_size remains a 32-bit size_t and iommu_map() takes a 32-bit unsigned
long iova.  For a 4GiB IOMMU_RESV_DIRECT region, map_size wraps to 0 and
skips mapping the region while returning 0, causing DMA faults.

For a region slightly larger than 4GiB (such as start =3D 0, length =3D 4Gi=
B +
4KiB), map_size wraps to 4KiB and addr - map_size truncates iova to 0 while
keeping paddr at 4GiB, programming a non-1:1 mapping.

[Severity: High]
Does widening length break reserved-region enforcement in
iopt_table_enforce_dev_resv_regions() on 32-bit LPAE?

drivers/iommu/iommufd/io_pagetable.c:iopt_table_enforce_dev_resv_regions() {
    ...
	rc =3D iopt_reserve_iova(iopt, resv->start,
			       resv->length - 1 + resv->start, dev);
    ...
}

iopt_reserve_iova() takes 32-bit unsigned long start and last on 32-bit
LPAE without skipping resv->start > ULONG_MAX or clamping last to
ULONG_MAX.  For a 4GiB reserved region starting at 0x80000000, last
truncates to 0x7fffffff, inserting an inverted [0x80000000, 0x7fffffff]
node into iopt->reserved_itree.

interval_tree_span_iter_next() then emits a hole starting at last + 1
(0x80000000), leaving the reserved range unreserved for userspace DMA.
Should iopt_table_enforce_dev_resv_regions() skip regions with
resv->start > ULONG_MAX and clamp last to ULONG_MAX?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-add_iommu_=
ranges-v9-0-9bf2b7ef71c7@oss.qualcomm.com?part=3D2
