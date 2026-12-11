Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973813;
	b=zeJA7Ft6XE5Cd96e0oX9qmSGVGvEIyR9GEzTf22VSW/Me9KoxZTUbWc7c7N+3IAnBYhn
	 XdHoaMiN3ECG2nvI0goFkXKvcuhuShJ4BjqEWQ2xeZuK9eJiNDkdqCrCW8J/HL8a68ThH
	 Oi8Na64IxC8m05U3nyAoedt4I9MayZcwyx/KucaL4seRLNOs3uE05NgVliELgyo/nN7TZ
	 agtWbg/rG0/IaBJ5t8VMnPFKSEJ/wmm9v/5ZcOvTr4jc5CbFY5R01JdAJjMZXgrm22z5M
	 zBoC75B2tnOwlm1jT5vny3dnzeVcn0OgWs2qFYVLjX1P6cMKRdAECNYXLD3xSkYND6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973813;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Zd2HOO0KYczsu04shzeSzHmQRJD/lRj130rrZdMEefY=;
	b=HFsC0RWeJrkrEu0/XGEnHkojTPFL51qGwYVsnMTx3ItE9RsDJ6xlXPWXrJRj+rClCJAO
	 WUvZOzASo7nUls0fXnAaXi92v8egtxCNGixyRzQ49AN5oJJi77oGqK3bozv1Z1vHVWhM4
	 VwCowxQp8n01KDV3M7B1cfUL2n3qmCCNkJvdZZoH+mZLePsWIdTffdgUCGXMA6OBmFSm9
	 V7Y7NfkRtO/UluV6d1QKQWxLgTPdaLMO2/nORdZtjtfnNs/5v8dXSbeAgHcttC7fNXV0U
	 E/Cc8SAuChV7U3qgWvSWUHyh1eFX8ZMMSWpPMfrlxromtNtBXOSOCfD1M6ENTo72U9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NfufgBvW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29DBE606A325
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 07:23:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NfufgBvW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F16E1F00A07;
	Fri, 11 Dec 2026 07:23:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796973812;
	bh=Zd2HOO0KYczsu04shzeSzHmQRJD/lRj130rrZdMEefY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NfufgBvWURR2NSy2Q4ApIkw0xU41sCwKLbrIXu7+7W7bwj9Mp/OXnMUMVMMWX1wMI
	 Uix8Syl8oYlBexQkw/ltd8qgDjj5519o3ZSmTPSvD+9j6QJBid7AnXQFuTyrnFOsNJ
	 QzW/mlQ2oO0XNeIoaTUoS3iUZo7COzRoO55g65vC9g5zyyFc4VjGyw/q4M03rrKreM
	 xhL/YsHczX5gh28LQmkaNH4i7cjDG+Su+dn/yRhI/r3STlXu8oIkoZBowdtGWyXaWy
	 jgNQbbH/cZm8/FU7FnJhVBbtoeUW3apDk8Ddq2aGIix3113e2sPeTdIV9OnXROgxgF
	 yQcqmQ7KHGorQ==
Message-ID: <sashiko-outbox-262768@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] virtio_blk: add fua write support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alberto Faria" <afaria@redhat.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261211070740.318433-2-afaria@redhat.com>
References: <20261211070740.318433-1-afaria@redhat.com>
 <20261211070740.318433-2-afaria@redhat.com>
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
Date: Fri, 11 Dec 2026 07:23:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] virtio_blk: hot-path virtio_has_feature() scans feature table
  per I/O
- [Low] virtio_blk: missing validate callback allows invalid FUA feature
  set
--

commit b87fd2ec33bf22f58d3c82b5b593e10f506323ac
Author: Alberto Faria <afaria@redhat.com>

virtio_blk: add fua write support

This commit adds the uapi definitions for virtio-blk request flags and
the FUA flag, and wires up FUA write support in the virtio_blk driver.

