Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816755;
	b=MEi0DkEsoFWlIQUOlt5pcTS5vekg3f11Jr/EK26TNN2xAH4niQF4e0bytOZal3HybRMC
	 VvjM1vakIg9mg/tZqiBLXkKiOyLwbvIZx4IYI5FYSHyt27kPMNYK//JPl7kdzJUTlrp+6
	 GY66b0fY/4ZD7ZWdKvL5q+fgqoLkoL3ly5CQJjpNHxpmEffEdNYNJItCY4wgjubxjSnyi
	 Fgh+Qohf62eXiCRR1VzV4u2HpUeZh1LmM4cgjtyjUkrqTjQVOP6z07RaAcqS3xNLij/UI
	 sutTOeF3q9raYjkaYdiBYAzHl4O/XoA9fhY4LFpjQEMt3SUuAMrusvbabwOO2S3Obwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816755;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RQFMiled1q1fE6/QWQvu/Io+Vtkbxl4V6dKDytxdnm0=;
	b=aCkm9nlVQS6Ea19f4xEsj8x9nVEDjr8M4OdND652nkoGU0ITXTvR0qmX/sh8LKmthNqo
	 lJXBJGDRIfPNceFp3ALWMs5pcysN6/0nIOQL8DpB8DJVzA7T4SidxefsiLO4uzzQswVJK
	 q3mb3lB9LlIeIvRZJxbJHMCVosL0eI2V/ecP6j1uGtDA9I5cKlvGQzjluDqMArcpLtFP1
	 JWMdxw1WqnhZnnLY7ji2YpJ0cNzv8jQakCm4y+keHq/a/ZZmA2K6Sb9PCQtztj2Ui1oEr
	 lhM+7Cp21E3SXEn/NrTWJQ4moqnm0SP47powoY/tmLs6pMIxhdre2qhYsaFLaoDN+zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kHbT0d7H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 870C0606A31A;
	Mon, 21 Dec 2026 01:32:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kHbT0d7H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7BE61F000D9;
	Mon, 21 Dec 2026 01:32:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797816755;
	bh=RQFMiled1q1fE6/QWQvu/Io+Vtkbxl4V6dKDytxdnm0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kHbT0d7HgnbiyhMM12Emf14mC0IAH+6yXjZgJ+Fnmm23fkixbOW325fORL0SxOHZw
	 9O+88oAuNB56DYsPcOlQRTwaRcc/vMsg+gyZRXuY535ZJt6utaddw17xKoK5xQ2hVd
	 9xwf6kyp85oQvaQugXiQyV1yfpRaIi5z34PRsB4FSFd2ctJ3sHoSpnuPrXAhQ3FjoV
	 aQrxM4wOEXNB+IraUXHQM6j/0e/P7eGGjoBucEHvQDXVq54oMJ1cRtieOr6EndEYqM
	 fnvwGb57r1pBo3gpfYwg0A383Q0MQjVlGO8aNiPuYByywu+U5sV+d3MMga/N+3HpSG
	 t3bBSrz4EWvJA==
Message-ID: <sashiko-outbox-280819@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v36 03/16] ALSA: pcm: report partial progress without
 ticking the timer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>
Cc: linux-sound@vger.kernel.org, virtualization@lists.linux.dev, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261221-fix-virtio-snd-recovery-final-v36-3-7d78a4654466@gmail.com>
References: <20261221-fix-virtio-snd-recovery-final-v36-0-7d78a4654466@gmail.com>
 <20261221-fix-virtio-snd-recovery-final-v36-3-7d78a4654466@gmail.com>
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
Date: Mon, 21 Dec 2026 01:32:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ALSA: pcm: capture DRAINING skips no_delta_check in
  snd_pcm_update_hw_ptr0()
- [Medium] ALSA: pcm: capture DRAINING lifecycle drops post-STOP
  transfers
--

commit e86f1a08f6624e3a0c62a8fa87497ed98ade1225
Author: Joonho Lee <mynameisjune111@gmail.com>

ALSA: pcm: report partial progress without ticking the timer

This commit adds snd_pcm_progress_under_stream_lock() so drivers can
update the PCM pointer and wake readers for partial-period transfers
without counting an elapsed period, and adjusts capture draining handling
in snd_pcm_update_state(), snd_pcm_update_hw_ptr0(), and
__snd_pcm_lib_xfer() to allow reporting a final capture tail after stop.

