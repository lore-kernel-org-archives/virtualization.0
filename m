Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613239;
	b=tPtZ6ksVxKywhyS/RIXSgocCmij5PdzrBiIJoOgTc/yzd0qoEfgSDH4TXiIgWKxGXW7v
	 nuaWn3ydJK1sAq+4x+h8jFSLq2RGvYiSimyc4S1uLSs5OYXgnorDy/JBL0i55k3ZXtEmn
	 s87r6nEIlnSTPbVzn6axX8KJVi9Yl5FCZnHKAQv8gmZAnQuiUCQOBTiJQNFa4m0dg282b
	 vfcfrsQsX754Btgs4SpN8F5iyergr5fP7jxCUa6o3PsBtcjbKZ0Lh4yQhzd+C8j9mMNtO
	 t3QyJM6+soFrLkhz4Z/75cz/kK6dRZdtnMuRRNs3pfgo+LjPQHETpeKiYfbtc7o9iEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613239;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Kq7vNjUqLrLTpi+SniYrCcEKyYJRDklfyAh53zdJ8o8=;
	b=ZNS3kwJz16fBjYDundPJ3qhrVia0RdHsT6sjsCny5zyAWXfdO96sMaQYHIn0lcXbPYny
	 hoqh1tYf6pYzLara/qihU8insBYiHCtDwZQynKLrbqAkcJNJIL6Jkje6BQ2TCYi5YNQ8p
	 ubUajSb+x5tuBauVjIdpDZ0rQEEzCdxZSGzmX3f8ejOLTEJ/0Vu0yn8G11pe/9kAhpsU3
	 J831392HkYwRgcVNqOHrIeY7t23K1ofkJTB2jIJCQAr1KharCSLo0ruFtwkqSPg2eYmFR
	 L7zRTKpSGB4AlEP9VipbnMeD3t8T8y7cDDRxFq+KYeopScR9lQSxRi3rUrYVoEB+I+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gIN/Mscd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F7F606A31F;
	Mon,  7 Dec 2026 03:13:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gIN/Mscd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F2B71F00A07;
	Mon,  7 Dec 2026 03:13:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796613238;
	bh=Kq7vNjUqLrLTpi+SniYrCcEKyYJRDklfyAh53zdJ8o8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gIN/MscdDKAx+nS7ruwssWVh51IMA+Q+1qLwDhlxUYPkqcZ3Bse127J+gXKv0oGRt
	 i7eqgVthOIXP+7LHZFuESHM+mfYqT6pxwsopJxT4YKY6mnS33MbsnoJ6nFGQjPzWK7
	 4gNrewiT2d4h4ibDXDq0wCgkzNGR0BCMtmvUKw1Yk4g4YepLyjA73EQcukjK10puLq
	 iKoIBlWAK5vKQk3CaE7zksHUFXhjhcVc67y58OWoY4VE/VSaaA3buOb0smgvCNds04
	 jpr8PJsVQ/LrbRuqRsBMAaNfc8u58DKFRQK9a6pUHko0YWIqydDkLGj0djEcIlVkmw
	 lWJH6aw46+WXw==
Message-ID: <sashiko-outbox-253185@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v34 10/16] ALSA: virtio: use request-owned capture and
 serialize recovery
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>, linux-sound@vger.kernel.org
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261207-fix-virtio-snd-recovery-final-v34-10-819b5b30b259@gmail.com>
References: <20261207-fix-virtio-snd-recovery-final-v34-0-819b5b30b259@gmail.com>
 <20261207-fix-virtio-snd-recovery-final-v34-10-819b5b30b259@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 03:13:58 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 16 potential
issues to consider:
- [Medium] ALSA: virtio: unconditional period memset in
  virtsnd_pcm_capture_enqueue()
- [Medium] ALSA: virtio: strict stop_threshold equality breaks
  free-running capture
- [Medium] ALSA: virtio: unbatched RX virtqueue kicks in
  virtsnd_pcm_notify_cb()
- [Medium] ALSA: virtio: missing vmalloc cache maintenance for vzalloc()
  capture DMA
- [Medium] ALSA: virtio: transient -ENOSPC in
  virtsnd_pcm_capture_enqueue() triggers XRUN
