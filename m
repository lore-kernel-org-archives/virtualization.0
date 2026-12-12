Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084576;
	b=D4/gy7QpDn8yCgEyK+QNFtLiV1DOIEJQahGa1+fZC3c9hZxXxNE3O3nP+KjRPMvlHgp9
	 3PqSz7g1C2e36FoBNc320mN0L5u4h8NJptW/UCisGWum7i5xd0l/7970VvXullP4kiSAo
	 k3P1T9qhy17qHV1Rydk1v/+XY8kaSqRzUBQ39O/qAq6wFSBRtzgWV9gOhfU5AjeUjsrc5
	 G96G6PnCjkLDAW9Efwb7oymkgaWyypT30RfRgj274kuJy39jVeWDGvMCWOmBBq1hPuhbu
	 M9aF4qoCwhwa9UspZi3XehhveNasX7HFJi+AYo/8LWHoJ0sa/AlDyOMkVR2ca4qTOaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084576;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+ARIKdr8Yasts4SyohMuQHJGaCS512r3NNxryVCAedk=;
	b=CBilM5INCh2YH2dVCT5gE6Po51fo/midRkS4tOznU0B4Dui5SgfavWH41k7foZqWgrNw
	 2ke1AGR3Z0gT7fcITGD5Le7pb6wSbbHsamak2xwiENydxWsgeX1qB+bUHhtmC4FqbMrtU
	 Md+pQnR6ZAgJv15xB0uaYxSWV8jabynaMy7zAz1yrZ1QhkLPi8lfyIDCkXvYQEh+7p4yA
	 0P8oV5VK8tT4wmbZAiXn2ftN25SC4xdcdLvp5dJe6LfYPlaLXvQt2SMvZnYjeuL4yJJhg
	 elvfX0TVuS8BorMlGMzAPYhufMp1Nbl7OJXLrJ5qyNQinT5/biuXz+LOWtD1PNwPCrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+Nao3ju;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 565C8606A31D;
	Sat, 12 Dec 2026 14:09:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+Nao3ju
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7E361F01562;
	Sat, 12 Dec 2026 14:09:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797084575;
	bh=+ARIKdr8Yasts4SyohMuQHJGaCS512r3NNxryVCAedk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R+Nao3juc7eIKWqh460Z51BNWuvADXUeQcRgy+VgXNcGuk1jCkMWwLuK/jh614Un5
	 fVdTw3Uh4F4IFqCTUEGn22e/wDlqfmjUPCSc/nYtjk5ct7p4bujYOSHOgLEbHW1SRB
	 usOF92rOwLxRBxwlgX+BUoNlitMplgmw5mbSyI/N1mK+vth7Xe9JBqGeEZenVZ/6OG
	 2wfY8ncm2QTZtvYSR9rbEmUDh35TypvoFrZrR61JBgsVghm+c9fWUBk++ml2KfcW3z
	 MnrM4u56reT6RWf0VlMpFejsAO8rr1+SaJTHZxaWWIw/jYXgVtcrIPfQtaJ5DAqTKt
	 XXAj5NCuxyYBw==
Message-ID: <sashiko-outbox-265637@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v35 10/16] ALSA: virtio: use request-owned capture and
 serialize recovery
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>, linux-sound@vger.kernel.org
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261212-fix-virtio-snd-recovery-final-v35-10-01f61ec0cdbd@gmail.com>
References: <20261212-fix-virtio-snd-recovery-final-v35-0-01f61ec0cdbd@gmail.com>
 <20261212-fix-virtio-snd-recovery-final-v35-10-01f61ec0cdbd@gmail.com>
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
Date: Sat, 12 Dec 2026 14:09:34 +0000

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] ALSA: virtio: stale capture_refills waiters permanently starve
  RX queue
- [High] ALSA: virtio: 64-bit division in virtsnd_pcm_capture_enqueue()
  breaks 32-bit
- [Medium] ALSA: virtio: virtsnd_pcm_hw_params() breaks OSS mmap with
  -EBADFD
- [Medium] ALSA: virtio: virtsnd_pcm_period_elapsed() drops XRUNs during
  PCM reset
- [Medium] ALSA: virtio: RX refill waiter demotion on -ENOSPC breaks
  stream fairness
- [Medium] ALSA: virtio: capture hardirq memcpy and O(n^2) scan under RX
  queue lock
- [Medium] ALSA: virtio: stop_threshold check breaks capture above
  buffer_size
