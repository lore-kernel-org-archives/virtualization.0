Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614011;
	b=LxDFn7ZPda3ESat3VjltOGL2vSvAvlApnxoRbyCV7r/rVR5KwphBiwvEeD/T4/4mrAs4
	 SOq8SkqP1BIBoT8rlhqjk7mM2fnXyUvV/FCw6zpZfZaEvjG4IKuQqxzNCfMpJ62sE8KmJ
	 o6jKlN4q8Xt43F6S633qjiIB/0bQvq8Ay4IMj5n81RZKAX0Uez/YoBagk7KXgMI4YFAHR
	 LTDNI+bxt1qjb2F1xATDio5YS0Bw8bCD5bMkwFfhKPE/dqgqbkkhhj8QaB2VwHBMJP3w+
	 axNoS/TpMwf4pfJ9HgWCAUtGSEkgX3Rw7qJFyFT8BuCFWBuL5XTqYNkO6Y4JJFNZb7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614011;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=PP3SZY6HmwztolQggIfTfRtOXXhdtzwi1JcJ3Q/UF5I=;
	b=Xtecv0Gl/35KPt4zdbWF4qDT+BK4Zs8/GhjMDeVcXVLogazCVJ+iFEQqL7x76Nr0aIb8
	 HuWmZ0/K9ozY73xgxA1ftcCSdhzgJg+ozMpccRuCQ28kZk07zY/HsuaaBt+PDgNJd3t1f
	 JEFVxNwlZTOSRCa3BstBV7VacOdk8F7PRmKmA1mbipsrfipmtyOmgXpRkPKPsFTBZii7W
	 GrOxN/lhOGCIQ+M9GNrVmi2QfI6Kc6qjCAgbKmDopEStsGiecbxCy66VgdB2Mv8EWA1LM
	 3wnTLFoqIZ7gXwdI8hW1LVjxH+RUFKspwFp8mtS4GZLhPCYLXDtgyHyLYXa4E9v/KuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MjHE7BQc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9C3A606A326;
	Mon,  7 Dec 2026 03:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MjHE7BQc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 714ED1F00936;
	Mon,  7 Dec 2026 03:26:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796614010;
	bh=PP3SZY6HmwztolQggIfTfRtOXXhdtzwi1JcJ3Q/UF5I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MjHE7BQcecIWHunXCKJQfoUXg1H33nSU0vCw55lz00FeLABz/ka1ujKLR8epJr+tO
	 1oghRWG91nDDVzLHpDzJudMpJA0B2fxMyQv7BCZprCUPsQyuURoMybc522DL7u2FuB
	 Ekp6HJ9FPJyaJbefZ39qj51lgL4exCRZIjTJa/k/DuKMmHfMCX6+69ngiTKHJJJ3Mb
	 8qF4LOUs6kv/AP7T53KNA+CpjiSyMdCfRUisN5Hlw8Cb5H+CymhBCBSKB6OutO6Fbf
	 nYEcEClj/Zg990EHoOpg+JyDyDeq5EmW1nGIgDm9x+qK1wB1Bbz/ilke6SkACpQZPx
	 OoSGvUi3VpDFQ==
Message-ID: <sashiko-outbox-253210@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v34 16/16] ALSA: virtio: settle PCM control state from
 late replies
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>, linux-sound@vger.kernel.org
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261207-fix-virtio-snd-recovery-final-v34-16-819b5b30b259@gmail.com>
References: <20261207-fix-virtio-snd-recovery-final-v34-0-819b5b30b259@gmail.com>
 <20261207-fix-virtio-snd-recovery-final-v34-16-819b5b30b259@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 03:26:50 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] ALSA: virtio: virtsnd_remove() stalls in control settle
  before reset
- [Medium] ALSA: virtio: 32-bit jiffies wraparound in
  virtsnd_pcm_control_settle()
- [Medium] ALSA: virtio: virtsnd_pcm_control_settle() blocks open_mutex
  and remove
- [Low] ALSA: virtio: docs omit open() from shared late-reply wait
  window
- [Low] ALSA: virtio: UINT_MAX clamp overflows signed msecs_to_jiffies()
--

commit c6611dbaf973d1f961314f6356ee4a882db345f1
Author: Joonho Lee <mynameisjune111@gmail.com>

ALSA: virtio: settle PCM control state from late replies

