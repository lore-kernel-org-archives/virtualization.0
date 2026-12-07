Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612669;
	b=ijHEq1V97MxcYZ3vKtTdGimyjIliJL0arAQFBIG89NWNVfzch9F8j5+X5ikwb1btOKO5
	 DbP6+n/pVNY8v2geuDirQE0GeP9RDfJNCDEeWF4hPTKgH+RRbVgXkwr1VwuLQjNmdIHKn
	 dah8ffE/rhwiEydTyPwr6YOoPyUnLd8Hdr8kZAHvkgcnqsk/Z9D6eU6lOwquS6/fNP8Tr
	 ujyXm5UgCrR7HAmQ13Ulg/sptXSl/iB+MjE9FPCBTYLFGXs0JsI59ZXdQ9LhTMYimZXCA
	 WJWjRUlUBxj3BQLrbticW+KbLGJQnv1BCr16yyr1N9JFvOa9eR6krIMe8mYFAFTouuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612669;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=uFCD5/xq5s5GfY/T+bU9IMM3xp6qtuvWdgQa1lSU6BQ=;
	b=JspJ3yxqRAiwrxMEZJ/2BTK0a8dSOt1tTgbwJwRR1vdno1QwGu5OXhIqJu4p71jmoBpw
	 WkQo4wfvhEcZduAVrb8JfTOotTOJ8Y/cnixtPAQD4EEcyhU4rKD7tCxUcJIY1bzpDf/79
	 aINdQcVCCqtoY3XgnlarSQOzAsmOLOtQ1otaLJ9wCFX8Z329T7rj0LqcNKt2Gip+5B5Lg
	 cmvlK4C+E38lxFhdc3scgq8syxTd+hr77je6ZP+IhIotstELrKIoSltBqketgj5bSg/g9
	 PH1dEREXtR+GXH3Ea55YrrUK7vEx3I1DeRGRwiCUx/wCgahouFhqh7psputjC3tcZPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VeLNslHU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CC15606A330;
	Mon,  7 Dec 2026 03:04:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VeLNslHU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2A381F00936;
	Mon,  7 Dec 2026 03:04:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796612669;
	bh=uFCD5/xq5s5GfY/T+bU9IMM3xp6qtuvWdgQa1lSU6BQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VeLNslHU++dDvac3/3+tV6nbuBuHVYZTRrksM1Df0O4EM24tIqBIeIiaClqPb0pKp
	 JUSTUaGmX98c53Ie5fW96kisX9D9rZ1L5HOdgAWJe0fPIK9WOu0hZR6f2CA03+pdbF
	 xvov6Z0alXEvvqZufkR9ScwITfJG6dfJF95fKiHc8oYc8Bxlts9dijCHFsUG2TunIQ
	 kSI8bmYAzbonE+WSOuNHTTQ1PqDsbXRadzaJc1b7BVxtEOV3dUoQ212ag92HDIZ4lm
	 nAA/8wjbooS1+0gn+UlKqYYHlbOGQiNVKP33V88BcGWyeCkkesfQ3hC4I2TANLfrzX
	 oRVIKjEkn3h4A==
Message-ID: <sashiko-outbox-253160@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v34 07/16] ALSA: virtio: bound PCM transfers and retain
 DMA buffers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>, linux-sound@vger.kernel.org
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261207-fix-virtio-snd-recovery-final-v34-7-819b5b30b259@gmail.com>
References: <20261207-fix-virtio-snd-recovery-final-v34-0-819b5b30b259@gmail.com>
 <20261207-fix-virtio-snd-recovery-final-v34-7-819b5b30b259@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 03:04:28 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ALSA: virtio: use kvcalloc() for vss->dma_pages in
  virtsnd_pcm_dma_pages_get()
- [Medium] ALSA: virtio: high-order alloc and IRQ-off copy on
  !CONFIG_MMU playback
--

commit d945b4f288e1c521be77d8b0838104f48df36930
Author: Joonho Lee <mynameisjune111@gmail.com>

ALSA: virtio: bound PCM transfers and retain DMA buffers

This patch validates PCM transfer geometry and queued-byte accounting,
retains DMA backing pages (or driver-owned bounce buffers on !CONFIG_MMU)
until message retirement, and checks RX completion status and payload
lengths.

> diff --git a/sound/virtio/virtio_pcm_msg.c b/sound/virtio/virtio_pcm_msg.c
> index 59ad99e21e899..f8d191952d415 100644
> --- a/sound/virtio/virtio_pcm_msg.c
> +++ b/sound/virtio/virtio_pcm_msg.c

[ ... ]

> @@ -75,11 +83,80 @@ static int virtsnd_pcm_sg_num(u8 *data, unsigned int =
length)
> +static int virtsnd_pcm_dma_pages_get(struct virtio_pcm_substream *vss,
> +				     u8 *data, size_t length)
> +{

[ ... ]

> +	npages =3D span / PAGE_SIZE + !!(span % PAGE_SIZE);
> +	if (npages > UINT_MAX)
> +		return -EOVERFLOW;
> +
> +	vss->dma_pages =3D kcalloc(npages, sizeof(*vss->dma_pages), GFP_KERNEL);
> +	if (!vss->dma_pages)
> +		return -ENOMEM;

[Severity: Medium]
Should vss->dma_pages be allocated with kvcalloc() instead of kcalloc()
(and freed with kvfree() in virtsnd_pcm_dma_pages_put())?

vss->dma_pages is only used by the CPU for page-reference bookkeeping,
never for DMA.  PCM buffers use SNDRV_DMA_TYPE_VMALLOC and can exceed
16 MiB (e.g. high-channel streams or larger pcm_buffer_ms), where
kcalloc() crosses PAGE_ALLOC_COSTLY_ORDER and can stall or fail -ENOMEM.

[ ... ]

> @@ -132,36 +209,97 @@ static void virtsnd_pcm_sg_from(struct scatterlist =
*sgs, int nsgs, u8 *data,
>  int virtsnd_pcm_msg_alloc(struct virtio_pcm_substream *vss,
>  			  unsigned int periods, unsigned int period_bytes)
>  {

[ ... ]

> +#ifdef CONFIG_MMU
> +	rc =3D virtsnd_pcm_dma_pages_get(vss, runtime->dma_area, buffer_bytes);
> +	if (rc)
> +		return rc;
> +#else
> +	vss->owned_dma_area =3D kzalloc(buffer_bytes, GFP_KERNEL);
> +	if (!vss->owned_dma_area)
>  		return -ENOMEM;
> +	vss->owned_dma_bytes =3D buffer_bytes;
> +#endif

[Severity: Medium]
On !CONFIG_MMU, can this monolithic kzalloc(buffer_bytes, GFP_KERNEL)
cause high-order allocation failures or reclaim stalls under
fragmentation?

With the default pcm_buffer_ms of 160, common formats like 48 kHz stereo
S32_LE (61,440 bytes, order 4) already exceed PAGE_ALLOC_COSTLY_ORDER.
Allocating per-period buffers instead would cut the contiguous order, as
the loop below already slices this buffer into per-period scatterlists.

In addition, virtsnd_pcm_msg_send() copies full playback periods (up to
buffer_bytes on prefill) into vss->owned_dma_area while
virtsnd_pcm_pb_ack() holds queue->lock with IRQs disabled and vss->lock,
inflating IRQ latency and stalling TX completions for other substreams.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-fix-virtio=
-snd-recovery-final-v34-0-819b5b30b259@gmail.com?part=3D7