> diff --git a/drivers/block/virtio_blk.c b/drivers/block/virtio_blk.c
> index 2b462005cdb68..29773dcd3e8db 100644
> --- a/drivers/block/virtio_blk.c
> +++ b/drivers/block/virtio_blk.c
> @@ -235,6 +235,12 @@ static void virtblk_cleanup_cmd(struct request *req)
>  		kfree(bvec_virt(&req->special_vec));
>  }
> =20
> +static bool virtblk_has_fua(struct virtio_device *vdev)
> +{
> +	return virtio_has_feature(vdev, VIRTIO_BLK_F_REQ_FLAGS) &&
> +		virtio_has_feature(vdev, VIRTIO_BLK_F_REQ_FLAGS_OUT_FUA);
> +}
> +
>  static blk_status_t virtblk_setup_cmd(struct virtio_device *vdev,
>  				      struct request *req,
>  				      struct virtblk_req *vbr)
> @@ -248,7 +254,10 @@ static blk_status_t virtblk_setup_cmd(struct virtio_=
device *vdev,
>  		return BLK_STS_NOTSUPP;
> =20
>  	/* Set fields for all request types */
> -	vbr->out_hdr.ioprio =3D cpu_to_virtio32(vdev, req_get_ioprio(req));
> +	if (virtio_has_feature(vdev, VIRTIO_BLK_F_REQ_FLAGS))
> +		vbr->out_hdr.flags =3D 0;
> +	else
> +		vbr->out_hdr.ioprio =3D cpu_to_virtio32(vdev, req_get_ioprio(req));
> =20
>  	switch (req_op(req)) {
>  	case REQ_OP_READ:
> @@ -258,6 +267,9 @@ static blk_status_t virtblk_setup_cmd(struct virtio_d=
evice *vdev,
>  	case REQ_OP_WRITE:
>  		type =3D VIRTIO_BLK_T_OUT;
>  		sector =3D blk_rq_pos(req);
> +		if ((req->cmd_flags & REQ_FUA) && virtblk_has_fua(vdev))
> +			vbr->out_hdr.flags |=3D cpu_to_virtio32(vdev,
> +				BIT(VIRTIO_BLK_REQ_FLAG_OUT_FUA));
>  		break;
>  	case REQ_OP_FLUSH:
>  		type =3D VIRTIO_BLK_T_FLUSH;

[Severity: Medium]
Can calling virtio_has_feature() here add avoidable overhead to every I/O
request?

Both VIRTIO_BLK_F_REQ_FLAGS and VIRTIO_BLK_F_REQ_FLAGS_OUT_FUA are below
VIRTIO_TRANSPORT_F_START, so virtio_has_feature() calls the out-of-line
virtio_check_driver_offered_feature() to linearly scan features[].  Because
both bits sit at the end of features[], every request pays for that scan.

On FUA writes, virtblk_has_fua() re-checks VIRTIO_BLK_F_REQ_FLAGS, so the
scan runs three times per request.  Caching these negotiated feature flags
in struct virtio_blk during virtblk_probe() would avoid the hot-path cost.

[ ... ]

> @@ -1740,7 +1764,8 @@ static unsigned int features[] =3D {
>  	VIRTIO_BLK_F_RO, VIRTIO_BLK_F_BLK_SIZE,
>  	VIRTIO_BLK_F_FLUSH, VIRTIO_BLK_F_TOPOLOGY, VIRTIO_BLK_F_CONFIG_WCE,
>  	VIRTIO_BLK_F_MQ, VIRTIO_BLK_F_DISCARD, VIRTIO_BLK_F_WRITE_ZEROES,
> -	VIRTIO_BLK_F_SECURE_ERASE, VIRTIO_BLK_F_ZONED,
> +	VIRTIO_BLK_F_SECURE_ERASE, VIRTIO_BLK_F_ZONED, VIRTIO_BLK_F_REQ_FLAGS,
> +	VIRTIO_BLK_F_REQ_FLAGS_OUT_FUA,
>  };
> =20
>  static struct virtio_driver virtio_blk =3D {

[Severity: Low]
Should virtio_blk register a .validate callback to clear
VIRTIO_BLK_F_REQ_FLAGS_OUT_FUA when VIRTIO_BLK_F_REQ_FLAGS is not set?

Without .validate, virtio_dev_probe() acknowledges
VIRTIO_BLK_F_REQ_FLAGS_OUT_FUA on its own if VIRTIO_BLK_F_REQ_FLAGS is
filtered out via CONFIG_VIRTIO_DEBUG, causing a spec-compliant device to
reject FEATURES_OK and fail probe instead of cleanly disabling FUA.

Clearing VIRTIO_BLK_F_REQ_FLAGS_OUT_FUA with __virtio_clear_bit() in a
.validate callback before virtio_features_ok() would avoid negotiating an
invalid feature combination.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211070740.3184=
33-1-afaria@redhat.com?part=3D1
