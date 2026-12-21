Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816658;
	b=qB8nS82raBQ3jZPIGMzOVYyUabTx/xINoP1TkiJLFt45TsUlll4FIPBmqT1Zi8cyDIS1
	 hW92FaxTwo+JyR9mClYu9Kd0TRybLEhwAUIgSYgDZdHWBghkaZOpC7dPAIyR40M0XuIVr
	 zWHzbMfb5pYm1xU3GN+t4/CjYVz8Bxp+5u3Yl9ONh3jaXORDfUcoB6PEVcYKAo72k14WD
	 US7HPjfQQruBCkCBS+uX+6Dfn8agbfBAB8MUxwVA5jNc4IUb0QfAX2V2fnPRVipfY8vhq
	 b6MRdQRQRfkdL2V8VuAx3552zxAvLKOdlZYhW6/U7JTTZrrgx21mGBJsSadopoWA39Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816658;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rXg/m0jzpGdV7CdDsF4co7yehCcG27Lygg8pQ7F/0CY=;
	b=KEj9G9NmfmIPTeSuls8KzaoyU+VEdrpd3+WWSH++0dxh5ixItSZ9OVkqxiNEyM/VJouN
	 o0TLYl6I5t/hFFV7yzTu9C5g6pNP+XdRtniEqKKFrwkYGkUILdtUDbLUmCeKz124ahVdh
	 r6gas01u0oCGPCCg653ykPXe5snWekKuP0DKfrCA77zzXQ2yh7neyoMF4g+9uZy9neMC1
	 ngDKENXEQzD1mb/T6ldP1XqAnHyMFGuFzhTZKMgJeIkd7P4BAdU7CTyJKAa2hZi/yo6df
	 MdC90hFaCJrzcUSFprnXLwJzTUGOEdJbfXjh2t3KIMjNvHKCQxWZVfpBkcNhIwMF8kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EstI+ydY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A39B606A31A;
	Mon, 21 Dec 2026 01:30:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EstI+ydY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C7631F000D9;
	Mon, 21 Dec 2026 01:30:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797816657;
	bh=rXg/m0jzpGdV7CdDsF4co7yehCcG27Lygg8pQ7F/0CY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EstI+ydYjrRA9QDqfs2BBjp3sENaO1Ixk/m/fNnYF67tE7DiDL28NfXLI192r3tgc
	 PDuEhTuOR5iF/AX3pC8RHh7/vOdyL7kAZpWNSANXOyj5lXbFy1X1GhKWcRLaw94we5
	 qPSM1nv0boVeQMu6f2MdGbdDbLP9r3SShdhUUSSZ0aJGsmTEXMajugmkXtGhrwiU0d
	 hCWav0gJvzhoOn36JDzFWG1JmpdioAnqgdb0pK2sCxFGTjjZ1gohxDHRu0ap2PQweG
	 iSkgM24YvurkjNyXZ0BPo/Lti/R9PHrd2F5Nh+YIrchyvFkRU1Dw/ugJyzaUFlwd83
	 oZfn4xYmVg3og==
Message-ID: <sashiko-outbox-280814@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v36 04/16] ALSA: pcm: let IOCTL1_RESET finish the
 pointer rebase
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>
Cc: linux-sound@vger.kernel.org, virtualization@lists.linux.dev, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261221-fix-virtio-snd-recovery-final-v36-4-7d78a4654466@gmail.com>
References: <20261221-fix-virtio-snd-recovery-final-v36-0-7d78a4654466@gmail.com>
 <20261221-fix-virtio-snd-recovery-final-v36-4-7d78a4654466@gmail.com>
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
Date: Mon, 21 Dec 2026 01:30:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: pcm: snd_pcm_reset_finish() defers playback
  auto-silencing
--

commit c3e998348664459c7197acbbe84a216a7fd215dd
Author: Joonho Lee <mynameisjune111@gmail.com>

ALSA: pcm: let IOCTL1_RESET finish the pointer rebase

This commit adds snd_pcm_lib_reset() and snd_pcm_reset_finish() so drivers
handling SNDRV_PCM_IOCTL1_RESET can rebase hw_ptr and appl_ptr together
under the stream lock and return SNDRV_PCM_RESET_DONE.

> diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
> index c29f3f4fad202..1236408e7c131 100644
> --- a/sound/core/pcm_native.c
> +++ b/sound/core/pcm_native.c
> @@ -2016,28 +2016,63 @@ static int snd_pcm_pre_reset(struct snd_pcm_subst=
ream *substream,
>  	}
>  }
> =20
> -static int snd_pcm_do_reset(struct snd_pcm_substream *substream,
> -			    snd_pcm_state_t state)
> +static void snd_pcm_rebase_reset(struct snd_pcm_runtime *runtime)
>  {
> -	struct snd_pcm_runtime *runtime =3D substream->runtime;
> -	int err =3D snd_pcm_ops_ioctl(substream, SNDRV_PCM_IOCTL1_RESET, NULL);
> -	if (err < 0)
> -		return err;
> -	guard(pcm_stream_lock_irq)(substream);
>  	runtime->hw_ptr_base =3D 0;
>  	runtime->hw_ptr_interrupt =3D runtime->status->hw_ptr -
>  		runtime->status->hw_ptr % runtime->period_size;
>  	runtime->silence_start =3D runtime->status->hw_ptr;
>  	runtime->silence_filled =3D 0;
> +}
> +
> +/**
> + * snd_pcm_reset_finish - finish a driver-managed RESET
> + * @substream: PCM substream with the stream lock held
> + *
> + * Call after synchronizing the driver's private pointers and return
> + * SNDRV_PCM_RESET_DONE from IOCTL1_RESET. A later linked member may fail
> + * without rolling this member back.
> + */
> +void snd_pcm_reset_finish(struct snd_pcm_substream *substream)
> +{
> +	struct snd_pcm_runtime *runtime =3D substream->runtime;
> +
> +	snd_pcm_rebase_reset(runtime);
> +	runtime->control->appl_ptr =3D runtime->status->hw_ptr;
> +}
> +EXPORT_SYMBOL_GPL(snd_pcm_reset_finish);

[ ... ]

>  static void snd_pcm_post_reset(struct snd_pcm_substream *substream,
>  			       snd_pcm_state_t state)
>  {
>  	struct snd_pcm_runtime *runtime =3D substream->runtime;
> +
>  	guard(pcm_stream_lock_irq)(substream);
> -	runtime->control->appl_ptr =3D runtime->status->hw_ptr;
> +	if (!runtime->reset_appl_ptr_done)
> +		runtime->control->appl_ptr =3D runtime->status->hw_ptr;
>  	if (substream->stream =3D=3D SNDRV_PCM_STREAM_PLAYBACK &&
>  	    runtime->silence_size > 0)
>  		snd_pcm_playback_silence(substream, ULONG_MAX);

[Severity: Medium]
Can deferring snd_pcm_playback_silence() to snd_pcm_post_reset() skip
initial playback auto-silencing when a driver returns SNDRV_PCM_RESET_DONE?

snd_pcm_reset_finish() clears silence_filled and sets appl_ptr =3D hw_ptr,
then releases the stream lock before snd_pcm_post_reset() runs.  On a
running playback stream with 0 < silence_size < runtime->boundary, an
interrupt in that window can advance hw_ptr ahead of appl_ptr:

CPU0 (reset)                      CPU1 (interrupt)
snd_pcm_reset_finish()
  silence_filled =3D 0
  appl_ptr =3D hw_ptr (H)
unlock(stream_lock)
                                  snd_pcm_period_elapsed()
                                    hw_ptr advances to H + delta
snd_pcm_post_reset()
  lock(stream_lock)
  /* appl_ptr stays H */
  snd_pcm_playback_silence()      <-- noise_dist wraps, returns early

Because reset_appl_ptr_done is true, snd_pcm_post_reset() does not re-sync
appl_ptr.  In snd_pcm_playback_silence(), appl_ptr - new_hw_ptr wraps by
runtime->boundary so noise_dist >=3D runtime->silence_threshold, returning
early and leaving stale audio in the ring buffer.

Similarly, if a later member of a linked group fails do_action in
snd_pcm_action_group(), snd_pcm_post_reset() never runs for an earlier
member that completed snd_pcm_reset_finish(), leaving it with
silence_filled =3D=3D 0 and unsilenced audio.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-fix-virtio=
-snd-recovery-final-v36-0-7d78a4654466@gmail.com?part=3D4
