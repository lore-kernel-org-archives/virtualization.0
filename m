Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343431;
	b=FOa3iP5p6BIY8vfGEdLZzV3EoabGuDLKp/VhSraSSsBj/w8HQPNTR7o3GrkmqGFAvudB
	 p9iFDgxa3FvNJ51N6FaBYXBpBToBQc3kMIJ4FTyaBOSNCgm6YCk6oIQs9rTlnZtPkjuxT
	 H/PqPxnokbZTdTV3VG3qoW+sHrWFYznz2GfbzvC1xSq4iZdoFj30ho5vWctSrLjah2CRp
	 6FaZqQpR1FY7FvWZMUuzZ3kwoXx08bxUdl76zDEEjLEUnv+cY+fnBeMnsq2bU+UKavtRi
	 DDWfQrYpchsosDMzRNNOTTpCDBxY2k6EhZngKFoZSSOOYwEKzFvgXV1Dl7U+4FUnpIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343431;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QUaFXE0dKfMhYfCTN9LCgEh/nt+q4qQfQeSNsajujZg=;
	b=CnXV91mCzytZrqeOA7VhYyZSM0HtGdF9hi2qTxpBChWQW/eVuMtIoWggHA6ocr1DhpkQ
	 KLrQPiVY1gRUmGRw7BXuSY/0l+rwqeI9AdywS1WxE8oIA8Pamw3QsIcn+6cOrYaw62bGb
	 f0UqG4Q2/fouzeuudOQDwIzpy3uNgk/BjA3utTRtSDJ66YfHlWdIO7RG1g+pFFUyOKW5/
	 eZuWfO/QHDH6i2e+gaNvJJWPB55zLsz2KXcaAQb9wyBQWDvYUFfJg0hr2a+nnqkizQjY7
	 j1vLgiX1DEa9CdVGqid2vLksMxwhAeIO9Smr7C9oMgljupVOpQYXtZXuRQfQvi5G9TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9eWlYZn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF15606A31D
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 14:03:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9eWlYZn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3A2D1F00936;
	Tue, 15 Dec 2026 14:03:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343430;
	bh=QUaFXE0dKfMhYfCTN9LCgEh/nt+q4qQfQeSNsajujZg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X9eWlYZnfk01vKOEJXKT+o+omXWg7+TmmbuFiLwZkt6Yoqx/gJag5+ZdojmPnmcjf
	 RPUqYWgx6n0nEPcN8ZIONcPckTzKxh9bnYu+r6/2He2kQcq743IGTMnHRUmjwlzJwO
	 ArXGBoOZ//VXG/e8Nzl0LAXffBk2Ub6yv+bIeB8e3fk8sB5R1gMK5D5+Nexi0Ikp2z
	 0cZFolWFYrPUYKxiUY/wXv7fb/2b46VWq7rXfQifzJ1AVMS9ZmBh/LVrLt+aCBYbsH
	 dPAAuZYDzeccNjMSMJKY1xlijgpPWbXwJUcbWEVbIsWYU0usZYfa4WKmEzBkGmyPzT
	 SjKsId3855dSA==
Message-ID: <sashiko-outbox-270749@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 01/11] virtio_ring: add
 virtqueue_enable_cb_delayed_max
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Brendan Jackman" <jackmanb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Suren Baghdasaryan" <surenb@google.com>, "Jason
 Wang" <jasowang@redhat.com>, "Andrea Arcangeli" <aarcange@redhat.com>, "Dev
 Jain" <dev.jain@arm.com>, "Geert Uytterhoeven" <geert@linux-m68k.org>, "Greg
 Ungerer" <gerg@linux-m68k.org>, "Gregory Price" <gourry@gourry.net>,
 =?utf-8?b?SHVhbmcsIFlpbmc=?= <ying.huang@linux.alibaba.com>, "Lance Yang" <lance.yang@linux.dev>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Magnus Lindholm" <linmag7@gmail.com>, "Matthew
 Wilcox" <willy@infradead.org>, "Miaohe Lin" <linmiaohe@huawei.com>, "Zi Yan" <ziy@nvidia.com>, linux-mm@kvack.org, virtualization@lists.linux.dev, "Ruben
 Hakobyan" <hruben@meta.com>, "Jason Wang" <jasowangio@gmail.com>,
 =?utf-8?b?RXVnZW5pbyBQw6lyZXo=?= <eperezma@redhat.com>, "Xuan Zhuo" <xuanzhuo@linux.alibaba.com>
In-Reply-To: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
References: <cover.1796055726.git.mst@redhat.com>
 <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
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
Date: Tue, 15 Dec 2026 14:03:49 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] virtio_ring: missing vq->broken check in
  virtqueue_enable_cb_delayed_max()
- [Medium] virtio_ring: u16 underflow in
  virtqueue_enable_cb_delayed_max_split()
- [Medium] virtio_ring: u16 underflow in
  virtqueue_enable_cb_delayed_max_packed()