> diff --git a/sound/core/pcm_lib.c b/sound/core/pcm_lib.c
> index 6ffa350668cd8..831a675511eed 100644
> --- a/sound/core/pcm_lib.c
> +++ b/sound/core/pcm_lib.c

[ ... ]

> @@ -375,7 +381,9 @@ static int snd_pcm_update_hw_ptr0(struct snd_pcm_subs=
tream *substream,
>  	if (delta < 0)
>  		delta +=3D runtime->boundary;
> =20
> -	if (runtime->no_period_wakeup) {
> +	if (runtime->no_period_wakeup &&
> +	    !(substream->stream =3D=3D SNDRV_PCM_STREAM_CAPTURE &&
> +	      runtime->state =3D=3D SNDRV_PCM_STATE_DRAINING)) {
>  		snd_pcm_sframes_t xrun_threshold;
>  		/*
>  		 * Without regular period interrupts, we have to check

[Severity: Medium]
Does excluding capture draining on the outer no_period_wakeup check cause
no_period_wakeup streams to skip goto no_delta_check and fall through to
the period-interrupt sanity checks?

Without period wakeups, delta can legitimately exceed 1.5 periods, which
triggers false "Lost interrupts?" diagnostics in hw_ptr_error() during
capture draining.

Falling through here also runs XRUN_DEBUG_JIFFIESCHECK on stopped capture
streams in SNDRV_PCM_STATE_DRAINING (and on non-SNDRV_PCM_INFO_BATCH
devices without no_period_wakeup).  Because snd_pcm_drain() updates
runtime->hw_ptr_jiffies right before stopping capture hardware, a buffered
tail reported shortly after stop has a small jdelta, causing the check to
rewrite new_hw_ptr in whole period_size steps and drop the final tail
frames.

Jumping directly to no_delta_check for capture SNDRV_PCM_STATE_DRAINING
would avoid both problems.

[ ... ]

> @@ -1920,6 +1928,31 @@ void snd_pcm_period_elapsed_under_stream_lock(stru=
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
> + * Drivers must serialize buffer replacement against this notification.
> + */
> +void snd_pcm_progress_under_stream_lock(struct snd_pcm_substream *substr=
eam)
> +{
> +	if (PCM_RUNTIME_CHECK(substream))
> +		return;
> +	if (!snd_pcm_running(substream) &&
> +	    !(substream->stream =3D=3D SNDRV_PCM_STREAM_CAPTURE &&
> +	      substream->runtime->state =3D=3D SNDRV_PCM_STATE_DRAINING))
> +		return;
> +	snd_pcm_update_hw_ptr(substream);
> +	snd_kill_fasync(substream->runtime->fasync, SIGIO, POLL_IN);
> +}
> +EXPORT_SYMBOL_GPL(snd_pcm_progress_under_stream_lock);

[Severity: Medium]
Can snd_pcm_progress_under_stream_lock() still drop a post-stop capture
tail because of how capture draining transitions to SNDRV_PCM_STATE_SETUP?

sound/core/pcm_native.c:snd_pcm_do_drain_init() {
    ...
			new_state =3D snd_pcm_capture_avail(runtime) > 0 ?
				SNDRV_PCM_STATE_DRAINING : SNDRV_PCM_STATE_SETUP;
			snd_pcm_do_stop(substream, new_state);
			snd_pcm_post_stop(substream, new_state);
    ...
}

When userspace has already read all completed periods before calling
SNDRV_PCM_IOCTL_DRAIN, snd_pcm_capture_avail() is 0 while a partial-period
transfer is still in flight.  snd_pcm_do_drain_init() then transitions the
stream straight to SNDRV_PCM_STATE_SETUP under the stream lock, so the
state check in snd_pcm_progress_under_stream_lock() silently discards the
final short transfer when the driver reports it.

Even when pre-stop frames are buffered so the stream enters
SNDRV_PCM_STATE_DRAINING, __snd_pcm_lib_xfer() does not poll
ops->pointer() in capture draining and calls snd_pcm_drain_done() as soon
as those frames are read, racing with and dropping a pending post-stop
tail.  do_pcm_hwsync() and snd_pcm_status64() also still skip
snd_pcm_update_hw_ptr() in capture draining.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-fix-virtio=
-snd-recovery-final-v36-0-7d78a4654466@gmail.com?part=3D3