This commit lets late replies to timed-out native PCM control requests
settle the tracked device state instead of leaving the stream unusable
until reset. Sleepable PCM callbacks wait within a shared four-timeout
window for the reply before failing.

> diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/s=
ound/alsa-configuration.rst
> index 0531a3e3129c3..eeb92f0596919 100644
> --- a/Documentation/sound/alsa-configuration.rst
> +++ b/Documentation/sound/alsa-configuration.rst
> @@ -2562,6 +2562,17 @@ ALSA ring size, especially with small periods. The=
 request buffers remain
>  allocated from hw_params until hw_free.
>  Captured audio is copied from each request buffer into the ALSA ring.
> =20
> +A PCM control request that is not answered within ``msg_timeout_ms`` rem=
ains
> +owned by the device. The driver sends no further PCM control request for=
 that
> +stream until the reply arrives. Trigger operations fail meanwhile. A tim=
ed-out
> +request gets one additional wait window of four ``msg_timeout_ms`` inter=
vals.
> +The hw_params, hw_free and prepare callbacks share the remaining time in=
 this
> +window; repeated callbacks do not restart it. If the reply arrives, oper=
ations
> +continue from the device state it reports.

[Severity: Low]
Should this paragraph also list the open callback? virtsnd_pcm_open()
calls virtsnd_pcm_sync_stop() -> virtsnd_pcm_control_settle(), so open
shares the same four-timeout wait window as noted in the commit message.

> diff --git a/sound/virtio/virtio_card.c b/sound/virtio/virtio_card.c
> index a86208c95068d..300be4f63c184 100644
> --- a/sound/virtio/virtio_card.c
> +++ b/sound/virtio/virtio_card.c
> @@ -382,9 +382,12 @@ static void virtsnd_reset_vqs(struct virtio_snd *snd)
>  		vss->device_running =3D false;
>  		vss->release_required =3D false;
>  		vss->control_uncertain =3D false;
> +		vss->control_late =3D 0;
>  		vss->capture_reset_observing =3D false;
>  		vss->xfer_enabled =3D false;
>  		vss->suspended =3D true;
> +		/* Waiters observe resetting and return instead of timing out. */
> +		wake_up_all(&vss->control_wait);
>  	}

[Severity: Medium]
Can virtsnd_remove() stall in virtsnd_pcm_control_settle() before this
wakeup ever runs?

virtsnd_remove() calls snd_card_free() before virtsnd_reset_vqs():

sound/virtio/virtio_card.c:virtsnd_remove() {
	...
	if (snd->card)
		snd_card_free(snd->card);

	virtsnd_ctl_msg_cancel_all(snd);

	virtsnd_reset_vqs(snd);
	...
}

During unbind on a hung device, snd_card_free() -> snd_card_disconnect()
-> snd_pcm_dev_disconnect() holds ALSA's global register_mutex and
pcm->open_mutex while calling snd_pcm_stop() and then
snd_pcm_sync_stop() on each substream. Because vss->resetting is still
false and virtsnd_pcm_control_settle() does not check card->shutdown,
virtsnd_pcm_sync_stop_locked() sleeps for up to 4 * msg_timeout_ms per
uncertain substream while holding register_mutex, stalling ALSA PCM
registration and disconnect system-wide. Any open thread already
sleeping in virtsnd_pcm_control_settle() also blocks snd_card_free()
until its wait expires because virtsnd_reset_vqs() has not run yet.

> diff --git a/sound/virtio/virtio_pcm_ops.c b/sound/virtio/virtio_pcm_ops.c
> index bc36c9717b1b8..00bd71b96b28e 100644
> --- a/sound/virtio/virtio_pcm_ops.c
> +++ b/sound/virtio/virtio_pcm_ops.c

[ ... ]

> @@ -157,10 +158,92 @@ static bool virtsnd_pcm_pause_restart_transitioning=
(enum virtio_pcm_pause_restar
>  	}
>  }
> =20
> +/* A late control reply gets one shared wait window across PCM callbacks=
. */
> +#define VIRTSND_PCM_SETTLE_TIMEOUTS	4
> +
> +static unsigned long virtsnd_pcm_settle_jiffies(void)
> +{
> +	u64 ms =3D (u64)virtsnd_msg_timeout_ms * VIRTSND_PCM_SETTLE_TIMEOUTS;
> +
> +	return msecs_to_jiffies(min_t(u64, ms, UINT_MAX));
> +}

[Severity: Low]
Does clamping to UINT_MAX overflow the signed check inside
msecs_to_jiffies()?

