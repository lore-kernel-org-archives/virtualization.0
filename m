Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084354;
	b=Ilv/q6pUGQ9D1kZA1CgOilULoUTeRgWL3Y7OFGgTFLk1DJ7G5FFmSdVY4Ypmf60o9+1S
	 lc3Tz+eN2iNP5BoHXmTnFwsSB5YQ+lnkLxZyKUg6tBg1ZZ1coaedKIKy9rAfOOIckSh9J
	 hixU47WmHOfSKZblshK2JtwisuXGAx3rKaWT+03wCf9wtLDVuAyDKwlYOpRXu1hZBYnJM
	 P0t/RZCMGarBgqWYyxYVvaTVnj7Ghfg53g8mJt2F/6WIjHgn5IglSsGq5FOfgZAxAXr7p
	 TO2LOYgfUinPih6eMyM8s74QWY0H7PpwYGCF6npGc3WUaUCobzFReNYa6lX1bG/Za/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084354;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=o2M/Z0fuH7QwDuAelr8ph5cHevPsgvPucLaPb6uFaNk=;
	b=VRd+TuF+hS/Kkk/uzMWVK4j4Ijeve8HO2/TldNqdKbEjlt2+Q46khge2VRYxBLwOT8nT
	 UtCKz7u66obSAgo/rFUl1zDtMJmXLJgyfEoJ11RyTRof1/pspA0l9nP8up9j8honuc6Yn
	 xXI9KMoh6rMr/2m2lxRHYhKzRL8wSFPHg74odpa1YywyyR0oWkBtb+wZTpe8aKmnxKq36
	 Wj9pwchp8c5llLvOZ1DUmUYXd7+IOeU4EjzXqqNjbrPp6cU07hRTkcRFda+lsGqlW4R2g
	 QuuZSYu16Dg/oOZP0S6ovJEdpiaRnCEgKcz3213hFX3bZdKv5RJeb0yDAs9QG83uQYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L4YqplOn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F94F606A31A;
	Sat, 12 Dec 2026 14:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L4YqplOn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 033211F00936;
	Sat, 12 Dec 2026 14:05:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797084354;
	bh=o2M/Z0fuH7QwDuAelr8ph5cHevPsgvPucLaPb6uFaNk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L4YqplOnKo21rl+U2cMXMiGT0shdFKAqkSY+CS8umhbeDGk1FTiqf3Ob65eKPKbTC
	 4jVzqvtUESND3sBon6MJrvnzApA8uGmUpMFu3SHkAvx19n50bx3ubj1Q0NnOh3fmxp
	 mGz3J92bSl7yt+LHTKwWE76v9TPmE6qZOViT/ka3/c3/snMEr9a2rLbmaD2UhQE1+b
	 qHoLgkE49XmU3mYYgwZ9HensGM7kxuwA4BRB13M48N/t+hQVVe9/lGFF6CMqTDwCZz
	 H2Dw5x7liVAx7sNJen3Ydd4jZEUHsLTTKEnBzQ3KwhoLkpHlMtwT0a7EI4ZS9LExnU
	 85SMYd99lmbog==
Message-ID: <sashiko-outbox-265631@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v35 07/16] ALSA: virtio: bound PCM transfers and retain
 DMA buffers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>, linux-sound@vger.kernel.org
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261212-fix-virtio-snd-recovery-final-v35-7-01f61ec0cdbd@gmail.com>
References: <20261212-fix-virtio-snd-recovery-final-v35-0-01f61ec0cdbd@gmail.com>
 <20261212-fix-virtio-snd-recovery-final-v35-7-01f61ec0cdbd@gmail.com>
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
Date: Sat, 12 Dec 2026 14:05:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ALSA: virtio: NOMMU playback memcpy runs under IRQ-off queue
  lock
- [Low] ALSA: virtio: stale Any context doc on sleeping
  virtsnd_pcm_msg_free()
--

commit 843e96f83cd42da1437e8a2cfa812e5ddaba3915
Author: Joonho Lee <mynameisjune111@gmail.com>

ALSA: virtio: bound PCM transfers and retain DMA buffers

