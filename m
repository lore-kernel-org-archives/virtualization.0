Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749500;
	b=c6y98F3b/I7Q7A3Uf/lRuXSILsR/fK+J1IFWIX9BTqKCJ7KOi5QqVll5VVHwx0MIab37
	 AmrTKsJUD9eO+ly35quOs/gI1KABB0JQC77915pxCOlqwGTgghutoHkxefdYPu6DTIghD
	 CSMXlzicJv/Y82s++f/xvrTKzA4HIWYzeKjcEDn8uZYZ8rJCbkbaQZSnKG5RfHVqhveTE
	 56xs14Dd4POWMmReQm85OUEnbu4Apntjx7nbWO57LlXwUhZzsPTnoO6Quw16klW0QV883
	 lZ9FgltQitx6Nxl2ncO6q0RJbU3f+UXs/5wKevWaHJdwhV9LzIxsHnYwCdfYbuje8+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749500;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=haQWAiRuI6to2fjpJk/hDOKm+g2y/wUuOCngjQF3bi8=;
	b=UVk5RwpK9cfBupkA7WI8OnQJTY1c83XWFPTLd1si8J0mGgE43pvKiAy7RzeK8jGeL8c5
	 X986eZCLC2flDiW1pdwGg6sVhmDmHP6eXIBWqN0XDWqBjfWKTga/CTrs9znwuOW5CjqgS
	 93Faz0K78yMbximXOQcHlDONSMiuuYicFYsmK+B1mpK+sTMZKGqgwcZ0VjRBgVpTocHja
	 gh6Fo00XMN9UikWGtdYTb+nEoEzQokK/8nzp1X+ESPU+ld39FC3dcM8FX5MtTBOJLDyEY
	 sGwckwnof1Phq+85xNAQ6njsHtCdydwjV4jDepP/sgt97xuXUBVzyNiynPbGV/70h6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWvW3tDS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68E58606A31D
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 17:05:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWvW3tDS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6AF61F0092B;
	Tue,  8 Dec 2026 17:04:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749500;
	bh=haQWAiRuI6to2fjpJk/hDOKm+g2y/wUuOCngjQF3bi8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZWvW3tDSsH80b38s+cmHJFLWFinf98F9ZeBpvwzPgUtE8qpOgu9qMJ6h3uMkxHQUy
	 BiwQBihe7xgW0mcFl3+ZoWeqinDE2v7ctJEm9ELsObKIKAoVIsQ2x7eKlQHQ7TdwBx
	 Rv9vhkq7Crm1LfiHDqFXPJzOnGSq+6EgkpyPiW165z8kIUfD49NovtXN4NUeRi+NnI
	 9kaVdN079EOOQX7KxS0doRNO8+LA5qg7MT4JnlwB4Yk1FWeDIHVQIxhVJvLc9pKtXn
	 /S/gvx0NCgZ/ULEWt1GDMkYr/FuYsxePUGQ8ajBv3w8k2YDA6Prp+wZeXQ1A/dsRrW
	 67MvgIEljAXEg==
Message-ID: <sashiko-outbox-257136@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] virtio-pci: validate admin virtqueue range
Reply-To: sashiko-reviews@lists.linux.dev
To: annie <pulpannie@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261208165511.16525-1-pulpannie@gmail.com>
References: <20261208165511.16525-1-pulpannie@gmail.com>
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
Date: Tue, 08 Dec 2026 17:04:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] virtio-pci: post-loop admin vq alias check crashes in
  vp_del_vqs()
--

commit 92fc738494f8094979d070150487109df8b22aab
Author: Hyokyung Kim <pulpannie@gmail.com>

virtio-pci: validate admin virtqueue range

This commit validates the device-provided admin virtqueue range in
vp_avq_index() and rejects an admin queue that aliases a regular virtqueue
after the regular queue setup loop in vp_find_vqs_msix() and
vp_find_vqs_intx().

> diff --git a/drivers/virtio/virtio_pci_common.c b/drivers/virtio/virtio_p=
ci_common.c
> index 79d3395f37050..11f4f9ee94ea5 100644
> --- a/drivers/virtio/virtio_pci_common.c
> +++ b/drivers/virtio/virtio_pci_common.c
> @@ -444,6 +444,13 @@ static int vp_find_vqs_msix(struct virtio_device *vd=
ev, unsigned int nvqs,
> =20
>  	if (!avq_num)
>  		return 0;
> +	if (avq->vq_index < queue_idx) {
> +		dev_err(&vdev->dev,
> +			"admin virtqueue %u aliases regular virtqueue\n",
> +			avq->vq_index);
> +		err =3D -EINVAL;
> +		goto error_find;
> +	}
>  	sprintf(avq->name, "avq.%u", avq->vq_index);
>  	vq =3D vp_find_one_vq_msix(vdev, avq->vq_index, vp_modern_avq_done,
>  				 avq->name, false, true, &allocated_vectors,

[Severity: High]
Can this error path crash in vp_del_vqs() on a NULL or dangling
vp_dev->admin_vq.info?

By the time this check runs, avq->vq_index is already set and the loop has
created a regular virtqueue at that index.  This happens even with a static
num_queues =3D=3D admin_queue_index < nvqs, because setup_vq() skips the
num_queues bound check whenever vp_is_avq() is true.

Jumping to error_find calls vp_del_vqs(), where vp_is_avq() matches that
aliased regular virtqueue and picks vp_dev->admin_vq.info instead of
vp_dev->vqs[vq->index]:

drivers/virtio/virtio_pci_common.c:vp_del_vqs() {
    ...
	list_for_each_entry_safe(vq, n, &vdev->vqs, list) {
		info =3D vp_is_avq(vdev, vq->index) ? vp_dev->admin_vq.info :
						    vp_dev->vqs[vq->index];

		if (vp_dev->per_vq_vectors) {
			int v =3D info->msix_vector;
    ...
}

On initial probe, vp_dev->admin_vq.info is NULL, causing a NULL pointer
dereference here (or in vp_del_vq() when per_vq_vectors is false).  After a
prior teardown, admin_vq.info is never cleared, so this becomes a
use-after-free and double free while leaking vp_dev->vqs[avq->vq_index].

vp_find_vqs_intx() has the same post-loop check and unwind path.  Checking
avq->vq_index against the count of non-NULL vqs_info[i].name entries before
creating any regular virtqueues, and clearing vp_dev->admin_vq.info when
freeing it, would avoid creating the aliased queue in the first place.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208165511.1652=
5-1-pulpannie@gmail.com?part=3D1