- [Medium] ALSA: virtio: virtsnd_pcm_playback_reset() fails with -EBUSY
  on active streams
- [Medium] ALSA: virtio: direct driver access to private ALSA core
  runtime fields
- [Medium] ALSA: virtio: sync_stop() can release a newly prepared stream
  mid-prepare
- [Medium] ALSA: virtio: indirect_reset_observing leaks across stream
  lock drop
- [Medium] ALSA: virtio: capture_ready bound rejects full-ring DRAINING
  tail
- [Medium] ALSA: virtio: strict stop_threshold equality breaks
  free-running capture
- [Medium] ALSA: virtio: free-running capture enqueue exceeds
  pointer_window bound
- [Low] ALSA: virtio: DMA_FROM_DEVICE discards pre-DMA status poison and
  zeroes
- [Low] ALSA: virtio: monolithic patch with default-off pause FSM and
  global quirks
- [Low] ALSA: virtio: duplicate capture ops table and dead leftover
  checks
- [Low] ALSA: virtio: duplicate flag clear and cancel_work_sync() in
  hw_free()
--

commit 7e154bb4ea0d4223d9f2370e8af9746532e8616c
Author: Joonho Lee <mynameisjune111@gmail.com>

ALSA: virtio: use request-owned capture and serialize recovery

This patch switches virtio-snd capture to request-owned vmalloc buffers with
in-order completion reassembly, separates capture and playback RESET paths,
and serializes PCM control transitions by generation.  It also adds two
default-off module parameters for packed status decoding and release/reprep=
are
pause compatibility.

Link: https://lore.kernel.org/linux-sound/sashiko-outbox-210240@kernel.org/

> diff --git a/sound/virtio/virtio_pcm_msg.c b/sound/virtio/virtio_pcm_msg.c
> index a3e23fdbea149..3dfc45d90f08c 100644
> --- a/sound/virtio/virtio_pcm_msg.c
> +++ b/sound/virtio/virtio_pcm_msg.c

[ ... ]

