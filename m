Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816374;
	b=iqRltPnjVjbkXFqGE4qgU9J4OCQbLP3I1K5zcLM6z9jMXUFIIaT+IZkoQ7oVprDo2zIq
	 rxzpye8Yd7lZEhotNzcjmoQx8QTNOVuOilzuFQVbgOd7+nu6hHyQxPum1xzqUtsUZW4i+
	 knWQ/PgNZowFHEt6fa07r6IwqQh5t7Qp2RIXFIWzClhETsxloHwwNUz3w16XiZQ9cS1aD
	 MqGAQKLXeE1IHFKSMyJ3dgS8KnclTiajO4NpySVHhg9WJ+pKFA5z4SxAMlsBgjGzxSG/v
	 FUgyokl9Y5SoLTrLWuRUIrWc/hT47MTcr8MJTQyVRrGeIqOQmoBiuChshI8isyLenkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816374;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wB1Nqfu/qNg4rha2vFRGPPb53pxqgicznrTWVOGDRIo=;
	b=TcybY4yZLwdgyp4R0RBTToJQZ39Kt1M1JDBtgfYyW31L2thyVLjUCJDRR5aAq4iM2MAi
	 OxcKsl4kCWq2lyC8qd2dzXpsrdafN0Sqh6TRfpcgX3R3bnL1/bib+Xrs8O2a/P0PHA102
	 ZSQ7gVPlU/merc66gxSDHdXdFizUZCfN31D53xIPGlCYLNabldv6kZWVjzOHvKu7QBPr1
	 B3Aysi6504VVs4XOb0ujpsLUw3uXABl1fmRjayLExK1zmN9mQxIdRH945whbMbrCcE04H
	 r2gim6XoRtJ18rGu3Xp0o/TMdpgsS0tn0FJ7h84pPdRmtX38H61QXYQAlv+lPID6cNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nF9eGpm6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99FCF606A31A;
	Mon, 21 Dec 2026 01:26:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nF9eGpm6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E47261F000D9;
	Mon, 21 Dec 2026 01:26:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797816374;
	bh=wB1Nqfu/qNg4rha2vFRGPPb53pxqgicznrTWVOGDRIo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nF9eGpm6v7hR9Y8njwtiunXZZFpyEF5ZUzykrU+Ny0bRT9dJnwufbh3Hh3vhOiclK
	 rK5ZYOZQAeqBL62m0oQL1WN8E8XWxDfqbsxzAz6vPSc2DQ/4OsDbgy2JtXQzSzQ3Un
	 JvfIP8PV0X/mqGkCNm0C49cim87hiUtiTTQkewqy8d0c4BbYGxrQLInhB3MpVDUw9h
	 Zaxu0ZE98gdNF/uKpa7sV+/3poqJrVF3jAON/CBnZ+KFkGjxDS5noBWJvnZy/1JOxs
	 KWnbq5wQD+KFm2ezKNiGxN2YIc/vKWHCfCximbMut7KUI5rYujpU+gTuV+aIxS9oi9
	 LQsnfZ9NCliNQ==
Message-ID: <sashiko-outbox-280809@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v36 05/16] ALSA: pcm: handle a rejected playback START
 during drain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>
Cc: linux-sound@vger.kernel.org, virtualization@lists.linux.dev, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261221-fix-virtio-snd-recovery-final-v36-5-7d78a4654466@gmail.com>
References: <20261221-fix-virtio-snd-recovery-final-v36-0-7d78a4654466@gmail.com>
 <20261221-fix-virtio-snd-recovery-final-v36-5-7d78a4654466@gmail.com>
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
Date: Mon, 21 Dec 2026 01:26:12 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ALSA: pcm: snd_pcm_undo_drain_init() skips stop due to cleared
  trigger_master
- [Medium] ALSA: pcm: failed TRIGGER_DRAIN rollback leaves RUNNING
  stream in DRAINING
- [Medium] ALSA: pcm: snd_pcm_undo_drain_init() skips SETUP and capture
  rollback
--

commit a4caf622ad0c0a2f217a8855348d05f0d6481299
Author: Joonho Lee <mynameisjune111@gmail.com>

ALSA: pcm: handle a rejected playback START during drain

This commit propagates a failed SNDRV_PCM_TRIGGER_START during playback
drain and adds an undo_action callback to roll back earlier state
transitions in a linked PCM group.

> diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
> index 1236408e7c131..bf3fbbff6f01d 100644
> --- a/sound/core/pcm_native.c
> +++ b/sound/core/pcm_native.c
> @@ -2205,10 +2205,32 @@ static int snd_pcm_pre_drain_init(struct snd_pcm_=
substream *substream,
>  	case SNDRV_PCM_STATE_SUSPENDED:
>  		return -EBADFD;
>  	}
> +	runtime->drain_initial_state =3D runtime->state;
>  	runtime->trigger_master =3D substream;
>  	return 0;
>  }
> =20
> +static void snd_pcm_undo_drain_init(struct snd_pcm_substream *substream,
> +				    snd_pcm_state_t state)
> +{
> +	struct snd_pcm_runtime *runtime =3D substream->runtime;
> +
> +	if (substream->stream !=3D SNDRV_PCM_STREAM_PLAYBACK ||
> +	    runtime->state !=3D SNDRV_PCM_STATE_DRAINING)
> +		return;

[Severity: Medium]
Does this early return leave earlier linked members in the wrong state
when drain fails on a later member?

During snd_pcm_do_drain_init(), empty prepared or xrun playback members
move to SNDRV_PCM_STATE_SETUP in software, and running capture members
are stopped into SNDRV_PCM_STATE_DRAINING or SNDRV_PCM_STATE_SETUP.  If
a later member rejects start or drain, this check skips rolling them
back, leaving empty prepared streams demoted to SNDRV_PCM_STATE_SETUP,
xrun state lost, and capture streams stopped.  Reverting the software
transitions here or deferring them to snd_pcm_post_drain_init() would
avoid that.

> +	/* A submitted hardware drain cannot be withdrawn. */
> +	if (runtime->drain_initial_state =3D=3D SNDRV_PCM_STATE_RUNNING &&
> +	    !(runtime->hw.info & SNDRV_PCM_INFO_DRAIN_TRIGGER)) {
> +		__snd_pcm_set_state(runtime, SNDRV_PCM_STATE_RUNNING);
> +		return;
> +	}
> +	if (runtime->drain_initial_state =3D=3D SNDRV_PCM_STATE_PREPARED) {
> +		snd_pcm_do_stop(substream, SNDRV_PCM_STATE_SETUP);
> +		snd_pcm_post_stop(substream, SNDRV_PCM_STATE_SETUP);
> +	}
> +}

[Severity: High]
Will snd_pcm_do_stop() actually stop the hardware here?

For a prepared playback member with buffered data, snd_pcm_do_drain_init()
calls snd_pcm_post_start() -> snd_pcm_trigger_tstamp(), which clears
runtime->trigger_master to NULL.  When a later linked member fails and
rollback runs, snd_pcm_do_stop() checks trigger_master =3D=3D substream and
skips both SNDRV_PCM_TRIGGER_STOP and snd_pcm_request_sync_stop().

snd_pcm_post_stop() still moves the stream to SNDRV_PCM_STATE_SETUP with
stop_operating left at 0, so a following hw_free or close() frees the
DMA pages and runtime while hardware DMA and interrupts are still
active, causing a use-after-free.

[ ... ]

> @@ -2247,9 +2272,14 @@ static int snd_pcm_do_drain_init(struct snd_pcm_su=
bstream *substream,
> =20
>  	if (runtime->state =3D=3D SNDRV_PCM_STATE_DRAINING &&
>  	    runtime->trigger_master =3D=3D substream &&
> -	    (runtime->hw.info & SNDRV_PCM_INFO_DRAIN_TRIGGER))
> -		return substream->ops->trigger(substream,
> -					       SNDRV_PCM_TRIGGER_DRAIN);
> +	    (runtime->hw.info & SNDRV_PCM_INFO_DRAIN_TRIGGER)) {
> +		int err =3D substream->ops->trigger(substream, SNDRV_PCM_TRIGGER_DRAIN=
);
> +
> +		/* Group rollback only visits members preceding this one. */
> +		if (err < 0)
> +			snd_pcm_undo_drain_init(substream, state);
> +		return err;
> +	}

[Severity: Medium]
Can this snd_pcm_undo_drain_init() call ever roll back a running stream
whose SNDRV_PCM_TRIGGER_DRAIN was rejected?

Entering this block requires SNDRV_PCM_INFO_DRAIN_TRIGGER to be set, so
the !(runtime->hw.info & SNDRV_PCM_INFO_DRAIN_TRIGGER) guard in
snd_pcm_undo_drain_init() is always false here.  The failing stream is
left stuck in SNDRV_PCM_STATE_DRAINING even though hardware rejected the
drain and snd_pcm_drain() returns an error.

For unlinked streams, snd_pcm_action_single() also invokes undo_action()
on error, so calling it directly here runs snd_pcm_undo_drain_init()
twice.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-fix-virtio=
-snd-recovery-final-v36-0-7d78a4654466@gmail.com?part=3D5
