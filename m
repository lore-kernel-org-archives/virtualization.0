Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612396;
	b=bVJOqN81sKEdDfQiBfZsod3lNyKvm0RnMnmmTiX90XSBd0hED6zs+cN/r4y8mV62yITj
	 iimMbLIbdT4XQ+4547jNjxDV1fqNknCEnnKU7oOJWdNrPimfPTdggkr5y6IkqGBZHyJf7
	 hTC55tmjJh9HitCIpEBiEZuUqqT9f0lmJcbQOm3u4b+6hXjJhtPvg/SjRQ1T98T0O4rQA
	 6OLR9mHywLwbpZvblwd+k/oobvSoMjnckN4cPrkYGBNK1NwwJbue3fdu6uVpErr6puj3+
	 87WiGgpaq3ZaCb+/j6uQX1kghsBCSzAqtOELnqGdrNYnsquMmZ7/YVIpT//juDGgVyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612396;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=T9XiJRYeRLN2dt3bA6DqiDJO76yBCSGViu576vJ3sKk=;
	b=hy8KHSE5wCMaTqXAV1FyeuzEtMbVh4s+9xflJfnDP9ePlYZHPUtpK3Ca5reDUSgMy/I0
	 uh5xsM1K+DWnXxiRz0jWacGrc3/9557fXJp/roIwaTkBO4RM5esXp6eIZ6gEypjk+wCkI
	 SaSCwEFk3e0QPvAN1TrDkCrkk2LhZgvO68CQvRvlrzs+VNjtkAIGsaRaHf1MDNn4JLwLr
	 doL8E4pjUluZ9eP8wSMDmM3Bob4EsJD/kkl3BmXz1U3j55Ar0bonvue5w8HgpVxcrm5r+
	 2iB5hnWp7q2EqjL1FQkIYd/ZbhvMAq3F82UsVTrNezXnd7+nA7T7zie7CVl6uP/Pz/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RM+F/Ekw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43411606A31F;
	Mon,  7 Dec 2026 02:59:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RM+F/Ekw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D57AF1F0093B;
	Mon,  7 Dec 2026 02:59:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796612396;
	bh=T9XiJRYeRLN2dt3bA6DqiDJO76yBCSGViu576vJ3sKk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RM+F/EkwCo9WMk9TWf8tcFcxOT6qcBBMwApi5JaU/M7y1Fq5vm9Z+SFDHTn1mVImZ
	 mj5BUxkfkPLBgGFeQr4zyJ3sdVdQdLHLMyzQMAJrMuIiC+To+RvF1tSJYs7izlFBO8
	 w/H4RkThXPW1+sPEqNv/lLvj/epeDtLlIrxU2cpDSkhr1Uej7CTsVbtB+rI/X1KXWx
	 ay3IM7L6b6ENtZc/zQi+I++2pfbE2YKw+2uHTaKBgwYhe7wAr36FtzVmKPK7HiKKpE
	 7JwnZoI0jvcKY2P5cf5koZd7poPoRf8FvjgbJ7QhQiGK/BbZsH2TcA6fjWEEBnfckC
	 M0GskjAH8vdnA==
Message-ID: <sashiko-outbox-253150@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v34 03/16] ALSA: pcm: add an optional reset operation
 under the stream lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>, linux-sound@vger.kernel.org
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261207-fix-virtio-snd-recovery-final-v34-3-819b5b30b259@gmail.com>
References: <20261207-fix-virtio-snd-recovery-final-v34-0-819b5b30b259@gmail.com>
 <20261207-fix-virtio-snd-recovery-final-v34-3-819b5b30b259@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 02:59:55 +0000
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
- [Low] ALSA: pcm: incomplete locking contract and kdoc in
  snd_pcm_lib_reset()
- [Low] ALSA: pcm: duplicated reset rebase logic in
  snd_pcm_reset_substream()
--

commit 44e671f7e98c57cfd515ece612333e57e5fb7db0
Author: Joonho Lee <mynameisjune111@gmail.com>

ALSA: pcm: add an optional reset operation under the stream lock

This commit adds an optional reset callback to struct snd_pcm_ops invoked
under the substream's PCM lock and exports snd_pcm_lib_reset() for drivers
to reuse the common pointer update logic.

