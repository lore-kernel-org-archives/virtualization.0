Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084348;
	b=t+qS4eq/hKVOAB/usE2X6k4nHfFfzVS71ddU9MWHnAABNBFACfG2b5BNnkG0mqZyyxSk
	 AjxQVEgdzX/kRAn3NNrmfZ3W8O68hnQVDHgsSwKOO9ehqZEcq6HnsJjVzbAhGlJ+ml6Ih
	 RxJuGA40M58Ep59i8MeoxwhL+tld7uNlc2J5cyaM16Yzxi4zXqY4nsN2OSXI+ES/vaEEf
	 YllHt6bswJUKQ8jy6KeyuEKswlYu1QY3WvVaoVYR/lf0u7IIr2dlilSvVU828sn1HSUlT
	 KNQqF+4i+zEx1F30XcXAuIl4piALIoxsA1iZ1NCcwirzvnPrfTc7D0YZmVvS6QMakww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084348;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MpXm7eOvr6rwe2q6KN1HmzNCDdpynAzzGJQUGOroplg=;
	b=mIbdrkuLWgEjhtUQo8Gc1Q+h9333HAMBqnwb7ceTaKAqmX1DCDIUxynuNhXAxC2rKzZ4
	 K7aVqVYnGeAZ4jAk6NPaVICqDwhEkkr6e7QjoIJpTWfRA/7ieIGUG4ewwmJ2C/Zl5040d
	 hitFcKVK4UFyhAWPmv+6GX5axvdYvVyE1kL9MNmTHETQyMU88QUTWJGHhPH2kbHhFRufw
	 FjG4DwuymlKVYAVEPoj+HfRzWDklk0DBYguah8BBRn6Axwv3RqXm2niBijAqFlvQ3o57+
	 G4kLk/1kAFeXPa6mffQgWOnBpCYCJxUuuuMa7juX8qHU+K3zlL0+2lNd937ExSvEGkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ewUqBMN1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56663606A31A;
	Sat, 12 Dec 2026 14:05:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ewUqBMN1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFFB21F00936;
	Sat, 12 Dec 2026 14:05:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797084348;
	bh=MpXm7eOvr6rwe2q6KN1HmzNCDdpynAzzGJQUGOroplg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ewUqBMN1Qd6i4KnWXht8gbVn4MNmQt2OvwYw4yGxpPM7zKRMJ+hotKX3Ovv8GKCKV
	 PZ4rRmq+WBbsOQdZtwBWNWzwEgRClrSdhDJFjkwJ+AlYdQDqalsP5uUEI/WQop0qpu
	 hEmke86ccO68+SyvUMI3+f1lvbic5S9DtJw/k/jaOs/R+mgYLE6DavvZpYtMXtMOxa
	 UtnYUSeKW0VFbfB3t9HTUWLx8a99hqxmzXBJWrltIvXSdu52ExiSA4P9NU6LCr5sTT
	 bewarERgzyXYeYcKBDLbntJfkkNyV01HdWcuN7LlYPLNE4JHbO0q2WHSqKVX/FjC06
	 O2BhA7/6SVQ9Q==
Message-ID: <sashiko-outbox-265630@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v35 02/16] ALSA: pcm: report partial progress under the
 stream lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>, linux-sound@vger.kernel.org
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261212-fix-virtio-snd-recovery-final-v35-2-01f61ec0cdbd@gmail.com>
References: <20261212-fix-virtio-snd-recovery-final-v35-0-01f61ec0cdbd@gmail.com>
 <20261212-fix-virtio-snd-recovery-final-v35-2-01f61ec0cdbd@gmail.com>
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
Date: Sat, 12 Dec 2026 14:05:47 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ALSA: pcm: snd_pcm_progress_under_stream_lock() drops updates
  during ioctls
- [Medium] ALSA: pcm: capture DRAINING progress triggers
  no_period_wakeup wrap XRUN
- [Low] ALSA: pcm: undisclosed and undocumented
  snd_pcm_request_sync_stop() helper
--

commit 5776c152b7e5f9f76f5ef9aafa509c17d79c8e78
Author: Joonho Lee <mynameisjune111@gmail.com>

ALSA: pcm: report partial progress under the stream lock

This commit adds snd_pcm_progress_under_stream_lock() so drivers can report
subperiod progress under the PCM stream lock without a period timer
notification, and updates capture SNDRV_PCM_STATE_DRAINING handling in
snd_pcm_update_state() and __snd_pcm_lib_xfer().

