Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816328;
	b=j/OB4evlDvTr0dCtK1m8Zfgslkcz9At2+bdw6GeGz6I3HEQJvcp6QuiCbqzoOcFjnIei
	 ZKf1l8wl4Atac3HjFQo2FVMqvAedAJ5TBkdm5+OcioMFafnNAweY4Aiiz/H5rX3xISTRl
	 iKhAT2kg2hssT9yT1vvcePBF2pzsgUyvy0q4kjZaOVJ2my9pJ/wJpVj2MsrbjPMjpsxhs
	 1rFsGq8+HuR7BHH56kNVBgmKPt0WYn10+al4ro+iOkX3mYwm1PVu4wSsoJ3t8UK+zwDjS
	 kCrUnQT24Vl6HkVqsxVv2u6Z0JzgcqmW9GLdZgJo0MLfxdPnqRGKvgKx5NQPyNkBB6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816328;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=04tdreMJSwlos+WJvc27vfVsKolk8C6jpVglYV9oD74=;
	b=ICHpKqhfmFaTuWDju5sKPX+He825yyxTo4K1X6xdxvnf0SNVwz3pANn7A6lIPdQ6A1it
	 LZcgZYBvMjRpWZTh0e+7Q1sapPqOaU6zegvoxgJFnoxH43ohCUlyPbCz/C+rRxD01t8CD
	 X6jNgkkYJlbUHdFhpWP4BfpMDiHODAg4WofQYZ9GUymdb3n+kld6PdvRIRVDLdVYRtL8Z
	 18GSmQcYKPA583uMr/iNcd0NZ0S7IhLbayXP0OU+4O57itE3Cw1CImBXXWClob/fhIMLB
	 Nh9lM59PjQoYx/eylnguv9+R+s8D7zRaaKdeCScE4vXQzsiskGDRcVNEFtnwct3cywg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvVOiRrJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25FB7606A31A;
	Mon, 21 Dec 2026 01:25:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvVOiRrJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FFB01F000D9;
	Mon, 21 Dec 2026 01:25:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797816327;
	bh=04tdreMJSwlos+WJvc27vfVsKolk8C6jpVglYV9oD74=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gvVOiRrJObyaBIMQd8ZyCgVozYZf0R3KG4MCHi3EqpeFOfdsSKrR37lLLGpxI0b9F
	 P3YrRMEYp5UJ4SWcG14RU3/K+7z1npk8Ux2FuJUsyOqtu9zguKCUi7MMagNOoATF/I
	 7973p3YJB3K1RwtPEABrOS60dzAdJqI7k5aehf7tNvpekHDPBrXWv6uuxeY9fiyB45
	 3M2M9HTAh/cS6HYaVYaaNee4Knvpo0zShEb2IxWfCHpaiqGcSgn1J5ABvwpPbCIxMq
	 Pj252uPjDb52CUZXoBkR167gihAwrDlSHT5kcWm7Hv/3XZtyKLHYZjYlrAAW4ggU5j
	 7jpZS1YfmJlJw==
Message-ID: <sashiko-outbox-280808@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v36 01/16] ALSA: pcm: snapshot software parameters under
 the stream lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>
Cc: linux-sound@vger.kernel.org, virtualization@lists.linux.dev, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261221-fix-virtio-snd-recovery-final-v36-1-7d78a4654466@gmail.com>
References: <20261221-fix-virtio-snd-recovery-final-v36-0-7d78a4654466@gmail.com>
 <20261221-fix-virtio-snd-recovery-final-v36-1-7d78a4654466@gmail.com>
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
Date: Mon, 21 Dec 2026 01:25:27 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ALSA: pcm: unlocked sw_params writers race with proc
  sw_params snapshot
- [Low] ALSA: pcm: missing Fixes trailer for proc sw_params stream-lock
  removal
--

commit bb128a5cd60ac3a13fcc4ee93645537c9696ddd1
Author: Joonho Lee <mynameisjune111@gmail.com>

