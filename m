Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816720;
	b=KaCJ6EMMUdvgT+y7e6SNyZyr7jDkOEVeGIur0cUH2EtH1yuQTYcCtaA8siG/qgbhd1ua
	 TaVgVxYkYVjg9w36GpKA2BBXlNWfEyW5M2Uym0GyWgVlEgzXplhKVhZFdheVDGyJbYKK2
	 jxJXerRlTt/bqPPWQcBKI4fCGsubfna5Dq7KVzAHMvHBSqK1/zWGUmOUzHAmWw6KsRTae
	 TfAGz+Qeq90mGHucnC4TfGpQnp1ZD3MouEoMfsN/oQ1xcTatzgMVFTocOovcqrnFX6TPJ
	 CDpaLuAcLX+XtK8Y/iRUG+CyX2SC/woQj2b7qAdF2OH4FVggLw6NJvFTMllHzB9eAvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816720;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EGCKvQYeXD7BeX+kd76/0iC9+e+grVfiw94+RWisArs=;
	b=3Ej7h6aFtOhGr0tAi5OHZ7pT/tU9U7QflUgzaIi9FbgH9cV27tjlQSg1bJXFkqD8wavj
	 1O3YweFVn8qMF+1yi8Uj+b1WVXtlriruNVmXH+Zm1Aft7kaEP2DYrcJs+r3VbcT8SnE4M
	 31FI9vmnNGr+6dMsn8ldIib1HVO3zGizOrXGcEzRfCsriCI1qSx7LsWzga6tpFQku3Myi
	 6cMwkXQpOOf8p+xo1bzEECaEi78i4/CEe2udzWLfigvO7wK+jGPQ9wdZ5fa+IKGSVL1Z3
	 CiJdU5vAsG9dCfqlAhcvdhXXJjgCl80ybcZ9y+RU3WQM2EGIoioa6OEtCNPEITox/UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n56ykcFd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D35F606A31A;
	Mon, 21 Dec 2026 01:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n56ykcFd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C98E81F000D9;
	Mon, 21 Dec 2026 01:31:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797816720;
	bh=EGCKvQYeXD7BeX+kd76/0iC9+e+grVfiw94+RWisArs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n56ykcFdTzf5GUn4xAUq0rxj6Ij/gV3RuZ/IwEjPBOjU8fsknUjcCHtpuU+BsGi+U
	 P30hxOK6SgJwduMCtN3VT9kZxf5+qyeMOBgbi724JshVDzEeBTeSNbTABQ5oErDQf3
	 MlRFzYEB0q/ysCsfLs4hmMZlCUyR5qp3nBT2IXjSwYNTyt8JhJnzUB+LzWndN0Peuq
	 WAjyiV+O3TPMf7tjER0vZvUDpHowmVZhhCXClIwB4v5DmSwAJjtIpBDgG00uoxexZ8
	 1uajyXHUdql1S4c1o6vuMbdAP+FzBaUTGCSdBB4dZYUV/YoHBiTdZIaMdTnFHNjye4
	 XBxXybcTARKJA==
Message-ID: <sashiko-outbox-280817@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v36 02/16] ALSA: pcm: preserve pending sync_stop
 requests during cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>
Cc: linux-sound@vger.kernel.org, virtualization@lists.linux.dev, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261221-fix-virtio-snd-recovery-final-v36-2-7d78a4654466@gmail.com>
References: <20261221-fix-virtio-snd-recovery-final-v36-0-7d78a4654466@gmail.com>
 <20261221-fix-virtio-snd-recovery-final-v36-2-7d78a4654466@gmail.com>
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
Date: Mon, 21 Dec 2026 01:31:59 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ALSA: pcm: missing release barrier in
  snd_pcm_request_sync_stop()
- [Low] ALSA: pcm: undocumented locking contract on
  snd_pcm_buffer_access_blocked()
- [Low] ALSA: pcm: missing Fixes trailers for sync_stop and XRUN bug
  fixes
--

commit c55dc48fd6a376aaa9cb877aa9e73c63de8b45df
Author: Joonho Lee <mynameisjune111@gmail.com>

