Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084441;
	b=Gjbhmbbiu+sXwL9xQdCJZ3Gf1FhTXHE7tN5bSCNvyWUfRWSc6NwkUdQYeOpnxx6ZlNzp
	 lx4f8D3PcORyqj9ZQkI0RX6Sulw6tmhfT/tccEqJaJzyWS4/hYi6V03NjuV/EUbOVeglt
	 Q02jYo15RiaWoR9VchubfBfTREZr/AxL97RMNPlLi1Q2HnZ+UfywHrd/bsUcZOIO/VhYi
	 uxfiVlUB76BIEtXJjSbMtNG+sydxYz0EfZZYduXUjcJI57u5QA3qWBhSMxrodq//nu5VL
	 IjHXImhZSg6EOUBr/iVr745kBv+ew9nvgVyFtKn0P3ZOCwEtcke23QAiYOhFZdYCf4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084441;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TIasmct8zhTbN/3TUCLt3ep0Aj7eiFt1Yej5m5OwVW4=;
	b=k+1tQ3Pwz2pMrsR1tNJqct1HYA1Jz7D7TfD8hqBRAQ3wGAqfrr+r4CANDCkipgYd0KHj
	 wceeqK2rfhqc7gumddrsKzoZYeEa1S0ejbSjRedqbC5p1U70ivuR5Seo/Xxv/0mNOydBr
	 A/4UHlAGqd+AcCktiFi8AB/GTryQ1JZxMiBKweqmTRFWQf8vNHTf6Cpwo3xa26MaU08vQ
	 UeXjYLw2tu69JIzHSp7Q+065Nr7/iJ5M4UC+lSBQE+Nq4kt/s1Ap30X4DDefL8U1lIdei
	 8LXeEy1eTftLORWtCQpXFSZT9zYP3BJzxzzNq3XxQxwKgOHiShGsXmIHUo9NeLoLzCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G6NwEn6O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC19606A32C;
	Sat, 12 Dec 2026 14:07:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G6NwEn6O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE7131F01562;
	Sat, 12 Dec 2026 14:07:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797084441;
	bh=TIasmct8zhTbN/3TUCLt3ep0Aj7eiFt1Yej5m5OwVW4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G6NwEn6ON49yOc9p7ANMM3QZFpBiWgbOxtgdAdawW2qlObwxqXTSWKX/VEj1pCi80
	 +GvRV205iTaxKDO4eNiDBiF6EZumpvsfMQBxVZ5KuA6DrGPrx3hccyGig7ud4UjT2I
	 taB/hNTaW9TJye/mWfFQeN0NNbkqPHPrLTa9rcv90ikiWQ/MN+PoKUE2DE43+O3BxI
	 +SxXkBP89ZH/clGx9qO6/OkBim8mfsDUANlyLOs0npBs29bL8yTyjRNnemIqOkXmDp
	 7+dAbrP6O8WSCxIZ7hzbYIdm2MOT+Flg3IjZQ9uuUX8AhB+T/8ZWG2UUaocsJGvoHW
	 4OapjRAaXC3wA==
Message-ID: <sashiko-outbox-265633@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v35 05/16] ALSA: virtio: Recover PCM state after a
 failed start
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>, linux-sound@vger.kernel.org
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261212-fix-virtio-snd-recovery-final-v35-5-01f61ec0cdbd@gmail.com>
References: <20261212-fix-virtio-snd-recovery-final-v35-0-01f61ec0cdbd@gmail.com>
 <20261212-fix-virtio-snd-recovery-final-v35-5-01f61ec0cdbd@gmail.com>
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
Date: Sat, 12 Dec 2026 14:07:20 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ALSA: virtio: early START rejections in virtsnd_pcm_trigger()
  stall drain
- [Low] ALSA: core stop_operating xchg() change undisclosed in virtio
  fix commit
--

commit 20c4ed5a9410424eb15076d3d93367f406293d7d
Author: Joonho Lee <mynameisjune111@gmail.com>

ALSA: virtio: Recover PCM state after a failed start

This patch updates virtio-snd to mark the stream stopped, latch an xrun,
and arm sync_stop when PCM start fails, while also changing core ALSA
stop_operating handling to use xchg() and snd_pcm_request_sync_stop().

