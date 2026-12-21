Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797818139;
	b=VTR1DF+twNx8xQM6DJEuy/Yc+/34DFc5tpjeYYCttcbsip6zVRczmtkUi5+JI1fq1SYL
	 sYzrGlJ6s3YpAbcTeR0DeeUdrSrg4bYP7+o3KhksXkUDbLvO4+gwmg9yTxaC4TAziRF7s
	 9HeykqTA3Iladvnw7LBQHxzK/XInJ6YSoRJzwMSopbQ1urXZQ596NerkYDy/AraDMJFFS
	 LPRe4sgvB9s20tFJt7ykVK6QsmSGQUOchZMTM/mL/ejZBJuYm55VXFWQAqsFmiPyF7YbP
	 GsL5M+XfUUhB3EiGd9JaXQWL4xhPoqtEZz6mt+MyHSYo0WIwrTWjlHLD3Cn/upoXnyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797818139;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2oGz7MiuTKAo4IF5F//78o48yBtqkyXEIttDXQHbj0U=;
	b=Cv9YjQrbMgvZ1E4jFy8jQqyBxNcuAl2M/T7jycO3W1jt6jGsB5N2FUEOUs9P3fhnXUZu
	 6Tiy4HtbjXkb6NXmPIwV1rDVwHtIha+wOtAFqWTruzTV/oDr5IWnxI2u1pZBa+sSXZ9+w
	 fssuqiHcPAS/+VOOrDtnga+MBcGxjXS685LJM178T9trXISEWL2DLmDGNJ5Mkup/C92jx
	 mbEXLsj541lAEY8xr3YaQeWL84Cm2e49YDHZhdAHvKruqfkDpSH3Zm5c74sxQnXU5/Blg
	 sO51AUtg2QJAYYHcjvHhuCFB6S5C6Ba1eSKrCLcyqR9pre3BaQwo08OUPYW2E4d4Xhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tzrl1seU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C77C606A31A;
	Mon, 21 Dec 2026 01:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tzrl1seU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB8E41F000DA;
	Mon, 21 Dec 2026 01:55:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797818139;
	bh=2oGz7MiuTKAo4IF5F//78o48yBtqkyXEIttDXQHbj0U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Tzrl1seUi1Zf50gDDw/sSZtxmMOwuI8aF1NVLczZvVisE4SvK3cMx26GPcmME3Lpr
	 A9/mLNI/FfKslJAf8y8GnLSUJEcgxyXRzbApATdMBGAxTt+7ELIChJCNKfQiOu3iZB
	 Xi3XBz7NEj/qk/h2+3fjuC1vU6wlBiNB3vaGVtEeHOyA+Rb1wCO8U9rKhsAlOknmyw
	 Ry2UVsVJHxYxHJuv1t2kKI28UL6H+AXwgLm3Y59dnCiXFG1fUheeaXEw3ZHtM5wuxB
	 3uUi/iX/XhWBgS6KppCtcrR2prXkOb+Ty5EbBEfmSiJ1PauEKBRIMa84BccNZbZtmj
	 NR5XC5nqpSs7Q==
Message-ID: <sashiko-outbox-280842@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v36 14/16] ALSA: virtio: serialize PCM recovery and
 account for returned audio
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>
Cc: linux-sound@vger.kernel.org, virtualization@lists.linux.dev, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261221-fix-virtio-snd-recovery-final-v36-14-7d78a4654466@gmail.com>
References: <20261221-fix-virtio-snd-recovery-final-v36-0-7d78a4654466@gmail.com>
 <20261221-fix-virtio-snd-recovery-final-v36-14-7d78a4654466@gmail.com>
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
Date: Mon, 21 Dec 2026 01:55:38 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] ALSA: virtio: stale capture_refills waiters and quota=3D0 starve
  capture streams
- [Medium] ALSA: virtio: stale capture_free_running stalls refill after
  sw_params switch
- [Medium] ALSA: virtio: capture commit loop continues after reset or
  teardown
