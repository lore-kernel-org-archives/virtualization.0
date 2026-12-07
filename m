Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612599;
	b=cpjY3m9sBL4dlGcKi1vhA2Hw2zlk90eoshevbxOLtQ6VK5P0YXyrApl4ZyYNNcWAubZN
	 bxZK5TzFRdzx05QlyprJcGs7O15WDACyBNInzTMQ4SD4qgnCWMWgd0LiyDqamgR4Dr14I
	 Mbz6oiRsCjrWpqwlB7M3Kvh0wKW3vJ7CTlfZjjtgbHGnqV/mYMudpUBdNIxOXqjrTx24A
	 amCgH/OLIezwBEKlewD9GIB+6iyCpVSmX6JZSNvadUHnHTNGNvh95BiwGXaXi6f24G28/
	 ItCpJECxbBvD4z0SR1xNxuq2ScKBCKsaq2gZ9aggxAutbeDZGKFS7dqiJnILra4K/CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612599;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=6ri+5y8vlMObmNJsEjVmi4UhYIyRG+rAjimAYu9JsoA=;
	b=LfBlWy3lJw8PvQmt/fYRwYiZTgxji2eE2ibkZB5qLybsWhmNn2j2I7oJ8OzL2kr3NfZ0
	 3R97Kgs7JBGSzb7aUw1gN9HwL90HOyzz8q3t2lE2Kl02pEWCOZ3CrhI7OCdKF7QAqsHkn
	 a4nL48xZg5yqtYlJrokiMWXr6h6L9gxND0/qVop38+DLp/4+A9pOmzrin5Er2tjAa+fAI
	 qK62Au8TrzENvWyATV0CynwQnBv+vCyx4s17yCEXNrsl5qi25Jj+IDONegda857n2byzk
	 q6CmlEqMn7rZakbuJsLI6gaLVKLIk8309WCoU9EZr6yuXvdpE0tWO2eTFVVD+hq9VyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c6cfhAzd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAA4C606A31F;
	Mon,  7 Dec 2026 03:03:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c6cfhAzd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D33B1F0093B;
	Mon,  7 Dec 2026 03:03:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796612599;
	bh=6ri+5y8vlMObmNJsEjVmi4UhYIyRG+rAjimAYu9JsoA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c6cfhAzdsVhoaFhFzgQckNQ1XxUHvBmhMrR+w0BLeaPUlGzMZbl7PuwmxE1wBnaNp
	 DIwutj9lEHOAoZ/6xVsq53qQlpa7+BxOaMSuH+YTg4mz5fGyEKFttbEFDpSQC8wWgG
	 0OsMzs7llzTIJs31QOltmnLV+6jSiIl0mXSLW+/ELBimILcGPEffBAPad0P47aDt0p
	 Bd7YOU2eVWi4eaitVIIy9KGK7uRg8oMNyBOaCLg2umyB7gaZGkMir7iHGcUAgA31pD
	 N94u+gOvp0Q3f/++aOWbd3keFvLBJC/sVd7uBMibHE/EIXOkzGHc+swomKmJU6Lk51
	 iIdYRTeWR60dQ==
Message-ID: <sashiko-outbox-253158@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v34 05/16] ALSA: virtio: Recover PCM state after a
 failed start
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>, linux-sound@vger.kernel.org
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261207-fix-virtio-snd-recovery-final-v34-5-819b5b30b259@gmail.com>
References: <20261207-fix-virtio-snd-recovery-final-v34-0-819b5b30b259@gmail.com>
 <20261207-fix-virtio-snd-recovery-final-v34-5-819b5b30b259@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ALSA: virtio: delayed virtsnd_pcm_sync_stop() races with
  snd_pcm_prepare()
- [Medium] ALSA: virtio: early START rejections in virtsnd_pcm_trigger()
  stall drain
--

commit 113471bb311c21c1c5d6ac265002e8c722ed6c29
Author: Joonho Lee <mynameisjune111@gmail.com>

ALSA: virtio: Recover PCM state after a failed start

This commit marks a VirtIO PCM substream stopped and latches an XRUN with
elapsed-period notification whenever a START trigger fails, and tracks
whether a prepared stream still needs VIRTIO_SND_R_PCM_RELEASE in
virtsnd_pcm_sync_stop().  It also protects vss->stopped accesses with
vss->lock and re-arms runtime->stop_operating on release failures.

> diff --git a/sound/virtio/virtio_pcm_ops.c b/sound/virtio/virtio_pcm_ops.c
> index 83dd7ca780f6f..b1d2c868063b3 100644
> --- a/sound/virtio/virtio_pcm_ops.c
> +++ b/sound/virtio/virtio_pcm_ops.c

[ ... ]

