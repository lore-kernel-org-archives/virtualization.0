Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612799;
	b=CwECn8+6olbOYalWKR+AaGZhdWzk5e05LEqzT6N0f6L5wSe7AdwKSdil+tjOo7oR1Y/6
	 Y3yZcpj/XmKT+McaBBFlG6EmDf6ztCxxW0PwgjepNQw91fJwU/1wCPU2ggiKA9NzrWcWu
	 V2uozzfD69VoqQ8MgYP6LCba4FixK9tg3AbrhH7YS88MQIUBvcS9Z/AAaTDzN3lib/Trc
	 HLZmnuJib9XzpHVY11dtCmXm7JDiwHkY4mmAL7C92b0rb3DA4dM2J1Mg7LDFz3DBh+tOe
	 VQi98bOxPAoksnrZLalvoyK0g3LJ+VZOGZGnmKlN0K2DDjxOcPmYVxJW04UpGwHrODA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612799;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Rw0VC90+ZaYqRCwSQhmrV6LHJybbWaJnPWlzWXImbyA=;
	b=plCSmNoh1rBJqnc1d+bnTwip6NQS3vJdm3hkezwKWsrU7d9vILok8fvk6fGwZK9wE1ak
	 cgfJrcui27stJRZb3OTkufYNDl5dZfNI7C7x4FtBbDv1nIrDo91OLTp0oWhCnbkh+Eh2o
	 754jU6EcbWv4hJuCPcntVsPQtE3vaBEWVjXWSEXW7O1FCEnJ6deI83Nt2uq1GmtawWk3n
	 G4CGGh+5JvOJDNLDdSXtpFNPnkl5Hd3LttvwdON3kJX4PZ2JZ/WDB+/SXnkiOczQqqafk
	 jtaT7DI4Tru9VCvY+ArdZyDgobxyxKFHexs6Nl5s3+alR1+WL1JXO61UNYXy7GgLOZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=evpIO9Om;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B50CB606A324;
	Mon,  7 Dec 2026 03:06:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=evpIO9Om
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58FFB1F00A10;
	Mon,  7 Dec 2026 03:06:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796612799;
	bh=Rw0VC90+ZaYqRCwSQhmrV6LHJybbWaJnPWlzWXImbyA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=evpIO9Omy7DhrluwFrkiawhcWJ64KLuQUzWOTH/9x8FhSGuhZ1K6E2gqZIOwhD7CU
	 xF2fE5Mu8ohWddoQ++GB8FCgXIJPTCEHs4YQuxBWenExu0gGfR4Y3b9qNNxdSSSXHQ
	 QpHPw8nxLug09A3Qz+mqiaHm550WsILgBCHNDz8PhwfbZ5pRwvQ1jShbKKEMV+gl63
	 f2/u8fD4C6xJVtSTnzOgmh+xU9kW2SUIPnRppH0QnxAdo14cPWJYS57dW3bjvlcR7N
	 MFlFnYbLVgisJkI7vaJDhIgxEmYJIiuWpGeTKUxVMHDngefJavetyyg/pCJxPaQd5X
	 sS1dANBIJKTuQ==
Message-ID: <sashiko-outbox-253167@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v34 04/16] ALSA: virtio: propagate playback send
 failures through ACK
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>, linux-sound@vger.kernel.org
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261207-fix-virtio-snd-recovery-final-v34-4-819b5b30b259@gmail.com>
References: <20261207-fix-virtio-snd-recovery-final-v34-0-819b5b30b259@gmail.com>
 <20261207-fix-virtio-snd-recovery-final-v34-4-819b5b30b259@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 03:06:38 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ALSA: virtio: virtsnd_pcm_ack_state() returns -EBADFD on
  XRUN/SUSPENDED
- [Medium] ALSA: virtio: virtsnd_pcm_sync_stop() races with concurrent
  prepare
- [Low] ALSA: virtio: direct access to ALSA core-private runtime fields
- [Low] ALSA: virtio: commit message omits .reset and admission gating
  changes
--

commit 90283756393daf2911cf5c1bf13b3bb49643a61f
Author: Joonho Lee <mynameisjune111@gmail.com>