> ALSA: pcm: snapshot software parameters under the stream lock
>
> Reading the proc entry can mix fields from two software parameter
> updates. Take the snapshot under the stream lock and format it after
> unlocking. Mark the threshold stores used by lockless capture policy
> readers, including the OSS path.
>
> OpenAI Codex assisted with the implementation and commit message.
>
> Signed-off-by: Joonho Lee <mynameisjune111@gmail.com>

[Severity: Low]
This fixes the race in snd_pcm_substream_proc_sw_params_read()
introduced when commit d689e34b524b ("[ALSA] Remove spinlocks around
proc prints") dropped the stream lock around the proc reads.  Should
this include:

  Fixes: d689e34b524b ("[ALSA] Remove spinlocks around proc prints")

[ ... ]

> diff --git a/sound/core/pcm.c b/sound/core/pcm.c
> index da285358eb655..41fc947508c84 100644
> --- a/sound/core/pcm.c
> +++ b/sound/core/pcm.c
> @@ -414,18 +416,32 @@ static void snd_pcm_substream_proc_sw_params_read(s=
truct snd_info_entry *entry,
>  		snd_iprintf(buffer, "closed\n");
>  		return;
>  	}
> -	if (runtime->state =3D=3D SNDRV_PCM_STATE_OPEN) {
> +	scoped_guard(pcm_stream_lock_irq, substream) {
> +		open =3D runtime->state =3D=3D SNDRV_PCM_STATE_OPEN;
> +		if (!open) {
> +			params.tstamp_mode =3D runtime->tstamp_mode;
> +			params.period_step =3D runtime->period_step;
> +			params.avail_min =3D READ_ONCE(runtime->control->avail_min);
> +			params.start_threshold =3D runtime->start_threshold;
> +			params.stop_threshold =3D runtime->stop_threshold;
> +			params.silence_threshold =3D runtime->silence_threshold;
> +			params.silence_size =3D runtime->silence_size;
> +			params.boundary =3D runtime->boundary;
> +		}
> +	}

[Severity: Medium]
Can snd_pcm_substream_proc_sw_params_read() still observe mixed software
parameters or a data race when other writers do not hold
pcm_stream_lock_irq?

snd_pcm_hw_params() allows reconfiguration in SNDRV_PCM_STATE_SETUP and
SNDRV_PCM_STATE_PREPARED while holding only runtime->buffer_mutex,
resetting all eight software parameter fields and doubling
runtime->boundary in place:

CPU0                             CPU1
snd_pcm_hw_params()              snd_pcm_substream_proc_sw_params_read()
  hw_params_state_check()
  /* state is SETUP, no stream lock */
  runtime->start_threshold =3D 1
  WRITE_ONCE(runtime->stop_threshold, ...)
                                   scoped_guard(pcm_stream_lock_irq, ...)
                                     /* state !=3D OPEN */
                                     params.stop_threshold =3D
                                       runtime->stop_threshold  <-- data ra=
ce
                                     params.boundary =3D runtime->boundary
  runtime->boundary =3D
    runtime->buffer_size
  while (...)
    runtime->boundary *=3D 2

Because the reader only skips SNDRV_PCM_STATE_OPEN, a concurrent proc
read can still mix old and new fields, see an intermediate
runtime->boundary, or race a plain load of runtime->stop_threshold
against the unlocked WRITE_ONCE().

snd_pcm_oss_mmap() (updating silence_threshold, silence_size, and
stop_threshold), snd_pcm_oss_set_trigger() (start_threshold), and
snd_pcm_ioctl_hw_params_compat() (boundary) also write these fields
without pcm_stream_lock_irq.  Updating them under pcm_stream_lock_irq
(computing boundary in a local variable in snd_pcm_hw_params()) would
make the snapshot consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-fix-virtio=
-snd-recovery-final-v36-0-7d78a4654466@gmail.com?part=3D1
