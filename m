Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612699;
	b=cekvo5Roz5Bt2prFSHAC8vKGOfDEoVAWZhsYZn4flWkeQTcWls9U4AOz/bKboub7s72/
	 os0rBYSqVkgZx0mdiqJZ1f0NQ3wJvTBoM6eK/wkQ74e2sfTM7cA0iNYow8aPk56uK6Umv
	 4MgeWIvCafggu2H7cjqjujUjlelCYgyIsVbqBi2Zq8SVIi6Zj5IJAIx9B4Kget07fCc9U
	 gFv06Q7kO//6BDFPZfKBU4xDOAQw9ZxE9foVJGXsvyFYiDeCNCNWbW/RsPNcZwATNzysh
	 CqjwPBMllbabYeDxFg6EyyRYsaO2bD+lv8C8dIyWZeCIMechK0ywURyQREwqIdi9j1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612699;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=mOtytFAUAMbcFjxOCI/eh+mAKeGa2EizZGNTbU9IzsQ=;
	b=ofonQGi/yOwuJnj2mNJqEAJORgP9ALQxXYm/z0o/A/1XkbhCDkkhKX+vtOg5MP6rXxkB
	 Rk5z50+3sZyDo03n5YNvRuGDyyiCmws50v9FY+kuFhgNZO5W81Yb6ntQdP+QPNpiORIHi
	 LbmDOhLrKsYyrJTkzRjUkZlmjlh/2ufi5HCK0TzcaMf7AVIKc0Fp+tRTQp8sHWBfs+ino
	 L1mOXYYAFuddBa6sPfDdmv9d2MWTcge0RhlCxoRv35FBjnQzgm1DQIip+2Idu6Ei8KsXp
	 n5joFN37PEBh/oqsGb/0QXJSLTEXEf6p52tcE+kImAWOP5jhrLoOYSFDrGD4jnISAIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKVqMwMo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8BEC606A31F;
	Mon,  7 Dec 2026 03:04:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKVqMwMo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 729A81F0093B;
	Mon,  7 Dec 2026 03:04:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796612699;
	bh=mOtytFAUAMbcFjxOCI/eh+mAKeGa2EizZGNTbU9IzsQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GKVqMwMoMLjqOOcYWLve5MBPb7AUCF/c4fQFVRajDKhBf6srIjCdyduT4ibWLSYuR
	 SV48QCK4WYEGxq1oFEOMSU62wdYNcKMgViHDDLZIkZq5KYyUM5XL7uELC4QQNn2TgQ
	 hjTq2T+TvpkzZ5bwZDGbXDkTE9fCf7pQNE12rIKkDIL7XKZud8lCRXKhXhSNCTWC5S
	 QRjiXfaSH7OCyN56Gjr3EGGz8glHWEE7nBydG9ChsTR0ZYRt8iHiOqdmRO5ygMO12d
	 Q9VZDs5iaXk630ZQjDZx4Zq7RtdSTjh6f7+6VuBfi/pFgxbNWmny3nZJlaPQ8qHC5i
	 Y1EpngbVH3kqA==
Message-ID: <sashiko-outbox-253161@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v34 11/16] ALSA: virtio: prioritize capture period work
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>, linux-sound@vger.kernel.org
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261207-fix-virtio-snd-recovery-final-v34-11-819b5b30b259@gmail.com>
References: <20261207-fix-virtio-snd-recovery-final-v34-0-819b5b30b259@gmail.com>
 <20261207-fix-virtio-snd-recovery-final-v34-11-819b5b30b259@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 03:04:59 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ALSA: virtio: unjustified capture-only highpri wq and inaccurate
  comment
--

commit c7cdcc0f9f5c09a828e4ec6e4d60dda235de7d20
Author: Joonho Lee <mynameisjune111@gmail.com>

ALSA: virtio: prioritize capture period work

This commit queues capture period elapsed work on system_highpri_wq while
leaving playback on the default workqueue.

> diff --git a/sound/virtio/virtio_pcm.h b/sound/virtio/virtio_pcm.h
> index 4f3b16ffe9ce7..1d561ffe88778 100644
> --- a/sound/virtio/virtio_pcm.h
> +++ b/sound/virtio/virtio_pcm.h
> @@ -172,6 +172,9 @@ virtsnd_pcm_defer_paused_xrun(struct virtio_pcm_subst=
ream *vss)
>  static inline bool
>  virtsnd_pcm_schedule_period_elapsed(struct virtio_pcm_substream *vss)
>  {
> +	if (vss->direction =3D=3D SNDRV_PCM_STREAM_CAPTURE)
> +		return queue_work(system_highpri_wq, &vss->elapsed_period);
> +
>  	return schedule_work(&vss->elapsed_period);
>  }

[Severity: Low]
What scheduling or latency problem motivates queueing capture period work on
system_highpri_wq while keeping playback on the default workqueue?  The com=
mit
message notes that capture uses request-owned storage, but does not explain
what fails on system_percpu_wq or why capture and playback diverge.

The comment directly above virtsnd_pcm_schedule_period_elapsed() also says
this gives capture accounting priority over PCM callbacks that can block
readers, which does not match the implementation.

Capture copying and occupancy accounting already run in interrupt context
(virtsnd_pcm_msg_complete() -> virtsnd_pcm_capture_complete()).  Meanwhile,
virtsnd_pcm_period_elapsed() still takes the nonatomic PCM stream mutex via
guard(pcm_stream_lock_irqsave)(substream), so it cannot bypass callbacks.

Documenting the workload that needs system_highpri_wq and updating that
comment, or dropping the capture-only split, would make the intent clear.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-fix-virtio=
-snd-recovery-final-v34-0-819b5b30b259@gmail.com?part=3D11
