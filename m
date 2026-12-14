Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260525;
	b=FLs1okQi8GrFPnpya9S0etnm8qVsWvzeWFlp9OCSEKna6O6aL6fUkQ7kRR3ug/jd+tzT
	 KynEjYD0hnteF3rLaXBvckaAnqD/kSWy1/Jd0UnZIH9BtlIY8lodnLkiCoG0IYdwvNAQ+
	 aQPMexCwJ3zdMErSsDoVboxbBOiFzqzmJa1ZGvKDidOXQ5f8gZI7lRlOwgjDi7TswJzxA
	 QzjjKsgPpn4TknCUtAJc270BmuZXjYSncc02jGVdcA3Sp50Yy9wEJpcfhfVBIrqEEUwxw
	 ZnCQ/aSsTzS85z2iuX+xqX2YjLdkSgyH+ZBW+49zP9GFiFDJlRtHZl4NVrQ3KSSthpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260525;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jWrQsX+RtTEfHRqHv5SsBtNh1Q6iB38mc9eu3k1KLjI=;
	b=X/PUPcsh8fmJ21sOhdoZhjQJohMT2ishBoOXdeAX2anwK9OWKt9l1vMcWPiqAueSVwNX
	 /VNsg8jl1L2kdrU2hKoyiH6PAiL3eTl2d4H/H8/pRJGYnChASRZCgwefDN7I2/8lKJkCO
	 nkmw+ozvMNjr7AttkxGphEIDCYHTT+o21y3kXVvGBDN1qygvfbU7UKw/jayRm8BdDOWbJ
	 UWir0ToK6pfWHkWqfSAYM6LPu588yghtPrhdG8qnE5upPPKknm+5poV0RSEvSxFTZAbjD
	 nCZSLu2EzgSpuMmHu1NEo75H8peSY5Vz7vwyFEhfbyfRsiwBGN4QvFTXmofeUGhal7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vuqpq4Bg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA2FA606A329
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 15:02:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vuqpq4Bg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49B3A1F01568;
	Mon, 14 Dec 2026 15:02:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797260525;
	bh=jWrQsX+RtTEfHRqHv5SsBtNh1Q6iB38mc9eu3k1KLjI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vuqpq4BgyuxI0jS3rrNfBLeiqqasiIFx2FwQUVRwNRu++B0++FZ6ViU4wZhh8s156
	 RbOPk1o2HLfSMCr0qCENQgh2fNBNKc/YtJYP7DjqaWvw+Vp/FrhynPbYCn4V2O5LeC
	 kadzrnT0pZBsJ7UWIQjs7aBqi57OHLEzf07ERyHMGyV2PN4vW6phVkvz0rnIdAQGve
	 fGJJuKrZxhqMAPrB+yCdWYskc+mhgjrz+aSA3cE3J9TdO4vpl4HD0Le5az/Cc4c2wA
	 WUdRr8ryKKs8u76jGu9lkrH/sEUr+EuyDdzjQwNPV134O80YWem2xSa8eGvI8omWdM
	 iE+c6gkRC+Xsg==
Message-ID: <sashiko-outbox-268799@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] vduse: avoid leaking IOVA domains on vdpa_dev_add()
 re-add
Reply-To: sashiko-reviews@lists.linux.dev
To: "lite luna" <NicoleBarnes6102@outlook.com>
Cc: =?utf-8?b?dmlydHVhbGl6YXRpb25AbGlzdHMubGludXguZGV2?= <virtualization@lists.linux.dev>, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <DM5PR20MB2134EA379260F9395F875A71D2502@DM5PR20MB2134.namprd20.prod.outlook.com>
References: <DM5PR20MB2134EA379260F9395F875A71D2502@DM5PR20MB2134.namprd20.prod.outlook.com>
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
Date: Mon, 14 Dec 2026 15:02:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] vduse: stale IOTLB entries on vdpa_dev_add() reuse cause FD
  leak and page UAF
--

commit e227fe969bf556b7f51d1b5c507ed2c1ceac38cf
Author: luna lite <nicolebarnes6102@outlook.com>

vduse: avoid leaking IOVA domains on vdpa_dev_add() re-add

This commit skips creating new per-ASID IOVA domains in vdpa_dev_add()
when dev->as[0].domain is already populated, and tracks whether it
created them so registration failure only destroys newly created
domains.

> diff --git a/drivers/vdpa/vdpa_user/vduse_dev.c b/drivers/vdpa/vdpa_user/=
vduse_dev.c
> index f953353b50b4a..93ece217cb20b 100644
> --- a/drivers/vdpa/vdpa_user/vduse_dev.c
> +++ b/drivers/vdpa/vdpa_user/vduse_dev.c

[ ... ]

> @@ -2599,18 +2600,18 @@ static int vdpa_dev_add(struct vdpa_mgmt_dev *mde=
v, const char *name,
>  		return ret;
> =20
>  	mutex_lock(&dev->domain_lock);
> -	ret =3D 0;
> -
> -	domain_bounce_size =3D dev->bounce_size / dev->nas;
> -	for (i =3D 0; i < dev->nas; ++i) {
> -		dev->as[i].domain =3D vduse_domain_create(VDUSE_IOVA_SIZE - 1,
> -							domain_bounce_size);
> -		if (!dev->as[i].domain) {
> -			ret =3D -ENOMEM;
> -			goto err;
> +	if (!dev->as[0].domain) {
> +		domain_bounce_size =3D dev->bounce_size / dev->nas;
> +		for (i =3D 0; i < dev->nas; ++i) {
> +			dev->as[i].domain =3D vduse_domain_create(VDUSE_IOVA_SIZE - 1,
> +								domain_bounce_size);
> +			if (!dev->as[i].domain) {
> +				ret =3D -ENOMEM;
> +				goto err;
> +			}
>  		}
> +		domains_created =3D true;
>  	}
> -
>  	mutex_unlock(&dev->domain_lock);

[Severity: High]
Can reusing existing dev->as[i].domain instances leave stale entries in
domain->iotlb from a previous vhost_vdpa session?

When a vhost_vdpa guest maps memory via vduse_vdpa_set_map() and closes
the device without unmapping, vduse_dev_reset() only clears bounce-map
entries and vhost_vdpa_remove_as() is a no-op because VDUSE implements
set_map without dma_map or reset_map.

If virtio_vdpa later binds to the re-added device and allocates coherent
memory overlapping that IOVA range, vduse_domain_free_coherent() calls
vhost_iotlb_itree_first() and deletes the stale entry (smaller start
address) instead of the coherent mapping.

free_pages_exact() then frees the physical pages while the coherent
mapping remains in domain->iotlb.  VDUSE userspace can then mmap that
IOVA and access freed kernel pages through
vduse_domain_get_coherent_page(), resulting in a use-after-free.

The stale entry also lets VDUSE userspace obtain a live file descriptor
to the prior guest's memory via VDUSE_IOTLB_GET_FD across vdpa_dev_del()
and vdpa_dev_add().  The orphaned coherent entry also keeps a
get_file(domain->file) reference, leaking the vduse_iova_domain.

Should existing domains have their stale IOTLB entries cleared when
reused here, or when the vDPA device is removed or reset?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/DM5PR20MB2134EA3792=
60F9395F875A71D2502@DM5PR20MB2134.namprd20.prod.outlook.com?part=3D1
