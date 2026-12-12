Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797085540;
	b=pHePvQ6X4F6xu8Ysuv/ZF06DewRIqXtfjL5q/Klfil+oNGHRwe3FKuY1yhC92qjliGvD
	 WTQLyltEhNVnG2kq586w+Vq3ez3kkkFqkCNGlxVJfriCdlT/YZedSf1bcHbGEXGS4Rkxj
	 /rkFJc5CUXDRTupldkfpJTHkbJOVQnAFgDwsUDQ5NOX/DMAvfXgEGAhzUjWGdn96ZF3ZB
	 OT6HlXB0eHt8OnGAjZU60pJLaw0gH6nZDQfI1rmErxDaOf/HNQkVZPjvsa9qiAGX1Bgpk
	 9S8OgYsiPFrO5oTxQ+4nJ9uLWvzSl9NsHZx8R4fPMyFlpvD3Zpza5i/2ZR8tHzAi0Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797085540;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=flz1P2ROAt+OgDEeD7icuYDPyUwh+7Ml9KWRcpfEtiU=;
	b=35mAnSBrqHus6RkxhPmrYXdqEloHTxmBBhOsI9LJWiPkqoIEEvwe81of+fZOmsObFMTm
	 GiE0LDi/i43vzh2+YUf20MLkBvDVMxDEiOI8CSIvHpqgpYscZEjj0vG6y1bhKSCKpbI5U
	 MeenFJ2ncoqbErGxuuDY/DVE9blHhKExFD2Iwx1HsDW19Cwpk5+KuO0ArZQ5b/6F+9npO
	 1gPTKWzfq/T3W5UFPu58SPutPYLF29JHyA7sYFmTJLWffxX/6cA4L5/x2DhUx38kan+du
	 gM1qKUe0fZfc4YKNJJQemU1GrgcRqBv4kgAlmtCMebsz/RX5MPriam8xntUfaFpQsRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EwMF8S9r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13356606A32F;
	Sat, 12 Dec 2026 14:25:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EwMF8S9r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B03B51F01562;
	Sat, 12 Dec 2026 14:25:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797085539;
	bh=flz1P2ROAt+OgDEeD7icuYDPyUwh+7Ml9KWRcpfEtiU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EwMF8S9raWU/gqLTumPvj70LRioWhNMRmJciwxAggieFfreb+NUPWyJLuPOGQjw4G
	 ShhKoaYDk5FbOnGCxQ6Q/mXsGWCTP4w4+QVs8Jd/IJE+su/pNFh8IrPewIrftrmxAR
	 IMZ8+DCm8xGXbk0deMrIKD35amzgk7aRyGgXCvGijgKwqKrpNAMgpft5SyIV1Bad0d
	 IFsyeH1QyTAPgurq2Pp96uw5w5Zp0mt4Wcl1dlLTE2BEPveUZM1/ieTH6IhF9UBvDu
	 WpSRuGCFxUgGxoFi0w04r8/F0t9eTPv30VyKkelx2wklAuz+DjeQ+yM3w7D+w62oAC
	 9qu1dicPJWiIg==
Message-ID: <sashiko-outbox-265649@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v35 16/16] ALSA: virtio: settle PCM control state from
 late replies
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>, linux-sound@vger.kernel.org
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261212-fix-virtio-snd-recovery-final-v35-16-01f61ec0cdbd@gmail.com>
References: <20261212-fix-virtio-snd-recovery-final-v35-0-01f61ec0cdbd@gmail.com>
 <20261212-fix-virtio-snd-recovery-final-v35-16-01f61ec0cdbd@gmail.com>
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
Date: Sat, 12 Dec 2026 14:25:39 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ALSA: virtio: INT_MAX clamp yields MAX_SCHEDULE_TIMEOUT on
  32-bit HZ=3D1000
- [Medium] ALSA: virtio: virtsnd_ctl_msg_wait_pcm() blocks SIGKILL and
  delays freeze
- [Low] ALSA: virtio: commit message contradicts code on
  open/hw_free/sync_stop waits
- [Low] ALSA: virtio: undisclosed virtsnd_remove() and
  virtsnd_reset_vqs() changes
--

commit fcbda4427955aae9ce299528dba3c9f3427e5400
Author: Joonho Lee <mynameisjune111@gmail.com>

ALSA: virtio: settle PCM control state from late replies

This commit tracks timed-out native PCM control requests so late replies
from the device can update the stream state instead of requiring a device
reset.  It also adds a shared wait window for settling pending replies and
switches PCM state-changing control waits to wait through ordinary signals.

> Trigger still fails while the state is unknown, so it does not hold the
> PCM stream lock any longer. The first uncertain request starts a shared
> four-timeout wait window. hw_params, hw_free, prepare and open consume
> the remaining time and continue from the reported state if a reply
> arrives.
[ ... ]
> Prepare and sync_stop close transfer admission and quiesce period work
> before waiting. On failure they preserve stop_operating and leave the
> stream closed.

[Severity: Low]
Does the commit message match the implemented wait behavior for open,
hw_free, and sync_stop?

