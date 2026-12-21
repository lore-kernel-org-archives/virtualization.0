Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797817302;
	b=4NdPkD/m2Jk/j0AazqfsJzFCidlmMeKCgK4cu8orV51AlBE8VJU0AZ/4rn9EGIiqpm7i
	 XlOnVTUioGIbJASEFadAjZW7lu4bH8M5/Jig0l6hmo6vN2nCc481Iae/SA3V0ZfU/Wi3l
	 PrHmLgo6Tj/e91i6oRQevpcsFS6xol+IL3/hLMFl2JS38r8kuXhQ3jaMxe9hQfAX5wKIQ
	 KZSKNzf8hcZ6y+6pZVE2JlBdnuT3dsmdXWzjjevN7B7QUA65uVJR9EMODaEL+GtsznCVQ
	 hRIjVUKm0lCkHun1scsYcD2UHSDtgfiNPyCDJlbbc/DOaWdw8pYiqV0w97NHievtY6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797817302;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e27bKIc8mxpFzQF+drA0XYKkLngPkTsk+pStfZPbNcM=;
	b=qIq/NGzhcJKyHUOnXm7pScChJ6I9TH/BkX+quKgRZsecSLoLwMuxzhptfm0M8Jkq9V/E
	 uVszvm6a6ffBqd5njDrKN+XdGeP5PA+lRjgfUavchrBplV97wFj9p9WQIRZcky9fqgGnd
	 UZHxM5MFbQ6jod3Uu3KO2/29B0WkoY89Koa3Ku4SQEhJRXgQ2/sC/B77WQ9Zv6Sex9VLd
	 YCaH487HhW+7XTnoZ6qQUG1zYgctUPlPQXF5ZGvfnS+N/DsNRUi5FemegIMHxRuyAZBm8
	 j0xZiPIaxHfUxqUboMQi0iMl493tBz8c7pCAftINubuvw+TtX+gR3PqIoHrxkxJbMlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8ZE2y9Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37AAB606A31A;
	Mon, 21 Dec 2026 01:41:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8ZE2y9Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88C391F000D9;
	Mon, 21 Dec 2026 01:41:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797817301;
	bh=e27bKIc8mxpFzQF+drA0XYKkLngPkTsk+pStfZPbNcM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j8ZE2y9Yt8snmq4R85ImN3DqOfl2alfsVCb/slGOlgQZJK5nfNCPLZZQbuvLG1uJi
	 mfq5WPqjzhayNeeRu2nYTFJGACTdAcVMP9pK6r9VTZmD8wdLjSFe5+KCOgmV+uZ7os
	 8AFZyRI+EjNPUZTZTRGl67UqcN2/HJkuw3sN88a83QSINGrss3AGmsPKRgLlXK8aEO
	 YOR1oroI7T0QwEkaO9nJ6e+lLqefNlpHX11bX2GbIege+ZV8l7QSnQ3hDB4Bp/5vaD
	 gd1pRppYt2B+z1EdoL0XoMK3F/Kp8Tlz6kIVe/CVU/3Es6iYg422VCpZJGbyorkN88
	 b/YsxyihgtWwg==
Message-ID: <sashiko-outbox-280837@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v36 16/16] docs: describe virtio-sound capture and reset
 policies
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>
Cc: linux-sound@vger.kernel.org, virtualization@lists.linux.dev, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261221-fix-virtio-snd-recovery-final-v36-16-7d78a4654466@gmail.com>
References: <20261221-fix-virtio-snd-recovery-final-v36-0-7d78a4654466@gmail.com>
 <20261221-fix-virtio-snd-recovery-final-v36-16-7d78a4654466@gmail.com>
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
Date: Mon, 21 Dec 2026 01:41:41 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] docs: virtio-snd playback RESET EBUSY recovery advice
  contradicts ALSA core
- [Low] docs: virtio-snd omits capture buffer retention past hw_free()
--

commit b2f4421067b181644454c3babd1f41bd64b6977d
Author: Joonho Lee <mynameisjune111@gmail.com>

docs: describe virtio-sound capture and reset policies

This commit documents the virtio-snd module parameters, capture buffer
allocation and response handling, playback reset behavior, and late PCM
control reply handling in kernel-parameters.txt and
alsa-configuration.rst.

> diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/s=
ound/alsa-configuration.rst
> index 6a0af5423e409..2d5146b0e712b 100644
> --- a/Documentation/sound/alsa-configuration.rst
> +++ b/Documentation/sound/alsa-configuration.rst
> @@ -2537,6 +2537,54 @@ midi_devs

[ ... ]

> +The request buffers remain
> +allocated from hw_params until hw_free.

[Severity: Low]
Are capture request buffers always freed in hw_free()?

virtsnd_pcm_hw_free() skips virtsnd_pcm_msg_free() while
virtsnd_pcm_msg_pending_num(vss) is non-zero.  If virtsnd_pcm_wait_empty()
times out during virtsnd_pcm_release_locked(), the capture request pages
stay allocated past hw_free().

They are only freed on a later virtsnd_pcm_hw_params() call once the
queue drains, or in virtsnd_remove().  Also, there is a stray line break
after "remain".

[ ... ]

> +Playback RESET can return EBUSY while the device still owns submitted
> +periods. Stop playback and wait for those requests to return before retr=
ying.

[Severity: Low]
Does the suggested recovery for a playback reset returning -EBUSY work
with ALSA core?

Stopping playback via snd_pcm_drop() or snd_pcm_drain() moves the stream
to SNDRV_PCM_STATE_SETUP, where snd_pcm_pre_reset() rejects a retried
reset with -EBADFD; userspace has to call prepare instead, which resets
the substream.

Pausing playback keeps the stream in SNDRV_PCM_STATE_PAUSED, where reset
is allowed, but playback pause only sends VIRTIO_SND_R_PCM_STOP and not
VIRTIO_SND_R_PCM_RELEASE, so submitted periods are not guaranteed to
return while paused.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-fix-virtio=
-snd-recovery-final-v36-0-7d78a4654466@gmail.com?part=3D16