This commit validates playback ACK geometry and transfer bounds before
queuing PCM transfers, retains the backing DMA pages until messages are
freed, validates RX completion status and payload bounds, and uses
per-period DMA shadow buffers on NOMMU systems.

> diff --git a/sound/virtio/virtio_pcm_msg.c b/sound/virtio/virtio_pcm_msg.c
> index 59ad99e21e899..6f36bdb50d0b2 100644
> --- a/sound/virtio/virtio_pcm_msg.c
> +++ b/sound/virtio/virtio_pcm_msg.c

[ ... ]

> @@ -174,9 +316,16 @@ void virtsnd_pcm_msg_free(struct virtio_pcm_substrea=
m *vss)
>  {
>  	unsigned int i;
> =20
> -	for (i =3D 0; vss->msgs && i < vss->nmsgs; ++i)
> +	for (i =3D 0; vss->msgs && i < vss->nmsgs; ++i) {
> +		if (!vss->msgs[i])
> +			continue;
> +		vfree(vss->msgs[i]->data);
>  		kfree(vss->msgs[i]);
> +	}
>  	kfree(vss->msgs);
> +#ifdef CONFIG_MMU
> +	virtsnd_pcm_dma_pages_put(vss);
> +#endif

[Severity: Low]
Should the kernel-doc above virtsnd_pcm_msg_free() be updated from
"Context: Any context." to a sleepable context?

virtsnd_pcm_msg_free() now calls vfree() and, under CONFIG_MMU,
virtsnd_pcm_dma_pages_put() (which calls kvfree() and documents process
context).  On CONFIG_MMU, vfree() runs BUG_ON(in_nmi()) and might_sleep()
even for NULL, so a caller relying on "Any context" would fail.

[ ... ]

> @@ -249,6 +405,32 @@ int virtsnd_pcm_msg_send(struct virtio_pcm_substream=
 *vss, unsigned long offset,
>  			msg->xfer.stream_id =3D cpu_to_le32(vss->sid);
>  			memset(&msg->status, 0, sizeof(msg->status));
> =20
> +#ifndef CONFIG_MMU
> +		if (vss->direction =3D=3D SNDRV_PCM_STREAM_PLAYBACK) {
> +			struct snd_pcm_runtime *runtime =3D
> +				vss->substream ? vss->substream->runtime : NULL;
> +			size_t data_bytes =3D msg->length;
> +
> +			if (!runtime || !runtime->dma_area || !msg->data ||
> +			    msg->data_offset > runtime->dma_bytes ||
> +			    data_bytes > runtime->dma_bytes - msg->data_offset ||
> +			    data_bytes > period_bytes) {
> +				dev_err_ratelimited(&vdev->dev,
> +						    "SID %u: invalid playback buffer for I/O message\n",
> +					vss->sid);
> +				msg->length -=3D n;
> +				if (msg_count !=3D vss->msg_count &&
> +				    !(vss->features &
> +				      (1U << VIRTIO_SND_PCM_F_MSG_POLLING)) &&
> +				    virtqueue_kick_prepare(vqueue))
> +					virtqueue_notify(vqueue);
> +				return -EINVAL;
> +			}
> +			memcpy(msg->data,
> +			       runtime->dma_area + msg->data_offset, data_bytes);
> +		}
> +#endif

[Severity: Medium]
Does this NOMMU playback memcpy() need to run under queue->lock with
interrupts disabled?

virtsnd_pcm_pb_ack() takes queue->lock (irqsave) and vss->lock around
snd_pcm_indirect_playback_transfer() -> virtsnd_pcm_msg_send().  Copying
up to buffer_bytes here inflates IRQ-off latency and stalls
virtsnd_pcm_tx_notify_cb() and other substreams on the TX virtqueue.

Because virtsnd_pcm_build_devs() marks the PCM nonatomic,
virtsnd_pcm_pb_ack() runs in process context with the PCM stream mutex
held, so copying into idle playback shadow buffers could be done before
taking queue->lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-fix-virtio=
-snd-recovery-final-v35-0-01f61ec0cdbd@gmail.com?part=3D7
