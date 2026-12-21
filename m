Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816421;
	b=au8agUQZQGIQ3+9jao6HOyqCd4QH1X0oOwVG1iocHzovkLnU8hI3MoRU2WavAaK7JKdi
	 /DrFYSGza3o/VYDtV/HI6tUUIfZpJoc8syROSEIuvWLMXGW5Ms7ZhDLPwLIexyc83G2eR
	 yZ/rT/gIGJVrrpaU7K/UwbLVEiGb19REOQBskIa2TjLxTIYs033lHsOwTIQIbe72YdUQU
	 +NSx9rdQwzOvJjSKXf1M0Do3BObFKBuL/b/bQUQlakLus7qzkZr/Zgg+7uxp/h0e8B+a2
	 88vNjrRKyyrFHGlhgfPbk9azfMkOOJ69hMKwmWSM7yu99eS9d0gPV8REBSkERLHbVTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816421;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HgsbGuDP0J0jYiUWjyjjm4FsSzO5Nv7QJXPLKuHydFo=;
	b=JHGdyzYY74dVjADnEqrzw4JDcH9b7iQV/ff7f4Sof8c+omrU2liIrUSbbRorAiK/prnF
	 uPQp1Ebeq3chrAYopCqR2Br8mdrB/CbR2jbv/iCrALlZ8D/egfjTJcAVsbjRJMPpWjauA
	 uXdY4diOx1IB+2i36hLevLTlfAB5sqXMLsA3uMFEN2KEopIK5AzSgDnUxoISkiAxm4fA2
	 29xJJkEasROq2LCAHw6eK1/3arWyBJ8G6o6Up80asuMhb+9N6KjqsserOpLRtQhqKrSKs
	 k1XFiHywH+MdqOBXO37aNGZMHk/A8rfRJ99sbz5VeYcW6XHgGbDpJ8jYjDzT7P8L/ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D9JV3C0R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64BF7606A31A;
	Mon, 21 Dec 2026 01:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D9JV3C0R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A05F11F000D9;
	Mon, 21 Dec 2026 01:26:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797816421;
	bh=HgsbGuDP0J0jYiUWjyjjm4FsSzO5Nv7QJXPLKuHydFo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D9JV3C0R6fjscYLfPvHeoC8+WGKFS+4cyOrpMI03H+9HZ0TtMNYeCd0dxdOaBhCTr
	 fCBnU748jnzHq3fv0kYraw+P55xocpQlyc9PuK1/m2382SIbjOVeSG/a+7EbJ8jCw9
	 ob1dqHKtIKE2TzwZDFFOVsLBHJnJa5F6Z+Bj8gR7U4Cp2D8ws51tUFtB1zn7lS2jIv
	 Dm+I68qpkv6K2/T1Ce7uiZSsjc+JwBuhOQemnVDNrCM5/UkQRe+Fxr61h5Q47sXLPy
	 GFVuer5BPGb4aJFx6FP0ZJghnv0iipcHCdxcwXZ+W2EfWyHofDthO/x/87hKRsnZsU
	 JHChNF9VZznpw==
Message-ID: <sashiko-outbox-280810@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v36 06/16] ALSA: pcm: allow indirect playback to reuse a
 pointer snapshot
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>
Cc: linux-sound@vger.kernel.org, virtualization@lists.linux.dev, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261221-fix-virtio-snd-recovery-final-v36-6-7d78a4654466@gmail.com>
References: <20261221-fix-virtio-snd-recovery-final-v36-0-7d78a4654466@gmail.com>
 <20261221-fix-virtio-snd-recovery-final-v36-6-7d78a4654466@gmail.com>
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
Date: Mon, 21 Dec 2026 01:26:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ALSA: pcm: undocumented locking and internal appl_ptr API in
  indirect helper
--

commit e43cd44e7a61fc78c5ffad51d879c7b0ed6d4c87
Author: Joonho Lee <mynameisjune111@gmail.com>

ALSA: pcm: allow indirect playback to reuse a pointer snapshot

This commit splits snd_pcm_indirect_playback_transfer() into a helper
that takes a caller-supplied appl_ptr snapshot, keeping the original
function as a wrapper.

> diff --git a/include/sound/pcm-indirect.h b/include/sound/pcm-indirect.h
> index 98e06ea73b2bb..ed73bf8ef4237 100644
> --- a/include/sound/pcm-indirect.h
> +++ b/include/sound/pcm-indirect.h
> @@ -28,15 +28,17 @@ typedef void (*snd_pcm_indirect_copy_t)(struct snd_pc=
m_substream *substream,
>  					struct snd_pcm_indirect *rec, size_t bytes);
> =20
>  /*
> - * helper function for playback ack callback
> + * Playback transfer using a caller-supplied application pointer snapsho=
t.
> + * Passing rec->appl_ptr refills previously accepted data without accept=
ing
> + * additional application progress.
>   */
>  static inline int
> -snd_pcm_indirect_playback_transfer(struct snd_pcm_substream *substream,
> -				   struct snd_pcm_indirect *rec,
> -				   snd_pcm_indirect_copy_t copy)
> +snd_pcm_indirect_playback_transfer_appl_ptr(struct snd_pcm_substream *su=
bstream,
> +					    struct snd_pcm_indirect *rec,
> +					    snd_pcm_indirect_copy_t copy,
> +					    snd_pcm_uframes_t appl_ptr)
>  {
>  	struct snd_pcm_runtime *runtime =3D substream->runtime;
> -	snd_pcm_uframes_t appl_ptr =3D runtime->control->appl_ptr;
>  	snd_pcm_sframes_t diff =3D appl_ptr - rec->appl_ptr;
>  	int qsize;

[Severity: Low]
Should this helper document its locking and snapshot-ordering
requirements instead of asking callers to pass rec->appl_ptr directly?

snd_pcm_indirect_playback_transfer() was previously scoped to ops->ack,
where the PCM core serializes it with ops->pointer.  Because the new
helper mutates rec without internal locking, callers must hold the lock
serializing struct snd_pcm_indirect across pointer, ack, and prepare.

The appl_ptr snapshot also needs to be taken under that same lock.  If
rec->appl_ptr advances between sampling appl_ptr and calling this
helper, diff becomes negative and it returns a spurious -EPIPE.

Requiring callers to pass rec->appl_ptr for refills also exposes
internal struct snd_pcm_indirect state; splitting out a dedicated refill
helper for the hw_ready/sw_ready copy loop would avoid that.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-fix-virtio=
-snd-recovery-final-v36-0-7d78a4654466@gmail.com?part=3D6