> @@ -397,33 +433,40 @@ static int virtsnd_pcm_trigger(struct snd_pcm_subst=
ream *substream, int command)
>  			guard(spinlock)(&vss->lock);
>  			if (vss->preparing || !vss->prepared)
>  				return -EBADFD;
> +			if (vss->stopped) {
> +				substream->runtime->stop_operating =3D true;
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
Can returning -EBADFD directly on vss->preparing, !vss->prepared, or
vss->stopped leave a playback drain stalled in SNDRV_PCM_STATE_DRAINING?

When userspace calls SNDRV_PCM_IOCTL_DRAIN on a prepared playback stream
with buffered data, snd_pcm_do_drain_init() ignores the error from
snd_pcm_do_start() and still transitions the stream to
SNDRV_PCM_STATE_DRAINING:

sound/core/pcm_native.c:snd_pcm_do_drain_init() {
	...
	if (! snd_pcm_playback_empty(substream)) {
		snd_pcm_do_start(substream, SNDRV_PCM_STATE_DRAINING);
		snd_pcm_post_start(substream, SNDRV_PCM_STATE_DRAINING);
	} else {
	...
}

Because these early exits skip virtsnd_pcm_start_failed(), vss->xfer_xrun
is not latched and vss->elapsed_period is not scheduled.  Nothing wakes
snd_pcm_drain(), so it hangs until the buffer timeout (-EIO), or
indefinitely when runtime->no_period_wakeup is set.

Follow-up commit "ALSA: virtio: use request-owned capture and serialize
recovery" moves the vss->stopped check into the failure path, but still
returns -EBADFD directly when vss->preparing is set.

[ ... ]

> @@ -454,26 +497,38 @@ static int virtsnd_pcm_sync_stop(struct snd_pcm_sub=
stream *substream)
>  	struct virtio_snd *snd =3D vss->snd;
>  	struct virtio_snd_msg *msg;
>  	unsigned int js =3D msecs_to_jiffies(virtsnd_msg_timeout_ms);
> -	bool stopped;
> +	bool need_release;
>  	int rc;
> =20
>  	virtsnd_pcm_block_ack(substream);
> =20
> +	scoped_guard(spinlock_irqsave, &vss->lock) {
> +		vss->xfer_enabled =3D false;
> +		need_release =3D vss->release_required;
> +		if (need_release)
> +			vss->stopped =3D true;
> +	}
>  	cancel_work_sync(&vss->elapsed_period);
> =20
> -	scoped_guard(spinlock_irqsave, &vss->lock)
> -		stopped =3D vss->stopped;
> -	if (!stopped)
> -		return 0;
> +	if (need_release) {
> +		msg =3D virtsnd_pcm_ctl_msg_alloc(vss, VIRTIO_SND_R_PCM_RELEASE,
> +						GFP_KERNEL);

[Severity: Medium]
Can a delayed virtsnd_pcm_sync_stop() from SNDRV_PCM_IOCTL_DROP race with
SNDRV_PCM_IOCTL_PREPARE and release a freshly prepared stream?

snd_pcm_drop() drops pcm_stream_lock_irq before calling snd_pcm_sync_stop()
without holding runtime->buffer_mutex, and snd_pcm_sync_stop() clears
runtime->stop_operating before invoking ops->sync_stop():

CPU0 (SNDRV_PCM_IOCTL_DROP)       CPU1 (SNDRV_PCM_IOCTL_PREPARE)
snd_pcm_drop()
  snd_pcm_do_stop()
  unlock(stream_lock)
  snd_pcm_sync_stop()
    stop_operating =3D false
                                  snd_pcm_do_prepare()
                                    snd_pcm_sync_stop()  /* skipped */
                                    virtsnd_pcm_prepare()
                                      VIRTIO_SND_R_PCM_PREPARE
                                      vss->release_required =3D true
                                      vss->prepared =3D true
    virtsnd_pcm_sync_stop()
      virtsnd_pcm_block_ack()     <-- sets vss->preparing =3D true
      need_release =3D true
      VIRTIO_SND_R_PCM_RELEASE    <-- releases newly prepared stream
                                    snd_pcm_post_prepare()
                                      state =3D SNDRV_PCM_STATE_PREPARED

SNDRV_PCM_IOCTL_PREPARE then returns 0 with ALSA core in
SNDRV_PCM_STATE_PREPARED while the VirtIO device has been released and
vss->preparing remains stuck true, causing subsequent I/O and
SNDRV_PCM_IOCTL_START to fail with -EBADFD.

Even after follow-up commit "ALSA: virtio: use request-owned capture and
serialize recovery" adds vss->lifecycle_lock and checks runtime->state in
virtsnd_pcm_sync_stop(), runtime->state is still SNDRV_PCM_STATE_SETUP
between ops->prepare() and snd_pcm_post_prepare(), so the delayed
sync_stop still releases the newly prepared stream.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-fix-virtio=
-snd-recovery-final-v34-0-819b5b30b259@gmail.com?part=3D5