- [Medium] virtio_ring: packed IN_ORDER batch missed in
  virtqueue_enable_cb_delayed_max()
- [Medium] virtio_ring: missing vq->broken check in
  virtqueue_enable_cb_delayed_max()
- [Medium] virtio_ring: enable_cb_delayed_max_packed() polls offset 0,
  defeating sleep
- [Low] virtio_ring: plain used->idx read in
  virtqueue_enable_cb_delayed_max_split()
- [Low] virtio_ring: missing vring_read_split_used_idx() in
  enable_cb_delayed_max
- [Low] virtio_ring: enable_cb_delayed_max() API contract and kerneldoc
  mismatches
- [Low] virtio_ring: copy-paste duplication of enable_cb_delayed helpers
  and ops
--

commit 78cea332c7b9dae6fb8617aafd618a2215b58bcf
Author: Michael S. Tsirkin <mst@redhat.com>

virtio_ring: add virtqueue_enable_cb_delayed_max

This commit adds virtqueue_enable_cb_delayed_max() for split and packed
virtqueues to place the used event at the last queued buffer so drivers
waiting on a batch are notified only once all queued buffers are used.

> diff --git a/drivers/virtio/virtio_ring.c b/drivers/virtio/virtio_ring.c
> index ab7f38fd05b0a..752090f8e4b94 100644
> --- a/drivers/virtio/virtio_ring.c
> +++ b/drivers/virtio/virtio_ring.c
> @@ -180,6 +180,7 @@ struct virtqueue_ops {
>  	bool (*kick_prepare)(struct vring_virtqueue *vq);
>  	void (*disable_cb)(struct vring_virtqueue *vq);
>  	bool (*enable_cb_delayed)(struct vring_virtqueue *vq);
> +	bool (*enable_cb_delayed_max)(struct vring_virtqueue *vq);

[Severity: Low]
This isn't a bug, but duplicating the delayed callback helpers and ops
slot has already caused drift from virtqueue_enable_cb_delayed()
(dropping the vq->broken guard and vring_read_split_used_idx()).  Could
enable_cb_delayed be parameterized or share an internal helper instead?

[ ... ]

> @@ -1169,6 +1170,43 @@ static bool virtqueue_enable_cb_delayed_split(stru=
ct vring_virtqueue *vq)
>  	return true;
>  }
> =20
> +static bool virtqueue_enable_cb_delayed_max_split(struct vring_virtqueue=
 *vq)
