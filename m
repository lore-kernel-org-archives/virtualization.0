Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797083701;
	b=zm5ykfwRMMOZ++WYdC/xhSYkZ3WUFz9CTV+CgoWvgCw11eBYRVXtI3ufz0Lvy0cwRgJP
	 uGcdK3p6gsE+pB1fpHK0I+QaZuMt1Kvyb4siyYWbAzDrCwlwSNw7b9UsosftaUB9ry3dg
	 h/quNW7NZA0jZDqUa/a6uQWzvmTvXOP500ouuft+LHxPmraz6e8+d6MVFTCF/GSQUlFNE
	 18o+uUQropCK8ADpemKML8iFWatqZNTTpxfbqDY2no/XrxbIQhjyO3Up9oo9vP+DDf0O2
	 pqrlh64I/3tzyRoYXbcsyjN9GtedD9g7U3CZFQfRJB3bDTTHyp/gVo+2OyPSDdB5EzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083701;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j+Cw0FR5zTQN2eFaI/fY+pGuNdgod1+VoFdcmUCcBy0=;
	b=p0i5BiA1TJQ0ZZcGCVhGoe74Pnz3cUNPSxmK+9d00KeQQAouNG+MeSYTfm+rwWEmFlsr
	 9AQCSISrjcvhUqhgGwLvZRKlHRZK5CZHXily9RDnEbhRAy0zPkIwnaWo+dMV9V5kaAxve
	 1lZenhlaKp/H5ARlIViJWVOp4GnT51rZj4LCeefzhDPXBlZbbXpoMT78PkuocJh4zmFej
	 Ucc+F/btfBBhekYu4clTt6WXHbxjvoU7sACXDWFrY+QyQyNyM2T7yXNv4G7eMGKQgcghl
	 a13kxZPdG5ek0VxL7sOMmvNrGkMIBJdw00vlm16eyrrNhoP2X13ZPL12HhquC2jskIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ENPZsBMP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 354BF606A31A;
	Sat, 12 Dec 2026 13:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ENPZsBMP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E70D1F01564;
	Sat, 12 Dec 2026 13:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797083700;
	bh=j+Cw0FR5zTQN2eFaI/fY+pGuNdgod1+VoFdcmUCcBy0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ENPZsBMPXuiW9lbDGv2QE09HrxNE7msxZduevYKIHA0zh2haAmaYm1+OK9NRM6ra5
	 Gfk/zlksLqkjMBdZi567ccqx5Q1E0JN0lQPrcwvWzNcqE+/xcrcBTB87wlG9fr16Ew
	 +YxDdGwGITHRwmol6TLkL5It2SMWudy16uoqVTj45nO0nQTy3jwYMx9+P8BgNQ1RJj
	 VHMtqQPTT+g80a70GhQYgD4Pqyv7VzJY1XnW/GPxwxC6YzCZL5CVbQF4QF9HRgZ66A
	 DrmJvVX1w49VzElgaeo+7USh4tFl4dwVQCguVEGlnXNkOpPPjHc4CNuZuE7O1/08KQ
	 Ln8jOMvsFpukw==
Message-ID: <sashiko-outbox-265613@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v35 03/16] ALSA: pcm: add an optional reset operation
 under the stream lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>, linux-sound@vger.kernel.org
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261212-fix-virtio-snd-recovery-final-v35-3-01f61ec0cdbd@gmail.com>
References: <20261212-fix-virtio-snd-recovery-final-v35-0-01f61ec0cdbd@gmail.com>
 <20261212-fix-virtio-snd-recovery-final-v35-3-01f61ec0cdbd@gmail.com>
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
Date: Sat, 12 Dec 2026 13:55:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ALSA: pcm: incomplete locking contract and kdoc in
  snd_pcm_lib_reset()
--

commit 6f02d8f8665fc40f099d6a82ff354810b8dba840
Author: Joonho Lee <mynameisjune111@gmail.com>

ALSA: pcm: add an optional reset operation under the stream lock

This commit adds an optional reset callback to struct snd_pcm_ops that
runs under the PCM stream lock, and exports snd_pcm_lib_reset() so
drivers can reuse the common pointer reset logic.

> diff --git a/sound/core/pcm_lib.c b/sound/core/pcm_lib.c
> index 1626dcc55892f..ef7649b022af1 100644
> --- a/sound/core/pcm_lib.c
> +++ b/sound/core/pcm_lib.c
> @@ -1768,14 +1768,26 @@ int snd_pcm_hw_params_bits(const struct snd_pcm_h=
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
> + * a zero return does not imply recovery from XRUN. For linked streams,
> + * XRUN handling may drop and reacquire the PCM stream lock.
> + * This helper does not update appl_ptr.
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
Does the locking contract documented for snd_pcm_lib_reset() understate
its requirements?

On running streams this calls snd_pcm_update_hw_ptr(), which requires
IRQs disabled for atomic streams (snd_pcm_stream_lock_irq() or
snd_pcm_stream_lock_irqsave()); a caller holding only the plain stream
lock can deadlock in hardirq.

On linked streams, XRUN or drain completion can reach
snd_pcm_stream_group_ref(), which drops substream->self_group, takes the
group lock, and reacquires substream->self_group.  The comment on
struct snd_pcm_ops.reset in include/sound/pcm.h also omits this drop.

Because of that drop and reacquire, holding any driver lock ordered
inside the stream lock across snd_pcm_lib_reset() risks an ABBA deadlock
(or sleeping in atomic context for a spinlock on a nonatomic stream), not
just locks acquired by pointer or XRUN callbacks.

In addition, snd_pcm_update_hw_ptr() on a running stream can invoke
ops->get_time_info(), ops->fill_silence(), ops->ack(), and
ops->trigger(SNDRV_PCM_TRIGGER_STOP) via snd_pcm_drain_done().

Finally, placing Context: before the main description paragraph causes
kernel-doc to absorb the description into the Context section.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-fix-virtio=
-snd-recovery-final-v35-0-01f61ec0cdbd@gmail.com?part=3D3