- [Medium] ALSA: virtio: uninterruptible I/O flush lacks freezer check
  and timeout cap
- [Medium] ALSA: virtio: virtsnd_pcm_playback_reset() fails with -EBUSY
  on active streams
- [Low] ALSA: virtio: virtsnd_pcm_period_elapsed() takes RX lock in
  managed mode
- [Low] ALSA: virtio: virtsnd_pcm_schedule_period_elapsed() ignores
  highpri wq
- [Low] ALSA: virtio: DMA_FROM_DEVICE discards pre-DMA status poison and
  zeroes
--

commit f4fb77dd6ae053fef3a7d247af846ebb5cc13fd4
Author: Joonho Lee <mynameisjune111@gmail.com>

ALSA: virtio: use request-owned capture and serialize recovery

This commit switches VirtIO capture to request-owned DMA buffers with
in-order completion staging, serializes PCM control transitions by reset
epoch, and adds separate capture and playback RESET handling.

Link: https://lore.kernel.org/linux-sound/sashiko-outbox-210240@kernel.org/

> diff --git a/sound/virtio/virtio_pcm.c b/sound/virtio/virtio_pcm.c
> index ec2a0a883b2b7..71dd781cac014 100644
> --- a/sound/virtio/virtio_pcm.c
> +++ b/sound/virtio/virtio_pcm.c

[ ... ]

> @@ -310,8 +310,98 @@ static void virtsnd_pcm_period_elapsed(struct work_s=
truct *work)
>  {
>  	struct virtio_pcm_substream *vss =3D
>  		container_of(work, struct virtio_pcm_substream, elapsed_period);
> +	struct snd_pcm_substream *substream =3D vss->substream;
> +	struct snd_pcm_runtime *runtime;

[ ... ]

> +	/* Serialize the pointer snapshot with ALSA's pointer and ACK callbacks=
. */
> +	guard(pcm_stream_lock_irqsave)(substream);
> +	runtime =3D substream->runtime;
> +	if (!runtime || snd_pcm_buffer_access_blocked(runtime))
> +		return;

[Severity: Medium]
Can virtsnd_pcm_period_elapsed() silently drop an XRUN notification
scheduled during SNDRV_PCM_IOCTL_RESET?

CPU0                                CPU1
snd_pcm_action_nonatomic()
  snd_pcm_buffer_access_lock()
  snd_pcm_reset_substream()
    pcm_stream_lock_irq()
    virtsnd_pcm_reset()
      vss->xfer_xrun =3D true
      schedule_work(&elapsed_period)
    pcm_stream_unlock_irq()
                                    virtsnd_pcm_period_elapsed()
                                      snd_pcm_buffer_access_blocked() -> tr=
ue
                                      return;  <-- XRUN wakeup dropped
  snd_pcm_buffer_access_unlock()

snd_pcm_buffer_access_unlock() does not reschedule elapsed_period, and
with vss->xfer_xrun already latched later completions drop without
rescheduling it either.  This leaves the running stream wedged and hangs
blocked userspace read() or poll() callers indefinitely.

[ ... ]

> +	if (snd_pcm_running(substream))
> +		virtsnd_pcm_capture_refill(vss);
>  }

[Severity: Low]
Does this acquire the shared RX queue->lock on every capture period
callback even in default managed mode?

virtsnd_pcm_capture_refill() takes queue->lock with IRQs disabled and
vss->lock before discovering that vss->capture_free_running is false.
Since virtsnd_pcm_period_elapsed() already holds pcm_stream_lock_irqsave
and takes vss->lock above, sampling capture_free_running there would
avoid the unnecessary queue->lock contention.

> diff --git a/sound/virtio/virtio_pcm.h b/sound/virtio/virtio_pcm.h
> index efb3c8da7454e..6d256ced64a57 100644
> --- a/sound/virtio/virtio_pcm.h
> +++ b/sound/virtio/virtio_pcm.h

[ ... ]

> +/* Queue capture notifications on the high-priority workqueue. */
> +static inline bool
> +virtsnd_pcm_schedule_period_elapsed(struct virtio_pcm_substream *vss)
> +{
> +	return schedule_work(&vss->elapsed_period);
> +}

[Severity: Low]
Should virtsnd_pcm_schedule_period_elapsed() use
queue_work(system_highpri_wq, &vss->elapsed_period) instead of
schedule_work()?

The comment states capture notifications are queued on the high-priority
workqueue, but schedule_work() queues on normal-priority
system_percpu_wq, defeating the intended latency optimization.