> +{

[ ... ]

> +	/* Point the used event one entry before the last queued buffer:
> +	 * the device signals when it passes the event, so this makes it
> +	 * notify us exactly once it has used everything. */
> +	bufs =3D (u16)(vq->split.avail_idx_shadow - vq->last_used_idx) - 1;
> +
> +	virtio_store_mb(vq->weak_barriers,
> +			&vring_used_event(&vq->split.vring),
> +			cpu_to_virtio16(vq->vq.vdev, vq->last_used_idx + bufs));

[Severity: Medium]
Can bufs underflow to 0xffff here when the virtqueue is empty
(avail_idx_shadow =3D=3D last_used_idx)?

That stores last_used_idx - 1 into vring_used_event, suppressing device
interrupts for the next 65535 buffers, and makes the u16 > bufs re-check
below always false.  Clamping bufs to 0 when nothing is queued would
match virtqueue_enable_cb_delayed_split().

> +
> +	if (unlikely((u16)(virtio16_to_cpu(vq->vq.vdev, vq->split.vring.used->i=
dx)
> +						- vq->last_used_idx) > bufs)) {

[Severity: Low]
Should this use vring_read_split_used_idx(vq) instead of a plain read of
vq->split.vring.used->idx?  Commit 32fe1de5c124 ("virtio_ring: Add
READ_ONCE annotations for device-writable fields") converted the other
split ring readers to avoid KCSAN data-race warnings and load tearing.

[ ... ]

> @@ -2400,6 +2438,68 @@ static bool virtqueue_enable_cb_delayed_packed(str=
uct vring_virtqueue *vq)
>  	return true;
>  }
> =20
> +static bool virtqueue_enable_cb_delayed_max_packed(struct vring_virtqueu=
e *vq)
> +{

[ ... ]

> +	if (vq->event) {
> +		/* Point the event one entry before the last queued buffer:
> +		 * the device signals when it passes the event, so this
> +		 * makes it notify us exactly once it has used everything. */
> +		bufs =3D vq->packed.vring.num - vq->vq.num_free - 1;
> +		last_used_idx =3D READ_ONCE(vq->last_used_idx);
> +		wrap_counter =3D packed_used_wrap_counter(last_used_idx);
> +
> +		used_idx =3D packed_last_used(last_used_idx) + bufs;
> +		if (used_idx >=3D vq->packed.vring.num) {
> +			used_idx -=3D vq->packed.vring.num;
> +			wrap_counter ^=3D 1;
> +		}
> +
> +		vq->packed.vring.driver->off_wrap =3D cpu_to_le16(used_idx |
> +			(wrap_counter << VRING_PACKED_EVENT_F_WRAP_CTR));

[Severity: Medium]
Can bufs underflow to 0xffff here when no descriptors are queued
(vring.num =3D=3D num_free)?

When packed_last_used(last_used_idx) is 0, subtracting vring.num once
still leaves used_idx out of range with bit 15 set, corrupting
VRING_PACKED_EVENT_F_WRAP_CTR in driver->off_wrap and permanently losing
interrupts.  Clamping bufs to 0 when the ring is empty prevents this.

[ ... ]

> +	last_used_idx =3D READ_ONCE(vq->last_used_idx);
> +	wrap_counter =3D packed_used_wrap_counter(last_used_idx);
> +	used_idx =3D packed_last_used(last_used_idx);
> +	if (is_used_desc_packed(vq, used_idx, wrap_counter)) {
> +		END_USE(vq);
> +		return false;
> +	}

[Severity: Medium]
Does polling offset 0 at last_used_idx here defeat sleeping until the
whole batch completes on packed rings?

Unlike virtqueue_enable_cb_delayed_max_split(), which returns true until
all queued buffers are used, this returns false as soon as one buffer
completes before arming, forcing repeated poll and re-arm cycles.

Directly polling last_used + bufs is unsafe for chained descriptors per
commit 40ce7919d873 ("virtio_ring: fix stalls for packed rings"), so
this would need to check the head of the last queued buffer instead.

[ ... ]

> @@ -2766,6 +2869,7 @@ static const struct virtqueue_ops packed_in_order_o=
ps =3D {
>  	.kick_prepare =3D virtqueue_kick_prepare_packed,
>  	.disable_cb =3D virtqueue_disable_cb_packed,
>  	.enable_cb_delayed =3D virtqueue_enable_cb_delayed_packed,
> +	.enable_cb_delayed_max =3D virtqueue_enable_cb_delayed_max_packed,

[Severity: Medium]
Will wiring packed_in_order_ops to virtqueue_enable_cb_delayed_max_packed()
miss partially drained VIRTIO_F_IN_ORDER batches?

After a partial drain of a batched completion, vq->batch_last.id is not
UINT_MAX while the next intermediate descriptor is unmarked in the ring.
Unlike more_used_packed_in_order(), this skips the batch_last.id check
and polls is_used_desc_packed(), returning true and losing the wakeup.

[ ... ]

> @@ -3289,6 +3393,29 @@ bool virtqueue_enable_cb_delayed(struct virtqueue =
*_vq)
>  }
>  EXPORT_SYMBOL_GPL(virtqueue_enable_cb_delayed);
> =20
> +/**
> + * virtqueue_enable_cb_delayed_max - callback for all queued buffers
> + * @_vq: the struct virtqueue we're talking about.
> + *
> + * Like virtqueue_enable_cb_delayed, but with VIRTIO_RING_F_EVENT_IDX
> + * the used event is placed at the last currently queued buffer, so the
> + * device only notifies us once it has used everything we queued.
> + *
> + * Returns "true" if the callback is armed and we can sleep waiting
> + * for the notification, or "false" if some buffers were already used
> + * and we should poll instead.
> + */

[Severity: Low]
Is this kerneldoc consistent with the implementation and sibling APIs?

Saying "Like virtqueue_enable_cb_delayed" implies an empty queue is
valid, which conflicts with the unguarded bufs subtraction.  Stating that
false is returned if "some buffers were already used" contradicts the
split path, which returns true until all queued buffers are used.

Unlike virtqueue_enable_cb_delayed() and the other callback helpers, the
comment also omits the caller serialization requirement.

> +bool virtqueue_enable_cb_delayed_max(struct virtqueue *_vq)
> +{
> +	struct vring_virtqueue *vq =3D to_vvq(_vq);
> +
> +	if (vq->event_triggered)
> +		data_race(vq->event_triggered =3D false);
> +
> +	return VIRTQUEUE_CALL(vq, enable_cb_delayed_max);
> +}
> +EXPORT_SYMBOL_GPL(virtqueue_enable_cb_delayed_max);

[Severity: High]
Does omitting the vq->broken check here cause callers to spin forever if
the virtqueue breaks?

When virtio_break_device() or BAD_RING() marks vq->broken,
virtqueue_get_buf() returns NULL without advancing last_used_idx.  A
drain-and-rearm loop then spins forever as this returns false on stale
used entries, causing RCU stalls and hanging shutdown.

Commit 0d0eff39ceb3 ("virtio_ring: fix infinite loop in
virtnet_poll_cleantx when device is broken") fixed this in
virtqueue_enable_cb_delayed() by returning true when broken; checking
virtqueue_is_broken(_vq) here prevents the hang.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796055726.gi=
t.mst@redhat.com?part=3D1