> diff --git a/include/sound/pcm.h b/include/sound/pcm.h
> index 1f212c3e17a6a..3f6e89ad30741 100644
> --- a/include/sound/pcm.h
> +++ b/include/sound/pcm.h
> @@ -436,7 +436,7 @@ struct snd_pcm_runtime {
>  	wait_queue_head_t tsleep;	/* transfer sleep */
>  	struct snd_refcount refcnt;	/* refcount for draining, etc */
>  	struct snd_fasync *fasync;
> -	bool stop_operating;		/* sync_stop will be called */
> +	unsigned int stop_operating;		/* sync_stop will be called */
>  	struct mutex buffer_mutex;	/* protect for buffer changes */
>  	atomic_t buffer_accessing;	/* >0: in r/w operation, <0: blocked */
> =20
> diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
> index d91fad819a960..11325e9a101ab 100644
> --- a/sound/core/pcm_native.c
> +++ b/sound/core/pcm_native.c
> @@ -642,8 +642,7 @@ static inline void snd_pcm_timer_notify(struct snd_pc=
m_substream *substream,
> =20
>  void snd_pcm_sync_stop(struct snd_pcm_substream *substream, bool sync_ir=
q)
>  {
> -	if (substream->runtime && substream->runtime->stop_operating) {
> -		substream->runtime->stop_operating =3D false;
> +	if (substream->runtime && xchg(&substream->runtime->stop_operating, 0))=
 {
>  		if (substream->ops && substream->ops->sync_stop)
>  			substream->ops->sync_stop(substream);
>  		else if (sync_irq && substream->pcm->card->sync_irq > 0)

[Severity: Low]
Should these ALSA core changes be split into a separate commit, or at least
described in the commit message?

The commit message and Fixes: da76e9f3e43a ("ALSA: virtio: PCM substream
operators") only describe virtio-snd changes, while the diff also widens
struct snd_pcm_runtime.stop_operating from bool to unsigned int, switches
snd_pcm_sync_stop() to xchg(), and converts snd_pcm_undo_start(),
snd_pcm_do_stop(), and snd_pcm_do_suspend() to snd_pcm_request_sync_stop().
Bundling undisclosed core PCM changes into a driver fix complicates review,
bisecting, and stable backporting.

[ ... ]

> diff --git a/sound/virtio/virtio_pcm_ops.c b/sound/virtio/virtio_pcm_ops.c
> index 83dd7ca780f6f..3891cc543e19a 100644
> --- a/sound/virtio/virtio_pcm_ops.c
> +++ b/sound/virtio/virtio_pcm_ops.c

[ ... ]

> @@ -397,33 +433,40 @@ static int virtsnd_pcm_trigger(struct snd_pcm_subst=
ream *substream, int command)
>  			guard(spinlock)(&vss->lock);
>  			if (vss->preparing || !vss->prepared)
>  				return -EBADFD;
> +			if (vss->stopped) {
> +				snd_pcm_request_sync_stop(substream);
> +				return -EBADFD;
> +			}
>  			if (vss->direction =3D=3D SNDRV_PCM_STREAM_CAPTURE)
>  				rc =3D virtsnd_pcm_msg_send(vss, 0, vss->buffer_bytes);
> -			if (rc)
> -				return rc;
> -			vss->xfer_enabled =3D true;
> +			if (!rc)
> +				vss->xfer_enabled =3D true;
> +		}
> +		if (rc) {
> +			virtsnd_pcm_start_failed(vss);
> +			return rc;
>  		}

[Severity: Medium]
Can returning -EBADFD directly here without calling virtsnd_pcm_start_faile=
d()
stall SNDRV_PCM_IOCTL_DRAIN?

When a playback stream is in SNDRV_PCM_STATE_PREPARED with buffered data
after a prior failed start or re-prepare, snd_pcm_do_drain_init() ignores
the error from snd_pcm_do_start() and still transitions the stream to
SNDRV_PCM_STATE_DRAINING:

sound/core/pcm_native.c:snd_pcm_do_drain_init() {
	...
		if (! snd_pcm_playback_empty(substream)) {
			snd_pcm_do_start(substream, SNDRV_PCM_STATE_DRAINING);
			snd_pcm_post_start(substream, SNDRV_PCM_STATE_DRAINING);
		}
	...
}

Because neither vss->xfer_xrun is latched nor vss->elapsed_period is
scheduled on these early returns, no wakeup or SNDRV_PCM_POS_XRUN is
reported, leaving snd_pcm_drain() blocked until timeout (-EIO) or
indefinitely when runtime->no_period_wakeup is set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-fix-virtio=
-snd-recovery-final-v35-0-01f61ec0cdbd@gmail.com?part=3D5
