Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612601;
	b=jrDBGezQvJPFLjnvhEXWObWPKcNPQ8OzVO3p36IaIdGDvO2RVWG2ISMDFPscgtn6efkr
	 HmrauypgsvcBdViZk/+Fw2UHPl7G802s7Z8mSlFvZ5E0RuMIhcWQeSO1mtN5Bsm77Jw5+
	 wRsZ75h1t139v9wLQ7zrmHwTdQKkjjUdLU/J1yO9Yu2NhgVa+Jgrl+DlJIrXplonpOYJr
	 nsNbIVX5Ip1SNpOdEpJAYbJLdMsCesPf8wI8xeA84Ja6Gi9VgC8H7C8sjQRvR5romlTO1
	 TO6g35I5RHuelKL26fK9g2NMknxcBzPhLwYmaTki0+kd/940sBa+5a7IykNXpo5Rb4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612601;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=nMrxbdpUSSFLMZgOsvSLOfjCF0ro+ibT2ATcVd7Bafk=;
	b=wNAdUcDpDOAJcVtjkWpcD8N3/Pj2hungB93brocSFyVNtLrnQrcL2K5Ix3UApuZReXW2
	 TZ6Kyp2PAqYFC3nSEWvIcjoHTVkaF0Ak3jDiIM8wjIuXO8XaaogLBGPymyoSwIHTLt62F
	 PhgybOwnznxQOFeEemAcgpJ/eTCnbyJAH3YYysWo5TVzMVhhGonLk/NvuTu8cvDn6zDmw
	 OBA6wfOs9BTe7lOPxiENkA3Zl+b20YxkV5oYNyyCvRpd7D1N09kFGBCxowXl1JWaVxrnN
	 MFEQ8Pns/OzD/DbJ9ZrcJEHWC/S8sI7v4Rud6NoIurtmxNN4zk/tsLJMQb1RCsmMoSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ekM2rVpJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B7B9606A31F;
	Mon,  7 Dec 2026 03:03:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ekM2rVpJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A79B1F00936;
	Mon,  7 Dec 2026 03:03:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796612601;
	bh=nMrxbdpUSSFLMZgOsvSLOfjCF0ro+ibT2ATcVd7Bafk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ekM2rVpJZXs0m0WM+qFSvvJ6Vq7Dh4LRO8VoafdSoChQShZA8dchcY0rWBkQ9Plpl
	 Qlueu8y5D0hSJmzF4BXNPf8HOmtL5q8WkQMAb96z6cuE4aHdSASkB1wRh7ih8hpeXh
	 V9h26XjeE6V/oHGOT5WPPNA/lY8+JKH4hueHE+qDBCZSqiauwEeB9JpQGvwjcGxpki
	 03m1uvVTkmPQk/Wt2qSYXb94EaLsL8YUFBrE1nxAuSf2qA58CEaZgu5hu2U7d6Bj7W
	 kpWFIjLMYO9xJmwL+dMmTgWR/qYhaYG62VE4MQ+SSr4U2cYrL0+kubzg592J/A09yp
	 A/JRcv0rZkoMQ==
Message-ID: <sashiko-outbox-253159@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v34 06/16] ALSA: virtio: Retain queued messages through
 device reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>, linux-sound@vger.kernel.org
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261207-fix-virtio-snd-recovery-final-v34-6-819b5b30b259@gmail.com>
References: <20261207-fix-virtio-snd-recovery-final-v34-0-819b5b30b259@gmail.com>
 <20261207-fix-virtio-snd-recovery-final-v34-6-819b5b30b259@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 03:03:19 +0000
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
- [Medium] ALSA: virtio: virtsnd_reset_vqs() detaches buffers under
  IRQ-off spinlock
--

commit 9d1a11d580a0b55689f0d27c74405589ceae04c2
Author: Joonho Lee <mynameisjune111@gmail.com>

ALSA: virtio: Retain queued messages through device reset

This commit delays control message cancellation and virtqueue teardown until
after snd_card_free(), detaches remaining virtqueue buffers after device
reset, and gates event callbacks under the event queue lock.

> diff --git a/sound/virtio/virtio_card.c b/sound/virtio/virtio_card.c
> index 06eefe612f4d7..708ef56cd97a5 100644
> --- a/sound/virtio/virtio_card.c
> +++ b/sound/virtio/virtio_card.c

[ ... ]

> @@ -337,6 +358,43 @@ static int virtsnd_probe(struct virtio_device *vdev)
>  	return rc;
>  }
> =20
> +/**
> + * virtsnd_reset_vqs() - Stop device access and unmap outstanding buffer=
s.
> + * @snd: VirtIO sound device.
> + *
> + * Context: Any context that permits to sleep.
> + */
> +static void virtsnd_reset_vqs(struct virtio_snd *snd)
> +{
> +	struct virtio_device *vdev =3D snd->vdev;
> +	unsigned int i;
> +
> +	virtio_reset_device(vdev);
> +
> +	/* Deleting a virtqueue does not unmap its outstanding descriptors. */
> +	for (i =3D 0; i < VIRTIO_SND_VQ_MAX; ++i) {
> +		struct virtio_snd_queue *queue =3D &snd->queues[i];
> +		unsigned long flags;
> +		void *msg;
> +
> +		spin_lock_irqsave(&queue->lock, flags);
> +		if (queue->vqueue)
> +			while ((msg =3D virtqueue_detach_unused_buf(queue->vqueue)))
> +				if (i =3D=3D VIRTIO_SND_VQ_TX || i =3D=3D VIRTIO_SND_VQ_RX)
> +					virtsnd_pcm_msg_cancel(msg);
> +		if (i =3D=3D VIRTIO_SND_VQ_EVENT)
> +			snd->event_vq_enabled =3D false;
> +		/* IRQ callbacks must never see a detached ring as live. */
> +		queue->vqueue =3D NULL;
> +		spin_unlock_irqrestore(&queue->lock, flags);
> +	}

[Severity: Medium]
Does virtsnd_reset_vqs() need to hold queue->lock with interrupts disabled
across the entire virtqueue_detach_unused_buf() loop?

virtsnd_find_vqs() fills VIRTIO_SND_VQ_EVENT to its full vring size, and
virtqueue_detach_unused_buf() rescans desc_state[] from index 0 on every
call while unmapping DMA.  That makes detaching a full ring O(n^2) in
scans and O(n) in DMA unmaps, and PCM detaches also call wake_up_all().

Keeping interrupts disabled across that loop can cause long IRQ-off latency
spikes and trigger hard-lockup or NMI watchdog warnings on devices with lar=
ge
rings or strict IOMMU unmapping.

Since virtio_reset_device() has already stopped DMA and flushed callbacks,
could virtsnd_reset_vqs() snapshot queue->vqueue and clear it under
queue->lock, then unlock before detaching buffers (switching
virtsnd_pcm_msg_cancel() to spinlock_irqsave on vss->lock)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-fix-virtio=
-snd-recovery-final-v34-0-819b5b30b259@gmail.com?part=3D6
