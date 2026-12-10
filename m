Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899583;
	b=rSbDWNulzJJksW7B4ETxp7QuetQrvXNfDZVz+VX4tG/Z/6mLBsA7TWjjl7/t2jfEdTzr
	 u/gQXfAk5jGQy4KeaUnKwktAefhh/H7WeJKx1fxTSQZ85JnQz+yvwa1WnIrRzB040y5yp
	 HI9Z1UcGbgRSn064z6L2tkWWyJwyedZ/K/UojByA8uoVXrwTpqmCu8jZyFGbS56zhPCsK
	 XCoqdnZ+LX8yxu6boZBFy/owvmZMCXZpJOFQwSjVZjXpc7s+LBbH+93y91giHIPgr3pSz
	 iNrnqPWttFNB6xm+U/AyPJqlK606C65QOg8proOPNnSKXjelxsVFmFqCDFw750XcpWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899583;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zE6z3AmVxTsp8QUmTN8KCtaVRRcKq+P51CLkxFhboko=;
	b=JqPFlfV7qyY+P9ConXYAgtPuLU/O/biEU66pnkOcy/QRvXnGS4ooCvSSz3Ag2wQV1A7h
	 LB0cP0Uv8kRihR3IhcbiFsqIwUIQs5aAINHvOknmQ7ka+bBgyqZtY0QjcDJY33M9yYVWk
	 AuGtTALjwjE3ctWga/+3VakPEYqCWyt4SbmIPGb7gMEpj1fydsxjHFpTE+pmj4eyVXkrl
	 ALOApaCih6ZSuUO8d6uStDL5yqOXG9hZt/0uIDeGHDz94bd33FHpwaisvWFYkdHqv/eQM
	 TFx3Jd6A+7uq134NVh8Ucs61ezMvmf8EVd13KJx620/E598r6lJ2hNXEH4DXzT+XbJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WdsLy45V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A9C606A31A
	for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 10:46:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WdsLy45V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87FD71F0092B;
	Thu, 10 Dec 2026 10:46:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796899582;
	bh=zE6z3AmVxTsp8QUmTN8KCtaVRRcKq+P51CLkxFhboko=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WdsLy45VwH7o//s12E6N0HgDKEpdmnxaazV1u5x47iIwHUpg8pmSwPOo1uXc/8xFM
	 O9tkjObb8o4x0tPupMGg4DyYuFLQehKL0ba+Lvzh2zM0lyoIa+qyQlZFTinqAEBLWg
	 c2JSqhZlOYAP77YsTgiH14dSLQZCPFIFAYBR20izvCZiSEOu75ghaNgg8gib26fOHo
	 Cq3H5tVAKR1GOPWyY7pQQWVJGjWf2T8a079L+RXnMlcpWT+yzA3Qx4jn696N3NJyiW
	 vEZ3JS62QKmZIl3+DApt3Xp8vCJprRji8EKxVrzB++3ylHbM6cMyUgiQVtb/2Ttquf
	 hLPNyTP1ogJgQ==
Message-ID: <sashiko-outbox-260839@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] virtio_blk: restore the cache mode after a device reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261210103241.94739-1-yanhaishuang@cmss.chinamobile.com>
References: <20261210103241.94739-1-yanhaishuang@cmss.chinamobile.com>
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
Date: Thu, 10 Dec 2026 10:46:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] virtio_blk: race between virtblk_restore_priv() and
  cache_type_store()
--

commit 2e5c09ce2582be2db5f48468ce5d64d8e23a9fcb
Author: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>

virtio_blk: restore the cache mode after a device reset

This commit writes the write-cache mode from q->limits.features back to
the device's wce config field during virtblk_restore_priv() when
VIRTIO_BLK_F_CONFIG_WCE is negotiated.

> diff --git a/drivers/block/virtio_blk.c b/drivers/block/virtio_blk.c
> index 2b462005cdb68..8468c3f55f521 100644
> --- a/drivers/block/virtio_blk.c
> +++ b/drivers/block/virtio_blk.c
> @@ -1688,14 +1688,20 @@ static int virtblk_freeze_priv(struct virtio_devi=
ce *vdev)
>  static int virtblk_restore_priv(struct virtio_device *vdev)
>  {
>  	struct virtio_blk *vblk =3D vdev->priv;
> +	struct request_queue *q =3D vblk->disk->queue;
>  	int ret;
> =20
>  	ret =3D init_vq(vdev->priv);
>  	if (ret)
>  		return ret;
> =20
> +	/* The reset reverted the cache mode set through cache_type. */
> +	if (virtio_has_feature(vdev, VIRTIO_BLK_F_CONFIG_WCE))
> +		virtio_cwrite8(vdev, offsetof(struct virtio_blk_config, wce),
> +			       !!(q->limits.features & BLK_FEAT_WRITE_CACHE));
> +
>  	virtio_device_ready(vdev);
> -	blk_mq_unquiesce_queue(vblk->disk->queue);
> +	blk_mq_unquiesce_queue(q);

[Severity: Medium]
Can virtblk_restore_priv() race with cache_type_store() during a PCI
function reset and leave the device cache mode out of sync with
q->limits.features?

During a PCI function reset, userspace stays active and can write
cache_type concurrently without sharing a lock with virtblk_freeze_priv()
or virtblk_restore_priv().  Because virtblk_freeze_priv() unfreezes q
while leaving it quiesced, queued I/O can block cache_type_store():

CPU0 (PCI reset)                  CPU1 (cache_type_store)
virtblk_freeze_priv()
  blk_mq_quiesce_queue(q)
  blk_mq_unfreeze_queue(q)
                                  virtio_cwrite8(..., wce, 0)
                                  queue_limits_start_update(q)
                                    mutex_lock(&q->limits_lock)
                                  lim.features &=3D ~BLK_FEAT_WRITE_CACHE
                                  queue_limits_commit_update_frozen()
                                    blk_mq_freeze_queue(q) <-- waits for I/O
virtblk_restore_priv()
  read q->limits.features <-- still has BLK_FEAT_WRITE_CACHE
  virtio_cwrite8(..., wce, 1)
  blk_mq_unquiesce_queue(q)
                                    q->limits =3D *lim <-- clears write cac=
he

This leaves the device in writeback mode (wce =3D 1) while the block layer
has BLK_FEAT_WRITE_CACHE cleared and sends no flushes on fsync(),
reintroducing the same data-loss hazard this patch aims to fix.

Separately, reading q->limits.features without q->limits_lock or
READ_ONCE() is a data race with q->limits =3D *lim in
queue_limits_commit_update().

Taking q->limits_lock in virtblk_restore_priv() before
blk_mq_unquiesce_queue(q) would ABBA deadlock with the scenario above, so
cache_type_store() and reset/restore need serialization ordered outside
q->limits_lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210103241.9473=
9-1-yanhaishuang@cmss.chinamobile.com?part=3D1