virtsnd_pcm_control_settle() is only called from virtsnd_pcm_hw_params()
and virtsnd_pcm_prepare_locked().  Both virtsnd_pcm_open() and
virtsnd_pcm_hw_free() go straight to virtsnd_pcm_sync_stop_locked(),
which returns -EBUSY or -EIO immediately when vss->control_uncertain is
set, without waiting and before clearing vss->prepared, vss->xfer_enabled,
or quiescing period work.  The new text in
Documentation/sound/alsa-configuration.rst matches the code, so the commit
message looks stale.

[ ... ]

> diff --git a/sound/virtio/virtio_card.c b/sound/virtio/virtio_card.c
> index 6e7ae7c4b8633..eb275edc3f1d6 100644
> --- a/sound/virtio/virtio_card.c
> +++ b/sound/virtio/virtio_card.c
> @@ -383,28 +383,42 @@ static void virtsnd_reset_vqs(struct virtio_snd *sn=
d)
>  		vss->device_running =3D false;
>  		vss->release_required =3D false;
>  		vss->control_uncertain =3D false;
> +		vss->control_late =3D 0;
> +		vss->control_deadline =3D 0;
> +		vss->playback_period_pending =3D false;
> +		vss->playback_pending_bytes =3D 0;
>  		vss->capture_reset_observing =3D false;
>  		vss->xfer_enabled =3D false;
>  		vss->suspended =3D true;
> +		/* Waiters observe resetting and return instead of timing out. */
> +		wake_up_all(&vss->control_wait);
>  	}
>  	virtio_reset_device(vdev);
> =20
>  	/* Deleting a virtqueue does not unmap its outstanding descriptors. */
>  	for (i =3D 0; i < VIRTIO_SND_VQ_MAX; ++i) {
>  		struct virtio_snd_queue *queue =3D &snd->queues[i];
> -		unsigned long flags;
> +		struct virtqueue *vqueue;
>  		void *msg;
> =20
> -		spin_lock_irqsave(&queue->lock, flags);
> -		if (queue->vqueue)
> -			while ((msg =3D virtqueue_detach_unused_buf(queue->vqueue)))
> -				if (i =3D=3D VIRTIO_SND_VQ_TX || i =3D=3D VIRTIO_SND_VQ_RX)
> -					virtsnd_pcm_msg_cancel(msg);
> -		if (i =3D=3D VIRTIO_SND_VQ_EVENT)
> -			snd->event_vq_enabled =3D false;
> -		/* IRQ callbacks must never see a detached ring as live. */
> -		queue->vqueue =3D NULL;
> -		spin_unlock_irqrestore(&queue->lock, flags);
> +		/* Wait for the last callback and prevent new queue users. */
> +		scoped_guard(spinlock_irqsave, &queue->lock) {
> +			vqueue =3D queue->vqueue;
> +			queue->vqueue =3D NULL;
> +			if (i =3D=3D VIRTIO_SND_VQ_EVENT)
> +				snd->event_vq_enabled =3D false;
> +			if (i =3D=3D VIRTIO_SND_VQ_RX) {
> +				while (!list_empty(&snd->capture_refills))
> +					list_del_init(snd->capture_refills.next);
> +			}
> +		}
> +		if (!vqueue)
> +			continue;
> +		while ((msg =3D virtqueue_detach_unused_buf(vqueue))) {
> +			if (i =3D=3D VIRTIO_SND_VQ_TX || i =3D=3D VIRTIO_SND_VQ_RX)
> +				virtsnd_pcm_msg_cancel(msg);
> +			cond_resched();
> +		}
>  	}
>  	if (snd->vqs_initialized) {
>  		vdev->config->del_vqs(vdev);
> @@ -449,9 +463,6 @@ static void virtsnd_remove(struct virtio_device *vdev)
> =20
>  	virtsnd_disable_event_vq(snd);
> =20
> -	if (snd->card)
> -		snd_card_free(snd->card);
> -
>  	virtsnd_ctl_msg_cancel_all(snd);
> =20
>  	virtsnd_reset_vqs(snd);
> @@ -459,6 +470,9 @@ static void virtsnd_remove(struct virtio_device *vdev)
>  	virtsnd_ctl_msg_cleanup(snd);
>  	virtsnd_cancel_period_work(snd);
> =20
> +	if (snd->card)
> +		snd_card_free(snd->card);
> +

[Severity: Low]
Should the commit message mention these virtsnd_remove() and
virtsnd_reset_vqs() changes, or should they be split out?

Moving snd_card_free() after virtsnd_reset_vqs() and
virtsnd_ctl_msg_cleanup() changes unbind ordering so the device is reset
and pending control waits are cancelled before snd_card_free() disconnects
the PCM devices.  virtsnd_reset_vqs() also clears playback pending
progress, drains snd->capture_refills, and detaches unused buffers outside
queue->lock with cond_resched(), none of which is noted in the commit
description.

> diff --git a/sound/virtio/virtio_ctl_msg.c b/sound/virtio/virtio_ctl_msg.c
> index 414fd69577434..10d8892669e18 100644
> --- a/sound/virtio/virtio_ctl_msg.c
> +++ b/sound/virtio/virtio_ctl_msg.c

[ ... ]

> +/* Keep PCM commands serialized while allowing a syscall to reach the fr=
eezer. */
> +static long virtsnd_ctl_msg_wait_pcm(struct completion *done,
> +				     unsigned long timeout)
> +{
> +	u64 deadline =3D get_jiffies_64() + timeout;
> +	unsigned long remaining =3D timeout;
> +	unsigned long rc;
> +	u64 now;
> +
> +	if (!IS_ENABLED(CONFIG_FREEZER))
> +		return wait_for_completion_timeout(done, timeout);
> +
> +	do {
> +		rc =3D wait_for_completion_timeout(done,
> +					 min_t(unsigned long, remaining, HZ));
> +		if (rc)
> +			return rc;
> +		if (freezing(current))
> +			return -ERESTARTSYS;
> +		now =3D get_jiffies_64();
> +		remaining =3D time_before64(now, deadline) ?
> +				(unsigned long)(deadline - now) : 0;
> +	} while (remaining);
> +
> +	return 0;
> +}

[Severity: Medium]
Can virtsnd_ctl_msg_wait_pcm() hang unkillably on SIGKILL and delay
suspend?

Using wait_for_completion_timeout() puts the caller in
TASK_UNINTERRUPTIBLE, so a stalled backend blocks SIGKILL and OOM kills
for up to msg_timeout_ms while holding ALSA locks such as
vss->lifecycle_lock and pcm->open_mutex.  Switching to
wait_for_completion_killable_timeout() (with a signed long rc) matches
virtsnd_pcm_control_settle(), and the existing -ERESTARTSYS handling in
virtsnd_pcm_send_sync() already defers the request for late-reply
settling.

Also, freeze_task() wakes userspace tasks via fake_signal_wake_up(),
which only wakes TASK_INTERRUPTIBLE waiters, not TASK_UNINTERRUPTIBLE
here or TASK_KILLABLE in virtsnd_pcm_control_settle().  Both loops can
stall suspend by up to HZ before polling freezing(current), and at the
default 1000 ms timeout virtsnd_ctl_msg_wait_pcm() never exits early for
the freezer at all.

[ ... ]

> diff --git a/sound/virtio/virtio_pcm_ops.c b/sound/virtio/virtio_pcm_ops.c
> index 42bafb2e5e936..9c2f587875c89 100644
> --- a/sound/virtio/virtio_pcm_ops.c
> +++ b/sound/virtio/virtio_pcm_ops.c

[ ... ]

> +/* A late control reply gets one shared wait window across PCM callbacks=
. */
> +#define VIRTSND_PCM_SETTLE_TIMEOUTS	4
> +
> +static unsigned long virtsnd_pcm_settle_jiffies(void)
> +{
> +	u64 ms =3D (u64)max(READ_ONCE(virtsnd_msg_timeout_ms), 1U) *
> +		 VIRTSND_PCM_SETTLE_TIMEOUTS;
> +
> +	return msecs_to_jiffies(min_t(u64, ms, INT_MAX));
> +}

[ ... ]

> @@ -1468,7 +1685,7 @@ static int virtsnd_pcm_release_locked(struct snd_pc=
m_substream *substream)
>  	struct virtio_pcm_substream *vss =3D snd_pcm_substream_chip(substream);
>  	struct virtio_snd *snd =3D vss->snd;
>  	struct virtio_snd_msg *msg;
> -	unsigned long js =3D msecs_to_jiffies(virtsnd_msg_timeout_ms);
> +	unsigned long js =3D virtsnd_control_timeout();

[Severity: Medium]
Can clamping timeouts to INT_MAX before msecs_to_jiffies() turn bounded
waits into infinite sleeps on 32-bit kernels with CONFIG_HZ=3D1000?

On 32-bit HZ=3D1000, msecs_to_jiffies(INT_MAX) returns 0x7fffffff, which
equals MAX_SCHEDULE_TIMEOUT rather than MAX_JIFFY_OFFSET, so
schedule_timeout() arms no timer and sleeps indefinitely.  With
msg_timeout_ms >=3D INT_MAX, switching virtsnd_pcm_release_locked() and
virtsnd_pcm_pause_restart_sync_stop() to virtsnd_control_timeout() passes
MAX_SCHEDULE_TIMEOUT directly to wait_event_timeout(), causing an
infinite unkillable sleep on a stalled backend regardless of
CONFIG_FREEZER.

The same regression affects virtsnd_pcm_settle_jiffies() for
msg_timeout_ms >=3D 536870912 and virtsnd_ctl_msg_wait_pcm() when
CONFIG_FREEZER is disabled.  Clamping the jiffies result to
MAX_JIFFY_OFFSET (or bounding msg_timeout_ms to a smaller millisecond
limit) avoids both the MAX_SCHEDULE_TIMEOUT collision and multi-week
waits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-fix-virtio=
-snd-recovery-final-v35-0-01f61ec0cdbd@gmail.com?part=3D16