__msecs_to_jiffies() treats any unsigned int value with (int)m < 0 as
infinite and returns MAX_JIFFY_OFFSET. If virtsnd_msg_timeout_ms is set
above INT_MAX / 4, min_t(u64, ms, UINT_MAX) has bit 31 set, turning the
bounded settle window into an effectively unbounded wait. Clamping to
INT_MAX avoids hitting the negative sentinel.

[ ... ]

> +static int virtsnd_pcm_control_settle(struct virtio_pcm_substream *vss)
> +{
> +	unsigned long now;
> +	unsigned long timeout;
> +	unsigned long deadline;
> +	long rc;
> +
> +	lockdep_assert_held(&vss->lifecycle_lock);
> +	scoped_guard(spinlock_irqsave, &vss->lock) {
> +		if (vss->resetting || !vss->control_uncertain)
> +			return 0;
> +		deadline =3D vss->control_deadline;
> +		now =3D jiffies;
> +	}
> +	timeout =3D time_before(now, deadline) ? deadline - now : 0;
> +
> +	rc =3D wait_event_killable_timeout(vss->control_wait,
> +					 virtsnd_pcm_control_settled(vss),
> +					 timeout);

[Severity: Medium]
Can vss->control_deadline wrap around on 32-bit kernels when a reply
never arrives?

When the window expires, virtsnd_pcm_control_settle() returns -EIO but
leaves control_uncertain true and control_deadline unlatched. After 2^31
jiffies (~24.85 days at HZ=3D1000), time_before(now, deadline) wraps back
to true on 32-bit unsigned long jiffies:

- at deadline + 0x80000000UL, timeout becomes LONG_MIN and
  schedule_timeout() logs an error and dumps a stack trace;
- one tick later, timeout becomes MAX_SCHEDULE_TIMEOUT, so
  schedule_timeout() arms no timer and sleeps until SIGKILL;
- for the next ~24.85 days, callers sleep for up to weeks instead of
  returning -EIO immediately.

Because virtsnd_pcm_open() calls into this path under pcm->open_mutex, a
wrapped wait blocks all substreams on the same struct snd_pcm. Latching
an expired flag or using get_jiffies_64() with time_before64() would
prevent the wraparound.

[ ... ]

> @@ -1563,12 +1757,21 @@ static int virtsnd_pcm_sync_stop_locked(struct sn=
d_pcm_substream *substream)
>  	lockdep_assert_held(&vss->lifecycle_lock);
>  	scoped_guard(pcm_stream_lock_irqsave, substream) {
>  		guard(spinlock_irqsave)(&vss->lock);
> +		if (vss->resetting) {
> +			substream->runtime->stop_operating =3D true;
> +			return -ECANCELED;
> +		}
>  		preparing =3D vss->preparing;
>  		vss->preparing =3D true;
>  		vss->prepared =3D false;
>  		vss->xfer_enabled =3D false;
>  	}
> -	rc =3D virtsnd_pcm_release_locked(substream);
> +	virtsnd_pcm_quiesce_period_work(vss);
> +	rc =3D virtsnd_pcm_control_settle(vss);
> +	if (!rc)
> +		rc =3D virtsnd_pcm_release_locked(substream);
> +	if (rc)
> +		substream->runtime->stop_operating =3D true;

[Severity: Medium]
Should virtsnd_pcm_sync_stop_locked() wait for the full settle window
when called under pcm->open_mutex?

Before this commit, virtsnd_pcm_sync_stop_locked() returned -EIO
immediately once control_uncertain was set. Now:

- on close, snd_pcm_release() holds pcm->open_mutex across
  snd_pcm_release_substream() -> snd_pcm_drop(), combining the
  msg_timeout_ms STOP timeout with up to 4 * msg_timeout_ms here;
- on open, snd_pcm_open() holds pcm->open_mutex across
  virtsnd_pcm_open() -> virtsnd_pcm_sync_stop(), ignoring O_NONBLOCK and
  SIGINT in wait_event_killable_timeout().

Because virtsnd_pcm_build_devs() groups all playback and capture
substreams sharing a nid under one struct snd_pcm and pcm->open_mutex,
one timed-out substream head-of-line blocks open, close, and info ioctls
for every healthy substream on that PCM device for up to
5 * msg_timeout_ms.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-fix-virtio=
-snd-recovery-final-v34-0-819b5b30b259@gmail.com?part=3D16