> diff --git a/include/sound/pcm.h b/include/sound/pcm.h
> index 92ff263e74793..bb54646b79cdc 100644
> --- a/include/sound/pcm.h
> +++ b/include/sound/pcm.h
> @@ -705,6 +705,17 @@ DEFINE_LOCK_GUARD_1(pcm_stream_lock_irqsave, struct =
snd_pcm_substream,
>  /*
>   * helpers for restricting hw_params / hw_refine changes
>   */
> +/* True while an exclusive PCM buffer operation has closed I/O admission=
. */
> +static inline bool snd_pcm_buffer_access_blocked(struct snd_pcm_runtime =
*runtime)
> +{
> +	return atomic_read(&runtime->buffer_accessing) < 0;
> +}
> +
> +static inline void snd_pcm_request_sync_stop(struct snd_pcm_substream *s=
ubstream)
> +{
> +	WRITE_ONCE(substream->runtime->stop_operating, 1);
> +}

[Severity: Low]
Should snd_pcm_request_sync_stop() be mentioned in the commit message and
documented?

It adds a new public helper under the hw_params / hw_refine buffer_accessing
comment block without explaining its locking, calling context, or that
substream->runtime must be non-NULL (unlike snd_pcm_sync_stop(), which chec=
ks
substream->runtime).

[ ... ]

> diff --git a/sound/core/pcm_lib.c b/sound/core/pcm_lib.c
> index 65562a86133fc..1626dcc55892f 100644
> --- a/sound/core/pcm_lib.c
> +++ b/sound/core/pcm_lib.c

[ ... ]

> @@ -1920,6 +1926,32 @@ void snd_pcm_period_elapsed_under_stream_lock(stru=
ct snd_pcm_substream *substrea
>  }
>  EXPORT_SYMBOL(snd_pcm_period_elapsed_under_stream_lock);
> =20
> +/**
> + * snd_pcm_progress_under_stream_lock - Report progress without a period=
 IRQ
> + * @substream: PCM substream
> + *
> + * Context: PCM stream lock held, with no driver pointer or trigger lock=
s held.
> + * Updates the pointer and wakes readers for partial-period transfers. C=
apture
> + * streams may report their final tail while DRAINING. Unlike a period
> + * notification, this does not imply an elapsed period or tick the PCM t=
imer.
> + * The same pointer, trigger and timestamp callbacks may be invoked.
> + */
> +void snd_pcm_progress_under_stream_lock(struct snd_pcm_substream *substr=
eam)
> +{
> +	if (PCM_RUNTIME_CHECK(substream))
> +		return;
> +	if (snd_pcm_buffer_access_blocked(substream->runtime))
> +		return;

[Severity: Medium]
Can checking snd_pcm_buffer_access_blocked() here silently drop pointer
updates, wakeups, and final capture SNDRV_PCM_STATE_DRAINING tails?

snd_pcm_hw_refine_with_lock(), snd_pcm_hw_params(), snd_pcm_hw_free(),
snd_pcm_action_nonatomic(), and snd_pcm_action_group() all call
snd_pcm_buffer_access_lock() before checking stream state (and
SNDRV_PCM_IOCTL_RESET legitimately holds buffer_accessing negative while
SNDRV_PCM_STATE_RUNNING):

CPU0                                CPU1
snd_pcm_hw_refine_with_lock()
  snd_pcm_buffer_access_lock()
    buffer_accessing =3D -1
                                    snd_pcm_progress_under_stream_lock()
                                      snd_pcm_buffer_access_blocked()
                                      return  <-- update dropped
  hw_params_state_check() -> -EBADFD
  snd_pcm_buffer_access_unlock()

For a capture stream in SNDRV_PCM_STATE_DRAINING, a dropped final tail is
never recovered because neither __snd_pcm_lib_xfer() nor do_pcm_hwsync()
re-polls ops->pointer() in that state, so readers hit !avail and finish
draining with unread samples discarded.  Transitioning capture out of
SNDRV_PCM_STATE_DRAINING once snd_pcm_prepare() commits would avoid the
prepare race without discarding notifications during other ioctls.

Also, exposing snd_pcm_buffer_access_blocked() in include/sound/pcm.h is not
mentioned in the commit message or kernel-doc.

> +	if (!snd_pcm_running(substream) &&
> +	    !(substream->stream =3D=3D SNDRV_PCM_STREAM_CAPTURE &&
> +	      substream->runtime->state =3D=3D SNDRV_PCM_STATE_DRAINING))
> +		return;
> +	snd_pcm_update_hw_ptr(substream);

[Severity: Medium]
Does calling snd_pcm_update_hw_ptr() on a capture stream in
SNDRV_PCM_STATE_DRAINING trigger false buffer-wrap extrapolation when
runtime->no_period_wakeup is enabled?

Capture hardware is already stopped via snd_pcm_do_stop() in
snd_pcm_do_drain_init() upon entering SNDRV_PCM_STATE_DRAINING, so
runtime->hw_ptr_jiffies stops advancing.  In snd_pcm_update_hw_ptr0(), the
runtime->no_period_wakeup path compares wall-clock jiffies against
runtime->hw_ptr_jiffies without checking snd_pcm_running(substream), adding
runtime->buffer_size to new_hw_ptr whenever a final tail arrives after half=
 a
buffer duration.

When unread frames exist or delta > 0, avail exceeds runtime->buffer_size a=
nd
snd_pcm_update_state() calls __snd_pcm_xrun(), aborting capture draining wi=
th
-EPIPE and discarding buffered audio; when avail and delta are zero, one
fabricated wrap exposes an entire ring buffer of stale frames as readable.

Similarly, under CONFIG_SND_PCM_XRUN_DEBUG with XRUN_DEBUG_JIFFIESCHECK on a
non-SNDRV_PCM_INFO_BATCH device, a buffered final tail arriving right after=
 a
hw_ptr_jiffies update can be discarded as an invalid jump.  Gating the
wall-clock wrap heuristic (and jiffies check) in snd_pcm_update_hw_ptr0() on
snd_pcm_running(substream) would avoid extrapolating elapsed time on a stop=
ped
capture stream.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-fix-virtio=
-snd-recovery-final-v35-0-01f61ec0cdbd@gmail.com?part=3D2
