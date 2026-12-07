Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612430;
	b=uIWuMttI7UDzDJgQ3damkEvibKnqoMwDYO86v4qDpl4gHKcepUXf30Sy/C/Zc40RrE/t
	 9Zo0gAMtL8mkwNa4nOor8V+Fry3jINUThsMNbWVSoJC0IjsY/pIb/J5j1UXdeeG14LYMr
	 T6cXmbMht3XGKkmtWtc4fkia2rBh4GRDA4bOysHM/teAi8BK/JrO/7ELJJZChA3QbWLkZ
	 GSV3ciUfmJn69FiUt0IKk5BHF+Xn53qnk8Bd1v+99AVk7r2SOYNUJmQIAZiH2hZd15aP1
	 nd+qIItCOyPi60fyB4f6yJGIoEvXN//QEvnafmWiH4CAygi7LNFcDAO6lX8UjhkSDdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612430;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=3xbxohtRx1czLDjnu2MJ+rCuK06UYb1s8I6OAosQYVI=;
	b=Y2O8PfBh7fG0mYEDiK45y+XtF2OkRJQXyqquYAKXo0IA1agjzbQAqIYrJgppPhyOtpSY
	 MF9zuyfRlj1z9ut5nVRSKA7ELKkYrWZEDdsCGKjfRli1UZqf0ces7JKS1wKEQ1NWdXbRl
	 NREe+bZ5+T8C5YjHeAiHBhdUq0MdcUoXmQufedRGThgyA83An2cETF9UMOxUuwrGz+KfU
	 iSwns0w2E6f2B6AC7TW++TW2ZoYBEHssMK4VHK9ELM3wi5Ikv6tWyF6pE2v6+wv39gxRO
	 rVMI+otf4Q/h2PxtD66VQvCMRXuwSsVcYmIeoPN0ofU++7w21d/7+ZseL0y3CjNjRZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HkxFb1lG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C301606A31F;
	Mon,  7 Dec 2026 03:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HkxFb1lG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2FE71F0093B;
	Mon,  7 Dec 2026 03:00:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796612430;
	bh=3xbxohtRx1czLDjnu2MJ+rCuK06UYb1s8I6OAosQYVI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HkxFb1lGZn4wX4ALgVS3YiLBwD3C/bFjS7MpL66U1jTmgiqvjs44fTswa2e9/cFhX
	 Ypb0P76qqZdVQzWAgTA9tCcjBTE+ZPVqOKlEH5RoUMJmurRR6thI7BRniEPfqJddq/
	 YbrICWCtp7G1IA09EP3i/Q0XuALlYXXFU1rbQWoJ2e4dXI77VoiTNKNLiv1bdExz45
	 v1ZtZwrcvIE1GOEy3Uv9NRo7hI3U7OLQFKFgTuwSQymdSd8HXakTAhfm4G039ceR0r
	 x7o4QygOIHoQ0SgaPUXZbPzRXnJH2wQ5aqZzfc/PeiAE63PixDyfucAoeg+DS25st5
	 c30qJ1ypH95bg==
Message-ID: <sashiko-outbox-253152@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v34 02/16] ALSA: pcm: report partial progress under the
 stream lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>, linux-sound@vger.kernel.org
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261207-fix-virtio-snd-recovery-final-v34-2-819b5b30b259@gmail.com>
References: <20261207-fix-virtio-snd-recovery-final-v34-0-819b5b30b259@gmail.com>
 <20261207-fix-virtio-snd-recovery-final-v34-2-819b5b30b259@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 03:00:29 +0000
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
- [Medium] ALSA: pcm: capture DRAINING progress races with
  snd_pcm_prepare()
--

commit 6b2a2e8b02d63c46c3616dac095fdc9cb8ea1bde
Author: Joonho Lee <mynameisjune111@gmail.com>

ALSA: pcm: report partial progress under the stream lock

This commit adds snd_pcm_progress_under_stream_lock() so drivers can
publish subperiod progress under the PCM stream lock, including final
tail updates for capture streams in SNDRV_PCM_STATE_DRAINING.  It also
updates snd_pcm_update_state() and __snd_pcm_lib_xfer() to handle
capture draining progress.

> diff --git a/sound/core/pcm_lib.c b/sound/core/pcm_lib.c
> index 3d2db8a575a37..72259cd4b48fc 100644
> --- a/sound/core/pcm_lib.c
> +++ b/sound/core/pcm_lib.c

[ ... ]

> @@ -1918,6 +1924,30 @@ void snd_pcm_period_elapsed_under_stream_lock(stru=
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
Can snd_pcm_progress_under_stream_lock() race with snd_pcm_prepare() on
a capture stream in SNDRV_PCM_STATE_DRAINING?

Previously, capture draining was quiescent: no core path called
snd_pcm_update_hw_ptr() or ops->pointer() in that state.  Because of
that, snd_pcm_prepare() only stops PAUSED and SUSPENDED substreams to
SNDRV_PCM_STATE_SETUP under pcm_stream_lock_irq, and
snd_pcm_pre_prepare() lets capture SNDRV_PCM_STATE_DRAINING proceed
directly into snd_pcm_do_prepare() and snd_pcm_post_prepare() without
holding the PCM stream lock:

CPU0                                  CPU1
snd_pcm_prepare()
  /* capture stays in DRAINING */
  snd_pcm_action_nonatomic()
    snd_pcm_pre_prepare() -> 0
    snd_pcm_do_prepare()
      ops->prepare()
                                      snd_pcm_progress_under_stream_lock()
                                        snd_pcm_update_hw_ptr()
                                          ops->pointer()  <-- races
                                          __snd_pcm_xrun()
    snd_pcm_post_prepare()
      appl_ptr =3D hw_ptr  <-- unlocked
      snd_pcm_set_state(..., PREPARED)

If a local user issues SNDRV_PCM_IOCTL_PREPARE while a draining tail
completes, the concurrent progress notification can invoke
ops->pointer() and __snd_pcm_xrun() during prepare.  That triggers
spurious xruns, can force the substream and linked substreams into
SNDRV_PCM_STATE_XRUN (which persists if prepare fails), and races with
the unlocked appl_ptr =3D hw_ptr update in snd_pcm_post_prepare() for
drivers without ops->reset.

Should snd_pcm_prepare() also transition capture
SNDRV_PCM_STATE_DRAINING to SNDRV_PCM_STATE_SETUP under
pcm_stream_lock_irq before calling snd_pcm_action_nonatomic()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-fix-virtio=
-snd-recovery-final-v34-0-819b5b30b259@gmail.com?part=3D2