> diff --git a/sound/virtio/virtio_pcm_msg.c b/sound/virtio/virtio_pcm_msg.c
> index 6fab12f21bdd6..87c9002f132e7 100644
> --- a/sound/virtio/virtio_pcm_msg.c
> +++ b/sound/virtio/virtio_pcm_msg.c

[ ... ]

> +/* Caller holds vss->lock. */
> +int virtsnd_pcm_capture_refresh_mode_locked(struct virtio_pcm_substream =
*vss,
> +					    bool *free_running)
> +{

[ ... ]

> +	stop_threshold =3D READ_ONCE(runtime->stop_threshold);
> +	new_free_running =3D stop_threshold >=3D vss->capture_boundary;

[Severity: Medium]
Does checking stop_threshold >=3D vss->capture_boundary mishandle valid
stop_threshold values between runtime->buffer_size and runtime->boundary?

32-bit compat clients on 64-bit kernels pass their 32-bit boundary
verbatim in snd_pcm_ioctl_sw_params_compat(), leaving
buffer_size < stop_threshold < capture_boundary and free_running false.

Once capture_ready reaches buffer_bytes, virtsnd_pcm_capture_enqueue()
sets request_limit to 0 and stalls the RX queue while ALSA keeps the
stream running; if a partial remainder leaves less than a period free,
DIV_ROUND_UP() queues a full period that
virtsnd_pcm_capture_commit_one_locked() rejects with ring_capacity,
latching a spurious XRUN below stop_threshold.

[ ... ]

> +	if (free_running) {
> +		u64 unobserved =3D vss->capture_copied_total -
> +				 vss->capture_pointer_seen_total;
> +
> +		if (unobserved > vss->buffer_bytes)
> +			return -EIO;
> +
> +		/* Reserve space for in-flight and out-of-order completions. */
> +		request_limit =3D (vss->buffer_bytes - unobserved) / period_bytes;

[Severity: High]
Does this 64-bit division break 32-bit builds with an undefined reference
to __udivdi3?

unobserved is u64 and period_bytes is a runtime unsigned long, so
(vss->buffer_bytes - unobserved) / period_bytes performs a raw 64-bit
unsigned division on 32-bit targets.  Casting unobserved to size_t (after
the unobserved > vss->buffer_bytes check) or using div64_ul() avoids the
link failure.

[ ... ]

> +		msg->xfer->stream_id =3D cpu_to_le32(vss->sid);
> +		/* A packed trailer may occupy the payload buffer. */
> +		if (virtsnd_capture_packed_status)
> +			virtsnd_pcm_capture_clear(msg, period_bytes);
> +		memset(msg->status, 0, sizeof(*msg->status));
> +		msg->status->status =3D cpu_to_le32(VIRTIO_SND_S_BAD_MSG);
> +		rc =3D virtqueue_add_sgs(vqueue, sgs, 1, 2, msg, GFP_ATOMIC);

[Severity: Low]
Can DMA_FROM_DEVICE mapping discard the pre-DMA zeroing of capture_pages
and the VIRTIO_SND_S_BAD_MSG sentinel written to msg->status?

virtqueue_add_sgs() maps device-writable RX scatterlists with
DMA_FROM_DEVICE, which on non-coherent DMA platforms (such as ARM32 or
MIPS) may invalidate dirty cache lines without writeback, and SWIOTLB
does not copy CPU data into bounce slots before DMA.  If a non-conforming
device completes a reused descriptor without writing status or a packed
trailer, stale VIRTIO_SND_S_OK or prior PCM bytes can survive in RAM and
pass virtsnd_pcm_capture_status().

[ ... ]

> +int virtsnd_pcm_capture_send(struct virtio_pcm_substream *vss)
> +{
> +	struct virtqueue *vqueue =3D virtsnd_pcm_queue(vss)->vqueue;
> +	bool notify =3D false;
> +	bool wanted =3D false;
> +	unsigned int quota =3D vss->nmsgs;
> +	int rc;
> +
> +	if (!list_empty(&vss->snd->capture_refills)) {
> +		/* Share returned descriptors before refilling an older stream. */
> +		if (!list_is_first(&vss->capture_refill_entry,
> +				   &vss->snd->capture_refills))
> +			quota =3D 0;
> +		else if (!list_is_singular(&vss->snd->capture_refills))
> +			quota =3D 1;
> +	}

[Severity: High]
Can a stale waiter in snd->capture_refills permanently starve other
capture streams sharing the RX virtqueue?

None of the pause, stop, suspend, release, hw_free, close, or XRUN paths
unlink vss->capture_refill_entry from snd->capture_refills.  If stream A
hits -ENOSPC, joins capture_refills, and is paused via
SNDRV_PCM_TRIGGER_PAUSE_PUSH, A stays at the head of capture_refills with
xfer_enabled false while its buffers remain uncompleted in the device.

When a second stream B starts and fits in the remaining free descriptors,
virtsnd_pcm_capture_send() sees A at the head and forces quota =3D 0, so B
starts with msg_count =3D=3D 0; in default managed mode
virtsnd_pcm_capture_refill() is a no-op, no RX IRQ ever fires, and B
stalls permanently.

Similarly, virtsnd_pcm_rx_refill() stops on the first -ENOSPC without
trying later waiters that need fewer descriptors.  Note that the
virtsnd_reset_vqs() cleanup is added later in commit "ALSA: virtio:
settle PCM control state from late replies", while these
pause/stop/XRUN/teardown paths and virtsnd_pcm_rx_refill() remain
unfixed.

[ ... ]

> +	ring_ptr =3D virtsnd_pcm_ring_offset(vss->capture_copied_total,
> +						  vss->buffer_bytes);
> +	first =3D min(audio_bytes, vss->buffer_bytes - ring_ptr);
> +	virtsnd_pcm_capture_copy(msg, runtime->dma_area + ring_ptr, 0, first);
> +	if (audio_bytes > first)
> +		virtsnd_pcm_capture_copy(msg, runtime->dma_area, first,
> +					 audio_bytes - first);

[ ... ]

> +/* Caller holds vss->lock. */
> +static bool virtsnd_pcm_capture_commit_ready_locked(
> +	struct virtio_pcm_substream *vss)
> +{
> +	bool got_audio =3D false;
> +	unsigned int i;
> +
> +	while (!vss->xfer_xrun) {
> +		struct virtio_pcm_msg *next =3D NULL;
> +
> +		for (i =3D 0; i < vss->nmsgs; i++) {
> +			struct virtio_pcm_msg *msg =3D vss->msgs[i];
> +
> +			if (msg->capture_complete &&
> +			    msg->capture_sequence =3D=3D vss->capture_commit_sequence) {
> +				next =3D msg;
> +				break;
> +			}
> +		}

[Severity: Medium]
Does copying full periods into vmalloc ring memory and scanning
vss->msgs[] in O(nmsgs^2) inside hardirq under the global RX queue->lock
introduce latency spikes and lock contention?

virtsnd_pcm_notify_cb() holds queue->lock with IRQs disabled across the
entire virtqueue_get_buf() drain loop, so out-of-order bursts rescan
vss->msgs[] for each sequence and copy up to the full PCM ring
page-by-page into runtime->dma_area while blocking all capture streams.
Since virtsnd_pcm_period_elapsed() already defers ALSA notification to a
workqueue, staging the payload copy outside queue->lock and hardirq would
avoid this contention.

[ ... ]

> +/* Refill once per stream after returning all used descriptors. */
> +static void virtsnd_pcm_rx_refill(struct virtio_snd *snd,
> +				  struct virtqueue *vqueue)
> +{
> +	bool notify =3D false;
> +
> +	while (!list_empty(&snd->capture_refills)) {
> +		struct virtio_pcm_substream *vss;
> +		bool queued =3D false;
> +		bool wanted =3D false;
> +		int rc;
> +
> +		vss =3D list_first_entry(&snd->capture_refills,
> +				       struct virtio_pcm_substream,
> +				       capture_refill_entry);
> +		list_del_init(&vss->capture_refill_entry);
> +		guard(spinlock)(&vss->lock);
> +		if (!vss->runtime_active || !vss->xfer_enabled || vss->xfer_xrun)
> +			continue;
> +		rc =3D virtsnd_pcm_capture_queue(vss, &notify, 1, &queued,
> +					       &wanted);
> +		if (rc) {
> +			dev_warn_ratelimited(&snd->vdev->dev,
> +					     "SID %u: failed to refill capture queue\n",
> +					     vss->sid);
> +			virtsnd_pcm_capture_xrun_locked(vss);
> +			continue;
> +		}
> +		if (queued && wanted &&
> +		    list_empty(&vss->capture_refill_entry)) {
> +			/* Give each waiting stream one request per round. */
> +			virtsnd_pcm_capture_wait(vss);
> +		} else if (!queued && !list_empty(&vss->capture_refill_entry)) {
> +			/* Wait for another completion without disturbing waiter order. */
> +			break;
> +		}
> +	}

[Severity: Medium]
Does virtsnd_pcm_capture_enqueue() demote the head waiter to the tail on
-ENOSPC, breaking the waiter order that the break branch tries to
preserve?

When virtsnd_pcm_capture_enqueue() hits -ENOSPC it calls
virtsnd_pcm_capture_wait(), which appends any stream with msg_count > 0
to the tail of snd->capture_refills before virtsnd_pcm_rx_refill() hits
the break.  virtsnd_pcm_capture_complete() also unlinks and re-appends
the completing stream to the tail when msg_count > 0.

With two streams A and B on a full RX queue (waiters [B, A]), every
completion lets B take the freed slot and rotate to [A, B], after which A
hits -ENOSPC and is demoted back to [B, A], letting B take every refill
until A drains to zero in-flight requests.

> diff --git a/sound/virtio/virtio_pcm_ops.c b/sound/virtio/virtio_pcm_ops.c
> index fd22bdf55bffc..55c89b60207e3 100644
> --- a/sound/virtio/virtio_pcm_ops.c
> +++ b/sound/virtio/virtio_pcm_ops.c

[ ... ]

> +	rc =3D snd_pcm_lib_malloc_pages(substream, params_buffer_bytes(hw_param=
s));
> +	if (rc < 0)
> +		return rc;
> +	substream->runtime->buffer_changed =3D rc > 0;

[Severity: Medium]
Does calling snd_pcm_lib_malloc_pages() unconditionally break OSS mmap
parameter reconfiguration with -EBADFD?

Switching from snd_pcm_set_managed_buffer_all() to
snd_pcm_lib_preallocate_pages_for_all() in virtsnd_pcm_build_devs() opts
out of managed_buffer_alloc.  ALSA core allows OSS streams to call
SNDRV_PCM_IOCTL_HW_PARAMS with unchanged parameters while mmap_count > 0,
but snd_pcm_lib_malloc_pages() returns -EBADFD whenever
atomic_read(&substream->mmap_count) is non-zero.

Because virtsnd_pcm_hw_params() already cleared vss->prepared and capture
vss->runtime_active above, and ALSA core skips hw_free() when
mmap_count > 0, the substream is left stuck so later prepare() calls also
fail with -EBADFD.  Guarding snd_pcm_lib_malloc_pages() with
if (!atomic_read(&substream->mmap_count)) matches ALSA's managed-buffer
behavior.

[ ... ]

> -	rc =3D wait_event_interruptible_timeout(vss->msg_empty,
> -					      !virtsnd_pcm_msg_pending_num(vss),
> -					      js);
> -	if (rc <=3D 0) {
> +	waited =3D wait_event_timeout(vss->msg_empty,
> +				    !virtsnd_pcm_msg_pending_num(vss),
> +				    js);
> +	if (waited <=3D 0) {

[Severity: Medium]
Can switching the I/O flush to raw wait_event_timeout() block system
suspend or hang forever in TASK_UNINTERRUPTIBLE?

virtsnd_msg_timeout_ms is a runtime-writable 0644 module parameter with
no upper cap.  On 32-bit HZ=3D1000 kernels, setting it to INT_MAX or higher
makes msecs_to_jiffies() return MAX_SCHEDULE_TIMEOUT, so
schedule_timeout() arms no timer and a stalled device hangs the caller
forever while holding vss->lifecycle_lock (and up to ~24.85 days on
64-bit).

Even for moderate values above freeze_timeout_msecs, raw
wait_event_timeout() ignores freezing(current), causing
freeze_processes() during suspend to fail with -EBUSY.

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
Does rejecting reset whenever vss->msg_count is non-zero break
SNDRV_PCM_IOCTL_RESET on active playback streams and desynchronize linked
PCM groups?

ALSA core permits reset in RUNNING, PREPARED, PAUSED, and SUSPENDED
states, and virtsnd_pcm_pb_ack() queues full periods immediately so
vss->msg_count > 0 is the normal active playback state.  When resetting a
linked capture and playback group, snd_pcm_reset_substream() has no
rollback on failure, so capture resets and discards buffered samples
while playback fails with -EBUSY.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-fix-virtio=
-snd-recovery-final-v35-0-01f61ec0cdbd@gmail.com?part=3D10