> ALSA: pcm: preserve pending sync_stop requests during cleanup
>
> A stop request can arrive while the previous stop is being consumed.
> Exchange the pending flag with zero and provide
> snd_pcm_request_sync_stop() for producers. Expose the buffer access
> gate to drivers. Avoid a second XRUN transition when the ACK callback
> has already reported one.
>
> OpenAI Codex assisted with the implementation and commit message.
>
> Signed-off-by: Joonho Lee <mynameisjune111@gmail.com>

[Severity: Low]
This fixes the non-atomic check-then-clear race on stop_operating in
snd_pcm_sync_stop() and the duplicate __snd_pcm_xrun() call on -EPIPE in
pcm_lib_apply_appl_ptr().  Should it include:

  Fixes: 1e850beea278 ("ALSA: pcm: Add the support for sync-stop operation")
  Fixes: 8c721c53dda5 ("ALSA: usb-audio: Fix recursive locking at XRUN duri=
ng syncing")

> diff --git a/include/sound/pcm.h b/include/sound/pcm.h
> index 92ff263e74793..9f6dd73bc0669 100644
> --- a/include/sound/pcm.h
> +++ b/include/sound/pcm.h

[ ... ]

> @@ -705,6 +705,24 @@ DEFINE_LOCK_GUARD_1(pcm_stream_lock_irqsave, struct =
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

[Severity: Low]
Should snd_pcm_buffer_access_blocked() have kernel-doc for its locking
contract?  Unlike SND_PCM_BUFFER_ACQUIRE(), it does a point-in-time
atomic_read() without pinning buffer_accessing, so callers must hold
pcm_stream_lock to avoid TOCTOU races with snd_pcm_buffer_access_lock().

Also, snd_pcm_pre_start() in sound/core/pcm_native.c still open-codes the
same atomic_read(&runtime->buffer_accessing) < 0 check instead of calling
this helper.  And snd_pcm_request_sync_stop() below splits the buffer-access
helpers apart inside this section.

> +
> +/**
> + * snd_pcm_request_sync_stop - request synchronization before the next s=
etup
> + * @substream: PCM substream with a live runtime
> + *
> + * Requests coalesce until snd_pcm_sync_stop() consumes the pending bit.
> + * A request made after that exchange remains pending for the next call.
> + */
> +static inline void snd_pcm_request_sync_stop(struct snd_pcm_substream *s=
ubstream)
> +{
> +	WRITE_ONCE(substream->runtime->stop_operating, 1);
> +}

[Severity: Medium]
Does WRITE_ONCE() here need to be smp_store_release()?

snd_pcm_sync_stop() runs without pcm_stream_lock (for example from
snd_pcm_drop()) and consumes stop_operating with xchg() before calling
ops->sync_stop().  On weakly-ordered architectures, a relaxed WRITE_ONCE()
can become visible before driver stop-state updates made in ops->trigger().

CPU0 (snd_pcm_do_stop)             CPU1 (snd_pcm_drop)
ops->trigger(STOP)
  dsp_stop_processing =3D 1
  spin_unlock(&korg1212->lock)
WRITE_ONCE(stop_operating, 1)
  (reordered ahead of store)
                                   snd_pcm_sync_stop()
                                     xchg(&stop_operating, 0) =3D=3D 1
                                     snd_korg1212_sync_stop()
                                       wait_event_timeout(...,
                                         !dsp_stop_processing, HZ)
                                         <-- sees stale 0, returns early

In sound/pci/korg1212/korg1212.c, spin_unlock(&korg1212->lock) does not
stop WRITE_ONCE() from reordering ahead of dsp_stop_processing.
snd_korg1212_sync_stop() can then return early after xchg() has cleared
stop_operating, risking stale DMA or IRQs during hw_free() or hw_params().

Using smp_store_release(&substream->runtime->stop_operating, 1) pairs with
xchg() in snd_pcm_sync_stop() and orders the driver's stop-state stores.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-fix-virtio=
-snd-recovery-final-v36-0-7d78a4654466@gmail.com?part=3D2
