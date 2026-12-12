Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797085010;
	b=4Ojh3UDTpchO93wleKUOrP17Eh81YsZcUArCMwyahgCPWwuVjw9dsueURBYqtPPYTnkd
	 In73pfKfOBmLVfS5oP/4wnVEuPneiPuyYGCgys+ZMT/ZTSxpjEPQVEtiaFffQvo2xs1Kj
	 gMAoBvzDjfurpLGwaUeJOjscGxOL8u1zkj7LISGDcHb/ikEjjJyPWVLpucd2ENG02Ioum
	 alwQqKUBiUXiX8NOQ2vFRW8TKDMaZcp2rmnDfsw1eA2eJT9bxdKVwni5oSYv3pONAj0Td
	 FStGEAyNd4z6FtuO5rtXivBlHHvAcW50kZgYZ0dYLX060JQg8SVYMI4ugQQb9iIqKFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797085010;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=obx55han/om0s9BeAMqOCzAKw//yEIoDtCOV3IMrhQU=;
	b=U5M59fNTE08m0FwC9cJKFg6GvqadBcG7vKbBCroveXhaOogpAONt1j25LqcKTXRvxJvn
	 S9SKK5b4VYgiBNb6Nh9ax8hw/zK0MuJT75/VwXBZtpqRhmwXwbOh/1YEPkbOK8p66UvsA
	 UEqdjz1oKHuASVk9k7ApLrTl0rVSSXLAJ5yEARtDfaZJhgvdIX6UF8AkifnkCP5irMNIg
	 fjEKM3JB6PAZ1xxHPX6abjkiZoRrXDdTMkaydEPCELzx9B06i/dU6GTbR1UvKJXwG2Yyv
	 vfX//Dk8uz+rXgN858U5v+FpwHkMMvCYSsqAvllLDTUhoHR/Y1N+9IDPfHoo3/fQnYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ft5+A6dV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E7B9606A31D;
	Sat, 12 Dec 2026 14:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ft5+A6dV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE9B31F01562;
	Sat, 12 Dec 2026 14:16:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797085010;
	bh=obx55han/om0s9BeAMqOCzAKw//yEIoDtCOV3IMrhQU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ft5+A6dVJvXr1XnChf6F+J8g7gO0pW2b7lNt57ZxPstF/MkynrxfrpTe5xR2ufOLe
	 AtGAPXot/B/Iv9uFEpe2nWbfVwzRQfY0Pw4VxKivR1wckFylxqMM9Pu0bwRXFNyY5+
	 eXz1GVx6OL6X414HvdbK+O21TG79SVxwV+xLkrYzz2gaWvapxHEhzhszl6/pDbc0FK
	 lLso8PvLQ+5lahQk3EiDQYzEu88RL+acgulH523tbS6so8MoXhwTVoV941xhdfO1HW
	 SsSrfR0JXOo+UT7KIIfKPPL5yQLiM1Sez8GY1emXc3A9x6tvRmkKveQ/KDOCj14OII
	 faPqKRXIAGDAw==
Message-ID: <sashiko-outbox-265645@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v35 11/16] ALSA: virtio: add opt-in capture pause by
 release and reprepare
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>, linux-sound@vger.kernel.org
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261212-fix-virtio-snd-recovery-final-v35-11-01f61ec0cdbd@gmail.com>
References: <20261212-fix-virtio-snd-recovery-final-v35-0-01f61ec0cdbd@gmail.com>
 <20261212-fix-virtio-snd-recovery-final-v35-11-01f61ec0cdbd@gmail.com>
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
Date: Sat, 12 Dec 2026 14:16:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ALSA: virtio: virtsnd_pcm_prepare_locked() races with
  virtsnd_pcm_trigger()
- [Low] ALSA: virtio: duplicate PCM control state machine for
  capture_pause_restart
--

commit c3836d60813ccc3d68589eb6015d0ecb45425f8e
Author: Joonho Lee <mynameisjune111@gmail.com>

ALSA: virtio: add opt-in capture pause by release and reprepare

This commit adds the opt-in capture_pause_restart module parameter so captu=
re
streams can stop and release on pause and reprepare and restart on resume.
It introduces a separate pause-restart state machine and helper paths across
prepare, trigger, teardown, pointer, and ack handling.

> diff --git a/sound/virtio/virtio_pcm.h b/sound/virtio/virtio_pcm.h
> index 6d256ced64a57..7328a3fc90a22 100644
> --- a/sound/virtio/virtio_pcm.h
> +++ b/sound/virtio/virtio_pcm.h
> @@ -18,6 +18,22 @@ struct virtio_pcm;
>  struct virtio_pcm_msg;
>  struct page;
> =20
> +enum virtio_pcm_pause_restart_state {
> +	VIRTSND_PCM_PAUSE_RESTART_NONE,
> +	VIRTSND_PCM_PAUSE_RESTART_CONFIGURED,
> +	VIRTSND_PCM_PAUSE_RESTART_SET_PARAMS_SUBMITTED,
> +	VIRTSND_PCM_PAUSE_RESTART_PREPARE_SUBMITTED,
> +	VIRTSND_PCM_PAUSE_RESTART_PREPARED,
> +	VIRTSND_PCM_PAUSE_RESTART_START_SUBMITTED,
> +	VIRTSND_PCM_PAUSE_RESTART_RUNNING,
> +	VIRTSND_PCM_PAUSE_RESTART_STOP_SUBMITTED,
> +	VIRTSND_PCM_PAUSE_RESTART_STOPPED,
> +	VIRTSND_PCM_PAUSE_RESTART_RELEASE_SUBMITTED,
> +	VIRTSND_PCM_PAUSE_RESTART_RELEASE_SENT,
> +	VIRTSND_PCM_PAUSE_RESTART_RELEASED,
> +	VIRTSND_PCM_PAUSE_RESTART_RESET_REQUIRED,
> +};