> diff --git a/sound/core/pcm_lib.c b/sound/core/pcm_lib.c
> index 72259cd4b48fc..00a9b81bbea8e 100644
> --- a/sound/core/pcm_lib.c
> +++ b/sound/core/pcm_lib.c
> @@ -1766,14 +1766,25 @@ int snd_pcm_hw_params_bits(const struct snd_pcm_h=
w_params *p)
>  }
>  EXPORT_SYMBOL(snd_pcm_hw_params_bits);
> =20
> -static int snd_pcm_lib_ioctl_reset(struct snd_pcm_substream *substream,
> -				   void *arg)
> +/**
> + * snd_pcm_lib_reset - Reset the pointer while holding the PCM stream lo=
ck
> + * @substream: PCM substream
> + *
> + * Context: PCM stream lock held. The caller must not hold driver locks
> + * acquired by the pointer or XRUN callbacks.
> + *
> + * Update a running stream through the ordinary pointer path. Other stat=
es
> + * start at zero. Pointer errors keep the existing RESET return semantic=
s;
> + * a zero return does not imply recovery from XRUN.
> + * This helper does not update appl_ptr or acquire the stream lock.
> + *
> + * Return: zero.
> + */
> +int snd_pcm_lib_reset(struct snd_pcm_substream *substream)
>  {
>  	struct snd_pcm_runtime *runtime =3D substream->runtime;
> =20
> -	guard(pcm_stream_lock_irqsave)(substream);
> -	if (snd_pcm_running(substream) &&
> -	    snd_pcm_update_hw_ptr(substream) >=3D 0)
> +	if (snd_pcm_running(substream) && snd_pcm_update_hw_ptr(substream) >=3D=
 0)

[Severity: Low]
Does the documented locking contract for snd_pcm_lib_reset() and
struct snd_pcm_ops.reset in include/sound/pcm.h hold for linked streams?

On a running linked stream, snd_pcm_lib_reset() -> snd_pcm_update_hw_ptr()
-> __snd_pcm_xrun() -> snd_pcm_stop() -> snd_pcm_action() ->
snd_pcm_stream_group_ref() can temporarily drop and reacquire the substream
lock when a concurrent linked-peer action holds the group lock:

sound/core/pcm_native.c:snd_pcm_stream_group_ref() {
    ...
		/* re-lock for avoiding ABBA deadlock */
		snd_pcm_stream_unlock(substream);
		snd_pcm_group_lock(group, nonatomic);
		snd_pcm_stream_lock(substream);
    ...
}

Because of that lock drop, holding any driver lock across
snd_pcm_lib_reset() can trigger an ABBA deadlock (or sleep in atomic context
on nonatomic streams if the driver lock is a spinlock), and any driver state
read or updated before calling snd_pcm_lib_reset() is not atomic with the
post-call state.

In addition, snd_pcm_update_hw_ptr0() can also invoke ops->get_time_info,
ops->fill_silence, ops->ack (via indirect PCM helpers), and
ops->trigger(SNDRV_PCM_TRIGGER_STOP) on playback drain completion.

Finally, placing Context: before the main description paragraph causes
kernel-doc to fold the description into the Context section instead of
Description.

[ ... ]

> diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
> index c4d922b636333..70450439525c7 100644
> --- a/sound/core/pcm_native.c
> +++ b/sound/core/pcm_native.c
> @@ -2005,11 +2005,35 @@ static int snd_pcm_pre_reset(struct snd_pcm_subst=
ream *substream,
>  	}
>  }
> =20
> -static int snd_pcm_do_reset(struct snd_pcm_substream *substream,
> -			    snd_pcm_state_t state)
> +static int snd_pcm_reset_substream(struct snd_pcm_substream *substream,
> +				   bool for_prepare)
>  {
>  	struct snd_pcm_runtime *runtime =3D substream->runtime;
> -	int err =3D snd_pcm_ops_ioctl(substream, SNDRV_PCM_IOCTL1_RESET, NULL);
> +	int err;
> +
> +	if (substream->ops->reset) {
> +		/*
> +		 * Complete this member before releasing its PCM lock. A later
> +		 * linked member may fail; RESET has no group rollback operation.
> +		 */
> +		guard(pcm_stream_lock_irq)(substream);
> +
> +		err =3D substream->ops->reset(substream);
> +		if (err < 0)
> +			return err;
> +		runtime->hw_ptr_base =3D 0;
> +		runtime->hw_ptr_interrupt =3D runtime->status->hw_ptr -
> +			runtime->status->hw_ptr % runtime->period_size;
> +		runtime->silence_start =3D runtime->status->hw_ptr;
> +		runtime->silence_filled =3D 0;
> +		runtime->control->appl_ptr =3D runtime->status->hw_ptr;
> +		if (!for_prepare && substream->stream =3D=3D SNDRV_PCM_STREAM_PLAYBACK=
 &&
> +		    runtime->silence_size > 0)
> +			snd_pcm_playback_silence(substream, ULONG_MAX);
> +		return 0;
> +	}

[Severity: Low]
Can the locked pointer rebase and playback silence logic here be factored
into a small static helper?

The hw_ptr_base/hw_ptr_interrupt/silence_start/silence_filled updates
duplicate the legacy SNDRV_PCM_IOCTL1_RESET branch right below it in
snd_pcm_reset_substream(), and the appl_ptr rebase plus
snd_pcm_playback_silence() call duplicates snd_pcm_post_reset(), which makes
the two paths easy to drift apart on future changes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-fix-virtio=
-snd-recovery-final-v34-0-819b5b30b259@gmail.com?part=3D3