> @@ -253,32 +279,54 @@ int virtsnd_pcm_msg_alloc(struct virtio_pcm_substre=
am *vss,
>  	vss->nmsgs =3D periods;
> =20
>  	for (i =3D 0; i < periods; ++i) {
> -		int sg_num;
>  		struct virtio_pcm_msg *msg;
>  		u8 *data;
> +		int sg_num;
> +
> +		if (request_owned) {
> +			data =3D vzalloc(period_bytes);
> +		} else {

[Severity: Medium]
Can DMA to and from these vzalloc() capture buffers corrupt audio data on
architectures with VIVT or aliasing VIPT data caches (such as ARM32 or MIPS=
)?

virtsnd_pcm_capture_enqueue() dirties the vmalloc alias with memset() before
virtqueue_add_sgs(), and virtsnd_pcm_capture_commit_one_locked() and
virtsnd_pcm_capture_status() read through the vmalloc alias on completion.
vring_map_one_sg() maps the underlying pages via virtqueue_map_page_attrs(),
which maintains the linear mapping rather than the vmalloc alias, without a=
ny
flush_kernel_vmap_range() or invalidate_kernel_vmap_range().  Because enque=
ue
and completion run under IRQ-disabled spinlocks where vmap flushes are unsa=
fe,
using direct-mapped pages or sg_copy_to_buffer() / kmap_local_page() avoids
the alias coherency hazard.

[ ... ]

> +/* Caller holds vss->lock. */
> +int virtsnd_pcm_capture_refresh_mode_locked(struct virtio_pcm_substream =
*vss,
> +					    bool *free_running)
> +{
> +	struct snd_pcm_runtime *runtime;
> +	snd_pcm_uframes_t stop_threshold;
> +	u64 outstanding;
> +	bool new_free_running;
> +
> +	if (!vss->runtime_active || !vss->substream)
> +		return -EBADFD;
> +
> +	runtime =3D vss->substream->runtime;
> +	if (!runtime || !vss->buffer_bytes || !vss->capture_boundary)
> +		return -EBADFD;
> +
> +	/* Validate the currently committed policy before observing a transitio=
n. */
> +	if (!virtsnd_pcm_capture_counters_valid(vss))
> +		return -EIO;
> +
> +	stop_threshold =3D READ_ONCE(runtime->stop_threshold);
> +	new_free_running =3D stop_threshold =3D=3D vss->capture_boundary;

[Severity: Medium]
Does strict equality against vss->capture_boundary break free-running captu=
re
when userspace sets stop_threshold greater than runtime->boundary, such as
ULONG_MAX?

snd_pcm_sw_params() stores params->stop_threshold without clamping, and
snd_pcm_update_state() treats any stop_threshold >=3D runtime->boundary as
free-running.  Testing =3D=3D misclassifies larger values as bounded mode, =
which
throttles RX refills and forces spurious ring_capacity XRUNs.

[Severity: Medium]
What about valid stop_threshold values between runtime->buffer_size and
runtime->boundary (for example UINT_MAX on 64-bit, which never equals
runtime->boundary)?

In those configurations ALSA core does not request an XRUN stop at
buffer_size, yet new_free_running stays false and
virtsnd_pcm_capture_commit_one_locked() rejects completions with ring_capac=
ity
and latches XRUN as soon as unread occupancy reaches buffer_bytes.

[ ... ]

> +/* Caller holds the RX queue and vss locks and has sampled the policy. */
> +static int virtsnd_pcm_capture_enqueue(struct virtio_pcm_substream *vss,
> +				       bool free_running)
> +{
> +	struct virtio_snd_queue *queue =3D virtsnd_pcm_queue(vss);
> +	struct virtqueue *vqueue =3D queue->vqueue;
> +	unsigned long period_bytes;
> +	size_t free_bytes;
> +	size_t request_limit =3D vss->nmsgs;
> +	unsigned int i;
> +	bool added =3D false;

[ ... ]

> +	if (!free_running) {
> +		free_bytes =3D vss->buffer_bytes - vss->capture_ready;
> +		request_limit =3D free_bytes / period_bytes +
> +				!!(free_bytes % period_bytes);
> +		request_limit =3D min_t(size_t, request_limit, vss->nmsgs);
> +	}

[Severity: Medium]
Can free-running capture trip a spurious pointer_window XRUN under normal I=
RQ
coalescing or workqueue latency?

In free-running mode request_limit remains vss->nmsgs, so
virtsnd_pcm_capture_enqueue() submits full-period requests totaling
vss->buffer_bytes and refills back to vss->nmsgs inside hardirq before
elapsed_period can run virtsnd_pcm_cp_pointer() to advance
capture_pointer_seen_total.  On a 2-period buffer, draining 2 completed
periods in one virtsnd_pcm_notify_cb() loop makes
next_copied_total - capture_pointer_seen_total >=3D vss->buffer_bytes in
virtsnd_pcm_capture_commit_one_locked(), latching a fatal XRUN on a stream
that is supposed to run free-wheeling.

[ ... ]

> +		msg->xfer->stream_id =3D cpu_to_le32(vss->sid);
> +		/* Do not let an absent packed trailer reuse old PCM bytes. */
> +		memset(msg->data, 0, period_bytes);
> +		memset(msg->status, 0, sizeof(*msg->status));
> +		msg->status->status =3D cpu_to_le32(VIRTIO_SND_S_BAD_MSG);
> +		rc =3D virtqueue_add_sgs(vqueue, sgs, 1, 2, msg, GFP_ATOMIC);

[Severity: Medium]
Why zero the entire period_bytes vmalloc buffer on every capture refill when
virtsnd_capture_packed_status is false?

In the default mode virtsnd_pcm_capture_status() only reads *msg->status and
never inspects msg->data for a trailer, while
virtsnd_pcm_capture_commit_one_locked() only copies the validated audio_byt=
es.
Running memset(msg->data, 0, period_bytes) unconditionally in hardirq while
holding the card-wide RX queue->lock and vss->lock adds unnecessary write
bandwidth and inflates IRQ latency on every capture completion.

[Severity: Low]
Can non-coherent DMA platforms discard the pre-DMA VIRTIO_SND_S_BAD_MSG poi=
son
and msg->data zeroes before the device sees the buffers?

virtqueue_add_sgs() maps both in_sgs with DMA_FROM_DEVICE, which allows
non-coherent architectures (such as ARM32 and MIPS) to invalidate cache lin=
es
without writeback.  If a non-conforming device completes a reused descriptor
without writing status or a packed trailer, RAM can still hold the previous
completion's VIRTIO_SND_S_OK and PCM bytes.

> +		if (rc) {
> +			if (added && !(vss->features &
> +				       (1U << VIRTIO_SND_PCM_F_MSG_POLLING)) &&
> +			    virtqueue_kick_prepare(vqueue))
> +				virtqueue_notify(vqueue);
> +			return rc;
> +		}

[Severity: Medium]
Should a transient -ENOSPC from virtqueue_add_sgs() abort an active capture
stream when requests are already in flight?

All capture substreams share VIRTIO_SND_VQ_RX, so concurrent streams or
fallback to direct descriptors can hit -ENOSPC while vss->msg_count > 0.
Propagating that error causes virtsnd_pcm_capture_complete(),
virtsnd_pcm_capture_ack(), and virtsnd_pcm_reset() to immediately latch
vss->xfer_xrun =3D true instead of tolerating a partial refill and retrying=
 on
the next completion or ACK.

[ ... ]

> +	if (added && !(vss->features &
> +			(1U << VIRTIO_SND_PCM_F_MSG_POLLING)) &&
> +	    virtqueue_kick_prepare(vqueue))
> +		virtqueue_notify(vqueue);
> +
> +	return 0;
> +}

[Severity: Medium]
Does calling virtqueue_kick_prepare() and virtqueue_notify() here cause
unbatched per-completion kicks inside the RX IRQ drain loop?

virtsnd_pcm_notify_cb() loops over virtqueue_get_buf() under IRQ-disabled
queue->lock and invokes virtsnd_pcm_capture_complete() ->
virtsnd_pcm_capture_send() -> virtsnd_pcm_capture_enqueue() for each used
buffer.  When K capture buffers complete in one interrupt, this performs up=
 to
K memory barriers and K hypervisor VM-exit doorbells while holding queue->l=
ock
and vss->lock instead of kicking once after draining the queue.

[ ... ]

> +	else if (!free_running &&
> +		 audio_bytes >=3D vss->buffer_bytes - vss->capture_ready)
> +		invalid_reason =3D "ring_capacity";
> +	else if (!free_running &&
> +		 check_add_overflow(vss->capture_ready, audio_bytes, &next_ready))
> +		invalid_reason =3D "ready_overflow";
> +	else if (!free_running && next_ready >=3D vss->buffer_bytes)
> +		invalid_reason =3D "ring_full";

[Severity: Medium]
Does rejecting capture_ready =3D=3D vss->buffer_bytes discard a valid full-=
buffer
STOP tail during capture DRAINING?

Commit "ALSA: pcm: report partial progress under the stream lock" updated
snd_pcm_update_state() to keep a full capture buffer readable while draining
(avail =3D=3D runtime->buffer_size).  Because virtsnd_pcm_capture_enqueue()=
 queues
requests totaling vss->buffer_bytes, an in-flight STOP tail can bring unread
occupancy to exact buffer_bytes while the pointer delta remains strictly be=
low
buffer_bytes, yet the strict < checks here, in
virtsnd_pcm_capture_counters_valid(), and in
virtsnd_pcm_capture_refresh_mode_locked() reject it and latch XRUN.

> diff --git a/sound/virtio/virtio_pcm_ops.c b/sound/virtio/virtio_pcm_ops.c
> index 26b17febf818a..f8a1af5a59f7e 100644
> --- a/sound/virtio/virtio_pcm_ops.c
> +++ b/sound/virtio/virtio_pcm_ops.c
> @@ -3,10 +3,27 @@
>   * virtio-snd: Virtio sound device
>   * Copyright (C) 2021 OpenSynergy GmbH
>   */
> +#include <linux/moduleparam.h>
> +#include <linux/overflow.h>
> +#include <linux/spinlock.h>
>  #include <sound/pcm_params.h>
> =20
>  #include "virtio_card.h"
> =20
> +static const struct snd_pcm_ops virtsnd_pcm_capture_ops;
> +
> +bool virtsnd_capture_packed_status;
> +module_param_named(capture_packed_status, virtsnd_capture_packed_status,
> +		   bool, 0444);
> +MODULE_PARM_DESC(capture_packed_status,
> +		 "Read an explicitly opted-in packed PCM status trailer");
> +
> +static bool virtsnd_capture_pause_restart;
> +module_param_named(capture_pause_restart, virtsnd_capture_pause_restart,
> +		   bool, 0444);
> +MODULE_PARM_DESC(capture_pause_restart,
> +		 "Use release/reprepare pause compatibility instead of native pause");

[Severity: Low]
Can this commit be split into smaller, bisectable patches, and is the
default-off capture_pause_restart state machine needed in this form?

Bundling request-owned capture buffers, the move off managed buffers,
generation-based control serialization, separate RESET callbacks, and two
global module parameters into one 2,465-line commit makes review and bisect=
ion
difficult.  The capture_pause_restart option adds ~500 lines of a 13-state =
FSM
interleaved across PCM callbacks, can sleep up to 3 * virtsnd_msg_timeout_ms
uninterruptibly under the PCM stream and linked-group locks during pause, a=
nd
applies per-device quirks globally across all virtio-snd devices.  The comm=
it
message also keeps review-history prose ("reproduce the v27 failures") while
omitting behavioral changes such as playback RESET returning -EBUSY.

[ ... ]

> @@ -325,177 +622,828 @@ static int virtsnd_pcm_hw_params(struct snd_pcm_s=
ubstream *substream,
>  static int virtsnd_pcm_hw_free(struct snd_pcm_substream *substream)
>  {
>  	struct virtio_pcm_substream *vss =3D snd_pcm_substream_chip(substream);
> +	int rc;
> +
> +	guard(mutex)(&vss->lifecycle_lock);
> +	scoped_guard(spinlock_irqsave, &vss->lock) {
> +		vss->stopped |=3D vss->prepared;
> +		vss->prepared =3D false;
> +		vss->runtime_active =3D false;
> +		vss->xfer_enabled =3D false;
> +	}
> +	rc =3D virtsnd_pcm_sync_stop_locked(substream);
> +	cancel_work_sync(&vss->elapsed_period);
> =20
> -	virtsnd_pcm_close_ack(substream, false);
> +	if (vss->direction =3D=3D SNDRV_PCM_STREAM_CAPTURE) {
> +		scoped_guard(spinlock_irqsave, &vss->lock) {
> +			vss->runtime_active =3D false;
> +			vss->xfer_enabled =3D false;
> +		}
> +		cancel_work_sync(&vss->elapsed_period);

[Severity: Low]
Is this second clear of runtime_active and xfer_enabled and second
cancel_work_sync(&vss->elapsed_period) redundant?

Both flags were just cleared and elapsed_period was already quiesced and
cancelled above while holding vss->lifecycle_lock, and nothing can re-enable
them in between.

[ ... ]

> +	/* A rejected STOP leaves the device running and must precede RELEASE. =
*/
> +	rc =3D virtsnd_pcm_stop_device(vss, epoch);
> +	if (rc) {
> +		substream->runtime->stop_operating =3D true;
> +		return rc;
> +	}

[Severity: Medium]
Should the driver mutate ALSA core's private runtime->stop_operating field
directly, especially without holding the PCM stream lock?

This patch removes the pcm_stream_lock_irqsave guards around
runtime->stop_operating =3D true here and in virtsnd_pcm_hw_params(),
virtsnd_pcm_prepare_locked(), and virtsnd_pcm_pause_restart_fail() (among 16
driver writes to this internal field), which can race with the unlocked
check-and-clear in snd_pcm_sync_stop() and lose a pending teardown marker.
virtsnd_pcm_ack_state() also reaches directly into ALSA core's private
runtime->buffer_accessing counter rather than using a driver-facing core AP=
I.

[ ... ]

> +static int virtsnd_pcm_sync_stop(struct snd_pcm_substream *substream)
> +{
> +	struct virtio_pcm_substream *vss =3D snd_pcm_substream_chip(substream);
> +	bool teardown_pending;
> =20
> -	return snd_pcm_indirect_capture_transfer(substream, &vss->pcm_indirect,
> -						 virtsnd_pcm_legacy_capture_copy);
> +	guard(mutex)(&vss->lifecycle_lock);
> +	scoped_guard(pcm_stream_lock_irqsave, substream) {
> +		snd_pcm_state_t state =3D substream->runtime->state;
> +
> +		/*
> +		 * Trigger holds the PCM lock through its control requests. Wait
> +		 * for it, then leave a replacement active generation alone.
> +		 * lifecycle_lock keeps prepare from replacing an inactive one
> +		 * until sync_stop_locked has finished its teardown.
> +		 */
> +		guard(spinlock_irqsave)(&vss->lock);
> +		teardown_pending =3D vss->prepared || vss->release_required ||
> +			vss->msg_count || vss->device_running || vss->stopped;
> +		if (state =3D=3D SNDRV_PCM_STATE_RUNNING ||
> +		    state =3D=3D SNDRV_PCM_STATE_PAUSED ||
> +		    state =3D=3D SNDRV_PCM_STATE_PREPARED ||
> +		    state =3D=3D SNDRV_PCM_STATE_DRAINING) {
> +			/* Core may consume this marker before a later inactive teardown. */
> +			if (teardown_pending)
> +				substream->runtime->stop_operating =3D true;
> +			return 0;
> +		}
> +		if (vss->resetting) {
> +			substream->runtime->stop_operating =3D true;
> +			return -ECANCELED;
> +		}
> +	}
> +	return virtsnd_pcm_sync_stop_locked(substream);
>  }

[Severity: Medium]
Can virtsnd_pcm_sync_stop() tear down a newly prepared stream while
snd_pcm_prepare() is still in progress?

CPU0 (DROP)                          CPU1 (PREPARE)
snd_pcm_drop()
  state =3D SETUP
  stop_operating =3D true
  snd_pcm_sync_stop()
    stop_operating =3D false
                                     snd_pcm_prepare()
                                       snd_pcm_do_prepare()
                                         virtsnd_pcm_prepare()
                                           lock(lifecycle_lock)
                                           VIRTIO_SND_R_PCM_PREPARE
                                           prepared =3D true
                                           unlock(lifecycle_lock)
virtsnd_pcm_sync_stop()
  lock(lifecycle_lock)
  state =3D=3D SETUP
  virtsnd_pcm_sync_stop_locked()
    prepared =3D false
    VIRTIO_SND_R_PCM_RELEASE         <-- releases new generation
  unlock(lifecycle_lock)
                                         ...
                                         snd_pcm_post_prepare()
                                           state =3D PREPARED

virtsnd_pcm_prepare() drops vss->lifecycle_lock before snd_pcm_post_prepare=
()
updates runtime->state to SNDRV_PCM_STATE_PREPARED (and on linked streams t=
his
window spans every remaining peer's snd_pcm_do_prepare()).  Because
snd_pcm_drop() calls snd_pcm_sync_stop() without runtime->buffer_mutex,
virtsnd_pcm_sync_stop() observes SNDRV_PCM_STATE_SETUP, releases the new
generation on the device, and leaves ALSA believing the stream is prepared
while subsequent START, pointer, and ACK calls fail with -EBADFD or XRUN.

[ ... ]

> +/* RESET can discard partial fills only after the transport returns owne=
rship. */
> +static int virtsnd_pcm_playback_reset(struct snd_pcm_substream *substrea=
m)
> +{
> +	struct virtio_pcm_substream *vss =3D snd_pcm_substream_chip(substream);
> +	struct snd_pcm_runtime *runtime =3D substream->runtime;
> +	struct virtio_snd_queue *queue =3D virtsnd_pcm_queue(vss);
> +	size_t position;
> +	int rc;
> +
> +	/* The PCM lock excludes new ACK submissions through the entire reset. =
*/
> +	scoped_guard(spinlock_irqsave, &queue->lock) {
> +		guard(spinlock)(&vss->lock);
> +		if (vss->msg_count)
> +			return -EBUSY;
> +	}

[Severity: Medium]
Does returning -EBUSY whenever vss->msg_count is non-zero break
SNDRV_PCM_IOCTL_RESET on active playback streams?

ALSA core allows RESET in RUNNING, PREPARED, PAUSED, and SUSPENDED states, =
and
normal playback submits full periods in virtsnd_pcm_pb_ack() so vss->msg_co=
unt
is non-zero during active or pre-filled playback.  On a linked capture and
playback group, snd_pcm_reset_substream() also resets members one by one wi=
th
no rollback, leaving capture reset and discarded while playback fails with
-EBUSY.

> +	vss->indirect_reset_observing =3D true;
> +	rc =3D snd_pcm_lib_reset(substream);
> +	vss->indirect_reset_observing =3D false;

[Severity: Medium]
Can vss->indirect_reset_observing leak to a concurrent SNDRV_PCM_IOCTL_SYNC=
_PTR
when snd_pcm_lib_reset() triggers an XRUN on a linked playback stream?

CPU0 (RESET)                         CPU1 (SYNC_PTR)
virtsnd_pcm_playback_reset()
  indirect_reset_observing =3D true
  snd_pcm_lib_reset()
    ...
    snd_pcm_stream_group_ref()
      snd_pcm_stream_unlock()
                                     snd_pcm_sync_ptr()
                                       snd_pcm_stream_lock()
                                       pcm_lib_apply_appl_ptr()
                                         virtsnd_pcm_pb_ack()
                                           indirect_reset_observing
                                           returns 0  <-- skips gate
                                       snd_pcm_stream_unlock()
      snd_pcm_group_lock()
      snd_pcm_stream_lock()
  indirect_reset_observing =3D false

When group->mutex is contended during linked XRUN or drain stop,
snd_pcm_stream_group_ref() temporarily drops the PCM stream lock while
indirect_reset_observing is still true.  A concurrent SYNC_PTR then enters
virtsnd_pcm_pb_ack(), bypasses virtsnd_pcm_ack_state() and the
buffer_accessing < 0 check, advances appl_ptr without queueing data, and
returns 0 instead of -EBADFD.

[ ... ]

>  	{
>  		.open =3D virtsnd_pcm_open,
>  		.close =3D virtsnd_pcm_close,
>  		.ioctl =3D snd_pcm_lib_ioctl,
>  		.hw_params =3D virtsnd_pcm_hw_params,
>  		.hw_free =3D virtsnd_pcm_hw_free,
>  		.prepare =3D virtsnd_pcm_prepare,
> -		.reset =3D virtsnd_pcm_reset,
>  		.trigger =3D virtsnd_pcm_trigger,
>  		.sync_stop =3D virtsnd_pcm_sync_stop,
>  		.pointer =3D virtsnd_pcm_cp_pointer,
>  		.ack =3D virtsnd_pcm_cp_ack,
>  	},
>  };
> +
> +/* All capture access uses validated request-owned payloads. */
> +static const struct snd_pcm_ops virtsnd_pcm_capture_ops =3D {
> +	.open =3D virtsnd_pcm_open,
> +	.close =3D virtsnd_pcm_close,
> +	.ioctl =3D snd_pcm_lib_ioctl,
> +	.reset =3D virtsnd_pcm_reset,
> +	.hw_params =3D virtsnd_pcm_hw_params,
> +	.hw_free =3D virtsnd_pcm_hw_free,
> +	.prepare =3D virtsnd_pcm_prepare,
> +	.trigger =3D virtsnd_pcm_trigger,
> +	.sync_stop =3D virtsnd_pcm_sync_stop,
> +	.pointer =3D virtsnd_pcm_cp_pointer,
> +	.ack =3D virtsnd_pcm_cp_ack,
> +};

[Severity: Low]
Can .reset =3D virtsnd_pcm_reset be kept directly in
virtsnd_pcm_ops[SNDRV_PCM_STREAM_CAPTURE] instead of duplicating the ops ta=
ble
and reassigning substream->ops on every open in virtsnd_pcm_open()?

Also, virtsnd_pcm_cp_ack() checks vss->indirect_reset_observing, which is d=
ead
code for capture since only virtsnd_pcm_playback_reset() ever sets that fla=
g.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-fix-virtio=
-snd-recovery-final-v34-0-819b5b30b259@gmail.com?part=3D10