[Severity: Low]
Could this opt-in capture pause path extend the existing native control sta=
te
instead of adding a parallel 13-state machine?  virtio_pcm_ops.c already
tracks device control state via vss->prepared, vss->stopped, vss->suspended,
vss->device_running, vss->release_required, and vss->control_uncertain, and
the nine new helpers duplicate the send, trigger, and teardown logic while
still mirroring those fields for shared callers.

In virtsnd_pcm_pause_restart_sync_stop(), cancel_work_sync() is redundant
because its only caller virtsnd_pcm_release_locked() already ran
disable_work_sync(), and the SNDRV_PCM_STREAM_CAPTURE check is already
guaranteed by virtsnd_pcm_pause_restart_enabled().

Resetting vss->pause_restart_state in virtsnd_cancel_period_work() also
splits control-state teardown from the other PCM control fields reset in
virtsnd_reset_vqs().

[ ... ]

> diff --git a/sound/virtio/virtio_pcm_ops.c b/sound/virtio/virtio_pcm_ops.c
> index 55c89b60207e3..7be4962a7bded 100644
> --- a/sound/virtio/virtio_pcm_ops.c
> +++ b/sound/virtio/virtio_pcm_ops.c

[ ... ]

> @@ -596,6 +805,270 @@ static int virtsnd_pcm_prepare(struct snd_pcm_subst=
ream *substream)

[ ... ]

> +static int virtsnd_pcm_pause_restart_pause(struct virtio_pcm_substream *=
vss)
> +{
> +	struct virtio_snd_msg *msg;
> +	enum virtio_pcm_pause_restart_state state;
> +	bool xrun;
> +	int rc;
> +	u64 epoch;
> +
> +	scoped_guard(spinlock_irqsave, &vss->lock) {
> +		if (vss->resetting)
> +			return -ECANCELED;
> +		epoch =3D vss->reset_epoch;
> +		state =3D vss->pause_restart_state;
> +		xrun =3D vss->xfer_xrun;
> +		if (state !=3D VIRTSND_PCM_PAUSE_RESTART_RELEASED) {
> +			vss->xfer_enabled =3D false;
> +			vss->stopped =3D true;
> +			vss->capture_stopping =3D true;
> +			vss->capture_quiet_sequence =3D
> +				vss->capture_submit_sequence;
> +		}
> +	}

[ ... ]

> +	if (state =3D=3D VIRTSND_PCM_PAUSE_RESTART_RESET_REQUIRED ||
> +	    virtsnd_pcm_pause_restart_transitioning(state)) {
> +		virtsnd_pcm_pause_restart_fail(vss, true, epoch);
> +		return -EIO;
> +	}

[Severity: High]
Can virtsnd_pcm_prepare_locked() race with virtsnd_pcm_trigger() on
vss->pause_restart_state and permanently wedge the capture substream?

snd_pcm_prepare() drops pcm_stream_lock_irq before entering
snd_pcm_action_nonatomic(), and snd_pcm_pre_prepare() allows
SNDRV_PCM_STATE_PAUSED.  Because snd_pcm_pre_pause() does not check
runtime->buffer_accessing and virtsnd_pcm_start_admission() only checks
vss->preparing, a concurrent pause release can start the stream before
virtsnd_pcm_prepare_locked() sets vss->preparing:

CPU0                              CPU1
----                              ----
snd_pcm_prepare()
  (runtime->state =3D=3D PAUSED)
  virtsnd_pcm_prepare_locked()
                                  SNDRV_PCM_IOCTL_PAUSE (release)
                                    virtsnd_pcm_pause_restart_start()
                                    runtime->state =3D
                                      SNDRV_PCM_STATE_RUNNING
  vss->preparing =3D true
  unlock(pcm_stream_lock)
  virtsnd_pcm_sync_stop_locked()
    pause_restart_state =3D
      ..._STOP_SUBMITTED
    virtsnd_ctl_msg_send_sync()
      (sleeps)
                                  SNDRV_PCM_IOCTL_PAUSE (push)
                                    virtsnd_pcm_pause_restart_pause()
                                      sees ..._STOP_SUBMITTED
                                      virtsnd_pcm_pause_restart_fail()
                                        <-- latches RESET_REQUIRED

virtsnd_pcm_prepare_locked() does not check substream->runtime->state before
dropping pcm_stream_lock_irqsave, and virtsnd_pcm_trigger() does not gate
PAUSE_PUSH, STOP, or SUSPEND on vss->preparing.  Once
VIRTSND_PCM_PAUSE_RESTART_RESET_REQUIRED is latched, closing and reopening
the capture device cannot recover because pause_restart_state is only reset
in virtsnd_cancel_period_work() on device freeze or remove; every subsequent
operation fails with -EIO until the device is reprobed.

Checking runtime->state under pcm_stream_lock_irqsave in
virtsnd_pcm_prepare_locked() and gating trigger against vss->preparing would
prevent prepare and trigger from overlapping on pause_restart_state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-fix-virtio=
-snd-recovery-final-v35-0-01f61ec0cdbd@gmail.com?part=3D11