- [Medium] ALSA: virtio: unbatched RX refill kicks and unmasked IRQ
  workqueue hop
- [Medium] ALSA: virtio: 1-jiffy delayed_work polling storm while buffer
  access blocked
- [Medium] ALSA: virtio: full-period memset under IRQ-off RX spinlock
- [Medium] ALSA: virtio: virtsnd_pcm_prepare() returns 0 after device
  reset
- [Medium] ALSA: virtio: virtsnd_pcm_period_elapsed() over-reserves
  notified periods
- [Medium] ALSA: virtio: virtsnd_pcm_sync_stop() skips release for
  paused streams
- [Low] ALSA: virtio: undisclosed capture_packed_status module_param ABI
- [Low] ALSA: virtio: missing 32-bit frame/byte overflow guard in
  capture
--

commit beabd6badd9c9a4e1a468dac9d561af18f336841
Author: Joonho Lee <mynameisjune111@gmail.com>

ALSA: virtio: serialize PCM recovery and account for returned audio

This commit reworks virtio-snd PCM capture to use request-owned DMA pages
with in-order copying outside the queue and stream locks and refill
tracking on the shared RX queue.  It also adds generation-bound PCM
control recovery, NOMMU playback buffer retention, and IOCTL1_RESET
handling.

> diff --git a/sound/virtio/virtio_pcm.c b/sound/virtio/virtio_pcm.c
> index ec2a0a883b2b7..54dc73727e675 100644
> --- a/sound/virtio/virtio_pcm.c
> +++ b/sound/virtio/virtio_pcm.c
> @@ -309,9 +309,116 @@ int virtsnd_pcm_validate(struct virtio_device *vdev)
>  static void virtsnd_pcm_period_elapsed(struct work_struct *work)
>  {

[ ... ]

> +	/* Serialize the pointer snapshot with ALSA's pointer and ACK callbacks=
. */
> +	guard(pcm_stream_lock_irqsave)(substream);
> +	runtime =3D substream->runtime;
> +	if (!runtime)
> +		return;
> +	if (snd_pcm_buffer_access_blocked(runtime)) {
> +		/* RESET can finish without another completion to wake us. */
> +		schedule_delayed_work(&vss->elapsed_period, 1);
> +		return;
> +	}
> +	if (!snd_pcm_running(substream) &&
> +	    runtime->state !=3D SNDRV_PCM_STATE_DRAINING) {

[Severity: Medium]
Can this cause a 1-jiffy polling storm while buffer access is blocked for
operations other than RESET?

ALSA core holds snd_pcm_buffer_access_lock() across ops->hw_params() and
across all linked substreams during prepare.  In virtsnd_pcm_hw_params(),
virtsnd_pcm_control_settle() can sleep for up to four control timeouts
before virtsnd_pcm_sync_stop_locked() quiesces elapsed_period, and a
linked prepare holds buffer_accessing negative on peer substreams for
just as long.

Because this check runs before testing whether the stream is running or
draining, any queued elapsed_period work wakes system_wq and takes
pcm_stream_lock_irqsave every jiffy until the sleeping call finishes.

[ ... ]

> +	scoped_guard(spinlock_irqsave, &vss->lock) {
> +		runtime =3D substream->runtime;
> +		if (!runtime || !vss->runtime_active ||
> +		    (!vss->xfer_enabled && !vss->xfer_xrun &&
> +		     runtime->state !=3D SNDRV_PCM_STATE_DRAINING))
> +			return;
> +
> +		free_running =3D vss->capture_free_running;
> +		period_bytes =3D snd_pcm_lib_period_bytes(substream);

[ ... ]

> +		} else {
> +			period_floor =3D div64_ul(vss->capture_copied_total, period_bytes);
> +			if (period_floor > vss->capture_notified_periods) {
> +				/* Reserve crossed boundaries before the callback. */
> +				vss->capture_notified_periods =3D period_floor;
> +				notify =3D true;
> +			} else if (vss->capture_copied_total >
> +				   vss->capture_pointer_seen_total) {
> +				notify =3D true;
> +				partial =3D true;
> +			}
> +		}

[ ... ]

> +	if (notify) {
> +		/* Capture DRAINING needs pointer updates even at a period boundary. */
> +		if (partial || runtime->state =3D=3D SNDRV_PCM_STATE_DRAINING)
> +			snd_pcm_progress_under_stream_lock(substream);
> +		else
> +			snd_pcm_period_elapsed_under_stream_lock(substream);

[Severity: Medium]
Does reserving period_floor before the callback misclassify the deferred
period on a full-ring lap?

When capture_copied_total advances by a full buffer before this work runs,
capture_notified_periods is set to all N periods, but
virtsnd_pcm_cp_pointer() withholds the last period so the ring offset
changes and requeues elapsed_period.  On the follow-up pass,
period_floor > capture_notified_periods is false, so it takes the partial
branch and calls snd_pcm_progress_under_stream_lock() instead of
snd_pcm_period_elapsed_under_stream_lock().

Because snd_pcm_progress_under_stream_lock() updates the pointer with
in_interrupt =3D 0, runtime->hw_ptr_interrupt does not advance and
snd_timer_interrupt() is skipped.  OSS mmap capture poll readiness and
SNDCTL_DSP_GETIPTR blocks then miss the withheld period until another
period completes.  Advancing capture_notified_periods only to the periods
actually exposed by the callback would avoid this.

[ ... ]

> +	if (free_running && snd_pcm_running(substream))
> +		virtsnd_pcm_capture_refill(vss);
>  }

[Severity: Medium]
Can this skip refilling capture buffers after a dynamic sw_params switch
to free-running mode?

free_running is sampled from vss->capture_free_running before the ALSA
callback.  If userspace raises runtime->stop_threshold above buffer_size
just as a managed-mode ring reaches full occupancy (msg_count =3D=3D 0),
virtsnd_pcm_cp_pointer() transitions vss->capture_free_running to true
inside the callback, but the stale local free_running is still false here
so virtsnd_pcm_capture_refill() is skipped and capture stalls permanently.

Re-reading vss->capture_free_running under vss->lock after the callback
would catch the transition.

> diff --git a/sound/virtio/virtio_pcm_msg.c b/sound/virtio/virtio_pcm_msg.c
> index a3d9ee9e0230a..08df9707af9ea 100644
> --- a/sound/virtio/virtio_pcm_msg.c
> +++ b/sound/virtio/virtio_pcm_msg.c

[ ... ]

> @@ -429,6 +563,504 @@ int virtsnd_pcm_msg_send(struct virtio_pcm_substrea=
m *vss, unsigned long offset,

[ ... ]

> +		msg->xfer->stream_id =3D cpu_to_le32(vss->sid);
> +		/* A packed trailer may occupy the payload buffer. */
> +		if (virtsnd_capture_packed_status)
> +			virtsnd_pcm_capture_clear(msg, period_bytes);
> +		memset(msg->status, 0, sizeof(*msg->status));

[Severity: Medium]
Is zeroing full capture periods with virtsnd_pcm_capture_clear() safe to
do under the IRQ-disabled RX queue spinlock?

virtsnd_pcm_capture_enqueue() holds both the card-wide RX queue->lock
(with IRQs disabled) and vss->lock.  On SNDRV_PCM_TRIGGER_START, it loops
over up to nmsgs periods and zeroes every page in the capture buffer in
one critical section, causing interrupt latency spikes and stalling other
capture streams sharing the RX queue whenever capture_packed_status is
enabled.

[ ... ]

> +int virtsnd_pcm_capture_send(struct virtio_pcm_substream *vss)
> +{
> +	struct virtqueue *vqueue =3D virtsnd_pcm_queue(vss)->vqueue;
> +	bool notify =3D false;
> +	bool wanted =3D false;
> +	unsigned int quota =3D vss->nmsgs;
> +	int rc;
> +
> +	/* An idle queue cannot generate an interrupt to service old waiters. */
> +	if (vqueue && vqueue->num_free < virtqueue_get_vring_size(vqueue) &&
> +	    !list_empty(&vss->snd->capture_refills)) {
> +		/* Share returned descriptors before refilling an older stream. */
> +		if (!list_is_first(&vss->capture_refill_entry,
> +				   &vss->snd->capture_refills))
> +			quota =3D 0;
> +		else if (!list_is_singular(&vss->snd->capture_refills))
> +			quota =3D 1;
> +	}

[Severity: High]
Can stale entries on snd->capture_refills combined with quota =3D 0
permanently starve newly started capture streams?

Nothing unlinks vss->capture_refill_entry on PAUSE_PUSH, STOP, SUSPEND,
XRUN, hw_free(), or close().  If capture stream A joins capture_refills
after hitting -ENOSPC and is then paused via SNDRV_PCM_TRIGGER_PAUSE_PUSH,
its descriptors remain in the RX virtqueue (num_free < vring_size) with no
RX completions while A stays at the head of capture_refills.

When capture stream B starts with smaller requests that fit in the free
descriptors, virtsnd_pcm_capture_send() forces quota =3D 0, queues nothing
for B, and appends B behind A.  With neither paused A nor empty B
generating RX interrupts, stream B stalls indefinitely until A is resumed
or released.

[ ... ]

> +/* Caller holds vss->lock. */
> +static bool virtsnd_pcm_capture_commit_ready_locked(
> +	struct virtio_pcm_substream *vss)
> +{
> +	bool got_audio =3D false;
> +	unsigned int slot;
> +
> +	while (!vss->xfer_xrun &&
> +	       vss->capture_commit_sequence !=3D vss->capture_submit_sequence) {
> +		struct virtio_pcm_msg *next;
> +
> +		div_u64_rem(vss->capture_commit_sequence, vss->nmsgs, &slot);
> +		next =3D vss->msgs[slot];
> +		if (!next->capture_complete ||
> +		    next->capture_sequence !=3D vss->capture_commit_sequence)
> +			break;
> +		if (!next->capture_discard)
> +			got_audio |=3D virtsnd_pcm_capture_commit_one_locked(vss, next);
> +		if (vss->xfer_xrun)
> +			break;
> +		next->capture_complete =3D false;
> +		next->capture_discard =3D false;
> +		next->length =3D 0;
> +		vss->capture_commit_sequence++;
> +	}

[Severity: Medium]
Can this loop continue committing subsequent out-of-order sequences after
a concurrent teardown or device reset?

virtsnd_pcm_capture_commit_one_locked() drops vss->lock and queue->lock to
copy into runtime->dma_area, then returns false if !vss->runtime_active,
!vss->prepared, or vss->resetting.  The loop above only breaks on
vss->xfer_xrun, so if sequence 1 already completed out of order it enters
virtsnd_pcm_capture_commit_one_locked() for sequence 1:

CPU0 (rx_work)                     CPU1 (close)
virtsnd_pcm_capture_commit_one_locked(seq 0)
  vss->capture_copying =3D true
  unlock vss->lock, queue->lock
  memcpy(...)                      virtsnd_pcm_close()
                                     vss->runtime_active =3D false
                                     virtsnd_pcm_wait_capture_copy()
  lock queue->lock, vss->lock
  vss->capture_copying =3D false
  wake_up_all(&vss->msg_empty)
  return false                     wakes, returns to ALSA core
                                   frees substream->runtime
commit_ready_locked(): next seq 1
  commit_one_locked(seq 1)
    if (!runtime || !runtime->dma_area)  <-- use-after-free

Similarly, if virtsnd_reset_vqs() sets vss->resetting and clears
vss->prepared while leaving vss->runtime_active true during sequence 0's
copy, sequence 1 copies into runtime->dma_area after device reset because
commit_one_locked() does not check vss->resetting or !vss->prepared before
copying.  Breaking out of the loop whenever !vss->runtime_active,
!vss->prepared, vss->resetting, or (vss->stopped && !vss->capture_stopping)
would prevent both cases.

[ ... ]

> @@ -593,13 +1255,42 @@ void virtsnd_pcm_rx_notify_cb(struct virtqueue *vq=
ueue)
>  {
>  	struct virtio_snd *snd =3D vqueue->vdev->priv;
> =20
> -	virtsnd_pcm_notify_cb(virtsnd_rx_queue(snd), vqueue);
> +	queue_work(system_highpri_wq, &snd->rx_work);
> +}
> +
> +/* Drop the queue lock between returns, even if the device stays busy. */
> +void virtsnd_pcm_rx_work(struct work_struct *work)
> +{
> +	struct virtio_snd *snd =3D container_of(work, struct virtio_snd, rx_wor=
k);
> +	struct virtio_snd_queue *queue =3D virtsnd_rx_queue(snd);
> +
> +	for (;;) {
> +		struct virtio_pcm_msg *msg;
> +		u32 written;
> +
> +		scoped_guard(spinlock_irq, &queue->lock) {
> +			struct virtqueue *vq =3D queue->vqueue;
> +
> +			if (!vq)
> +				return;
> +			virtqueue_disable_cb(vq);
> +			msg =3D virtqueue_get_buf(vq, &written);
> +			if (msg) {
> +				virtsnd_pcm_msg_complete(msg, written);
> +				virtsnd_pcm_rx_refill(snd, vq);
> +			} else if (virtqueue_enable_cb(vq)) {
> +				return;
> +			}
> +		}
> +		cond_resched();
> +	}
>  }

[Severity: Medium]
Should virtsnd_pcm_rx_work() drain all ready used buffers before calling
virtsnd_pcm_rx_refill(), and disable callbacks in virtsnd_pcm_rx_notify_cb(=
)?

Popping one buffer per lock cycle and immediately calling
virtsnd_pcm_rx_refill() turns a burst of K completed capture buffers into
up to K virtqueue_notify() VM exits under IRQ-disabled queue->lock,
rescans waiting streams K times, and can cause multi-descriptor waiters at
the head of capture_refills to hit -ENOSPC while K - 1 used buffers remain
unreclaimed.  Leaving virtqueue callbacks enabled in
virtsnd_pcm_rx_notify_cb() also allows additional completions to keep
raising hard IRQs while rx_work is pending.

> diff --git a/sound/virtio/virtio_pcm_ops.c b/sound/virtio/virtio_pcm_ops.c
> index 3558bc5dfb912..a0bb3d26556ea 100644
> --- a/sound/virtio/virtio_pcm_ops.c
> +++ b/sound/virtio/virtio_pcm_ops.c
> @@ -3,10 +3,22 @@
>   * virtio-snd: Virtio sound device
>   * Copyright (C) 2021 OpenSynergy GmbH
>   */

[ ... ]

> +bool virtsnd_capture_packed_status;
> +module_param_named(capture_packed_status, virtsnd_capture_packed_status,
> +		   bool, 0444);
> +MODULE_PARM_DESC(capture_packed_status,
> +		 "Read an explicitly opted-in packed PCM status trailer");

[Severity: Low]
Should this new capture_packed_status module parameter be described in the
commit message, and is a global module parameter the right scope?

The commit message does not mention adding this user-facing ABI or the
packed status trailer wire-format mode.  Because the parameter applies
globally to every virtio-snd instance in the guest, enabling it breaks
mixed setups that combine a spec-compliant device with a packed-trailer
device.

[ ... ]

> +static int virtsnd_pcm_prepare(struct snd_pcm_substream *substream)
>  {
>  	struct virtio_pcm_substream *vss =3D snd_pcm_substream_chip(substream);
> +
>  	int rc;
> =20
> -	virtsnd_pcm_close_ack(substream, true);
> -	rc =3D virtsnd_pcm_prepare_device(substream);
> +	guard(mutex)(&vss->lifecycle_lock);
> +	rc =3D virtsnd_pcm_prepare_locked(substream);
> +	/* The core holds the group buffer-access gates through prepare. */
>  	scoped_guard(spinlock_irqsave, &vss->lock) {
> -		vss->prepared =3D !rc;
> +		if (!vss->preparing)
> +			return rc;
>  		vss->preparing =3D false;
> +		if (rc) {
> +			vss->prepared =3D false;
> +			vss->xfer_enabled =3D false;
> +		}
> +	}
> +	if (!rc && vss->period_work_quiesced) {
> +		enable_delayed_work(&vss->elapsed_period);
> +		vss->period_work_quiesced =3D false;
>  	}
>  	return rc;
>  }

[Severity: Medium]
Can virtsnd_pcm_prepare() return 0 and leave elapsed_period disabled if a
device reset races right after virtsnd_pcm_prepare_locked() succeeds?

virtsnd_reset_vqs() does not hold vss->lifecycle_lock:

CPU0 (prepare)                     CPU1 (remove / freeze)
virtsnd_pcm_prepare_locked()
  vss->prepared =3D true
  unlock vss->lock
  return 0
                                   virtsnd_reset_vqs()
                                     lock queue->lock, vss->lock
                                     vss->reset_epoch++
                                     vss->resetting =3D true
                                     vss->prepared =3D false
                                     vss->preparing =3D false
                                     unlock vss->lock, queue->lock
virtsnd_pcm_prepare()
  lock vss->lock
  if (!vss->preparing)
    return rc;  <-- returns 0, skips enable_delayed_work()

ALSA core then transitions the stream to SNDRV_PCM_STATE_PREPARED while
the driver is unprepared and elapsed_period stays disabled, causing later
start and ACK calls to fail with -EBADFD and dropping period
notifications.

[ ... ]

> +		/* ACK includes any subperiod tail already copied to the ring. */
> +		bytes =3D frames_to_bytes(runtime, appl_diff);

[Severity: Low]
Does capture also need the 32-bit frame/byte overflow bound that
virtsnd_pcm_playback_ack_validate() enforces?

On 32-bit kernels with a capture buffer of 256 MiB or more (reachable if
pcm_buffer_ms is raised), bytes_to_frames() in virtsnd_pcm_cp_pointer()
can overflow signed 32-bit size * 8 and frames_to_bytes() here can wrap
appl_diff * frame_bits.  Checking buffer_size * frame_bits <=3D LONG_MAX
once in virtsnd_pcm_hw_params() would cover both playback and capture.

[ ... ]

> +		if (state !=3D SNDRV_PCM_STATE_OPEN &&
> +		    state !=3D SNDRV_PCM_STATE_DISCONNECTED &&
> +		    vss->prepared && !vss->stopped && !vss->suspended &&
> +		    !vss->device_running && !vss->control_uncertain &&
> +		    !vss->xfer_xrun)
> +			return 0;
> +	}
> +	return virtsnd_pcm_sync_stop_locked(substream);
> +}

[Severity: Medium]
Can this early return skip releasing the device and flushing queued I/O
for a natively paused stream?

SNDRV_PCM_TRIGGER_PAUSE_PUSH leaves vss->prepared true, vss->stopped
false, vss->suspended false, vss->device_running false, and queued
requests in flight (vss->msg_count > 0), then arms
snd_pcm_request_sync_stop().  If the stream then transitions to
SNDRV_PCM_STATE_SUSPENDED via snd_pcm_suspend_all() (which skips
trigger(SUSPEND) when not running), or to SNDRV_PCM_STATE_SETUP via a
linked-group snd_pcm_drop() whose PAUSE_RELEASE failed on a peer, this
check returns 0 without calling virtsnd_pcm_sync_stop_locked().

Because ALSA clears runtime->stop_operating before calling sync_stop, the
un-released stream keeps descriptors pinned in the shared virtqueue and
playback RESET in SUSPENDED fails with -EBUSY.  Checking !vss->msg_count
and excluding SNDRV_PCM_STATE_SUSPENDED here would prevent skipping the
teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-fix-virtio=
-snd-recovery-final-v36-0-7d78a4654466@gmail.com?part=3D14