> ALSA: virtio: propagate playback send failures through ACK
>
> Propagate playback submission failures through ACK and commit indirect
> accounting only after transport submission succeeds. Keep the PCM state
> and buffer-access checks synchronized with playback transfer admission.
> The existing capture ACK callback and initial queue reservation behavior
> remain together until the request-owned capture conversion later in this =
series.
> That conversion introduces RX reservation, validation and refill as one
> contract.
>
> Fixes: fe981e67568c ("ALSA: virtio: use ack callback")
> Assisted-by: LLM
> Signed-off-by: Joonho Lee <mynameisjune111@gmail.com>

[Severity: Low]
This commit also adds virtsnd_pcm_reset() wired into both .reset callbacks,
introduces the vss->prepared and vss->preparing admission gating via
virtsnd_pcm_close_ack() and virtsnd_pcm_block_ack(), and adds spinlock
protection around vss->stopped and vss->suspended, without mentioning any
of those changes in the changelog.  Could the commit message explain why
.reset and the prepare/teardown admission gating are needed here?

> diff --git a/sound/virtio/virtio_pcm_ops.c b/sound/virtio/virtio_pcm_ops.c
> index a4b944a8a4848..83dd7ca780f6f 100644
> --- a/sound/virtio/virtio_pcm_ops.c
> +++ b/sound/virtio/virtio_pcm_ops.c
> @@ -96,6 +96,38 @@ static const struct virtsnd_a2v_rate g_a2v_rate_map[] =
=3D {

[ ... ]

> +/* Keep completed RX data valid while RELEASE drains the device queue. */
> +static void virtsnd_pcm_block_ack(struct snd_pcm_substream *substream)
> +{
> +	struct virtio_pcm_substream *vss =3D snd_pcm_substream_chip(substream);
> +
> +	scoped_guard(pcm_stream_lock_irqsave, substream) {
> +		guard(spinlock_irqsave)(&vss->lock);
> +		vss->preparing =3D true;
> +		vss->xfer_enabled =3D false;
> +	}
> +}

[ ... ]

> @@ -393,11 +454,16 @@ static int virtsnd_pcm_sync_stop(struct snd_pcm_sub=
stream *substream)
>  	struct virtio_snd *snd =3D vss->snd;
>  	struct virtio_snd_msg *msg;
>  	unsigned int js =3D msecs_to_jiffies(virtsnd_msg_timeout_ms);
> +	bool stopped;
>  	int rc;
> =20
> +	virtsnd_pcm_block_ack(substream);
> +
>  	cancel_work_sync(&vss->elapsed_period);
> =20
> -	if (!vss->stopped)
> +	scoped_guard(spinlock_irqsave, &vss->lock)
> +		stopped =3D vss->stopped;
> +	if (!stopped)
>  		return 0;

[Severity: Medium]
Can a concurrent SNDRV_PCM_IOCTL_DROP and SNDRV_PCM_IOCTL_PREPARE leave a
freshly prepared substream stuck returning -EBADFD?

snd_pcm_drop() calls snd_pcm_sync_stop() after releasing pcm_stream_lock
and without holding runtime->buffer_mutex, and snd_pcm_sync_stop() clears
runtime->stop_operating locklessly before invoking virtsnd_pcm_sync_stop():

CPU0                              CPU1
snd_pcm_drop()
  snd_pcm_stop(..., SETUP)
  unlock pcm_stream_lock
  snd_pcm_sync_stop()
    stop_operating =3D false
                                  snd_pcm_prepare()
                                    virtsnd_pcm_prepare()
                                      vss->prepared =3D true
                                      vss->preparing =3D false
                                    runtime->state =3D PREPARED
    virtsnd_pcm_sync_stop()
      virtsnd_pcm_block_ack()
        vss->preparing =3D true  <-- never cleared on return

Because virtsnd_pcm_block_ack() unconditionally sets vss->preparing =3D true
and vss->xfer_enabled =3D false without checking stream state, and
virtsnd_pcm_sync_stop() never clears vss->preparing before returning,
subsequent ops->ack() and SNDRV_PCM_TRIGGER_START calls on the prepared
stream fail with -EBADFD until another prepare runs.

Later commit "ALSA: virtio: use request-owned capture and serialize
recovery" and commit "ALSA: virtio: settle PCM control state from late
replies" narrow this window with vss->lifecycle_lock and a runtime->state
check, but a racing drop can still enter virtsnd_pcm_sync_stop() after
virtsnd_pcm_prepare() drops vss->lifecycle_lock and before
snd_pcm_post_prepare() transitions runtime->state to
SNDRV_PCM_STATE_PREPARED, tearing down the newly prepared stream while
ALSA still completes the transition to prepared.

[ ... ]

> @@ -484,36 +551,135 @@ virtsnd_pcm_cp_pointer(struct snd_pcm_substream *s=
ubstream)

[ ... ]

> +/* Caller holds vss->lock. */
> +static void virtsnd_pcm_transfer_failed(struct virtio_pcm_substream *vss)
> +{
> +	vss->xfer_enabled =3D false;
> +	vss->stopped =3D true;
> +	vss->xfer_xrun =3D true;
> +	vss->substream->runtime->stop_operating =3D true;
> +}
> +
> +/* The caller holds the PCM lock, also used by DROP and state transition=
s. */
> +static int virtsnd_pcm_ack_state(struct snd_pcm_substream *substream)
> +{
> +	switch (substream->runtime->state) {
> +	case SNDRV_PCM_STATE_XRUN:
> +		/* The member is already XRUN; avoid stopping its linked group twice. =
*/
> +		return -EBADFD;
> +	case SNDRV_PCM_STATE_PREPARED:
> +	case SNDRV_PCM_STATE_RUNNING:
> +	case SNDRV_PCM_STATE_PAUSED:
> +	case SNDRV_PCM_STATE_DRAINING:
> +		if (atomic_read(&substream->runtime->buffer_accessing) < 0)
> +			return -EBADFD;
> +		return 0;
> +	default:
> +		return -EBADFD;
> +	}
> +}

[Severity: Low]
Should a PCM driver access ALSA core-private fields like
runtime->stop_operating and runtime->buffer_accessing directly?

No other driver under sound/ touches either field; both are internal
synchronization state managed in sound/core/pcm.c and
sound/core/pcm_native.c.  Checking buffer_accessing here duplicates core
gating to work around snd_pcm_sync_ptr() not serializing against
buffer_access_lock, and mutating stop_operating directly couples the driver
to core locking (snd_pcm_sync_stop() clears stop_operating outside
pcm_stream_lock); both belong in ALSA core rather than in a single driver.

[Severity: Medium]
Does virtsnd_pcm_ack_state() regress mmap userspace error handling by
returning -EBADFD for SNDRV_PCM_STATE_XRUN and SNDRV_PCM_STATE_SUSPENDED?

Because virtio-snd advertises SNDRV_PCM_INFO_MMAP and
SNDRV_PCM_INFO_SYNC_APPLPTR, mmap clients commit appl_ptr via
SNDRV_PCM_IOCTL_SYNC_PTR.  When SNDRV_PCM_SYNC_PTR_HWSYNC is clear,
snd_pcm_sync_ptr() calls pcm_lib_apply_appl_ptr() directly and propagates
any negative error from ops->ack() straight back to userspace.

pcm_accessible_state() maps SNDRV_PCM_STATE_XRUN to -EPIPE and
SNDRV_PCM_STATE_SUSPENDED to -ESTRPIPE so clients such as alsa-lib
snd_pcm_mmap_commit() and snd_pcm_recover() treat them as recoverable
instead of fatal bad-state errors.  pcm_lib_apply_appl_ptr() does not call
__snd_pcm_xrun() on -ESTRPIPE, and avoiding a duplicate __snd_pcm_xrun() on
an already-xrun linked group should be guarded in pcm_lib_apply_appl_ptr()
rather than returning -EBADFD to userspace.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-fix-virtio=
-snd-recovery-final-v34-0-819b5b30b259@gmail.com?part=3D4
