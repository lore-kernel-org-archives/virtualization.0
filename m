Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797817760;
	b=h70jpE4+PjY9WgmuZ5kAGGyqeOjCgjR3S5KQGjP5hK3QUfTjLEhX7zkeAaXIhITKcZ6M
	 8MoVtFdLkTsKx5v2+RNGDFMOl8QDYcBb2XxRYyEWfe2RG1X1A9Bb+QdeSSw6Qe2HG8RcP
	 h87vOMAdtDrmOqhqMDB+7mE1+meyRIj8pB58/KZIFzNtDHX7R9lhYI8MEWXyTf5xS1/C9
	 4uV4q8EofQSSF5R+aAXge6rdihPIBuKGvbMdX1AtzoIl29T04/pOv0y31vKeRxhhU2kcJ
	 OUiWI7RdINxxlvEcblBvDh1VpXEV6Kkf1DUVkTISpQYFb7ZqR3rThUUFWC2iiAyRq5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797817760;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5YT2PmlVeYXcweuSHOJdj/dLsONKdOHzHPgrRr2YIIU=;
	b=iZpYZC1S4mmTMx+klRLsIWYxtylG4O/viO43KPfkthPGZzRso5Hi8XlNXapauK3oAba9
	 +dZLzaT4L8NivjDLqeghOF12lug8vXqQM04MrypLTXUquSW27pAObE4CgvWk+je0IisIz
	 hike/vS1ABaWOa/QjiV5b/61JkvLBS7AhIA+S5SGp3IUcxzWsY0lQku7lK0UITNVaGc2n
	 FWylvrAWCjdu88d0Z223NdG/MoQwOJxGBOPiVqpQABXwCiECOxq4/dFoiKT0zSfz6kzF8
	 +6tDwP4WxEF8gKP2iPhldLovPBuLwvaccZKAizDafpofJrHzL5cLYFUYgdjQP87i+fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H6LuqD9T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AFBA606A31A;
	Mon, 21 Dec 2026 01:49:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H6LuqD9T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4D161F000D9;
	Mon, 21 Dec 2026 01:49:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797817760;
	bh=5YT2PmlVeYXcweuSHOJdj/dLsONKdOHzHPgrRr2YIIU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H6LuqD9TIxdOPMBk9LOluhpbESIvrK2sLdn7hhgYOkY/i+4LqPsjceivf4/uIy0L0
	 xx8ZLo3knQfwbwMuB2wSU1X8V5vTVJksgT0aIXTf8nXZlfKCBDrOLqjt6+YxCIQqRw
	 twibbDEpB6N0Y5MPzH5VvvyhHgxHO6cqMYw1WrSXbX0F3jdtQk8rQW6NwettWrtfv5
	 JEdMxAeliGFE//1zlIEcvvtbJMHOnw9OgqgAiqENInEa0RLsql0l28HnttyBE1X+UJ
	 itqN3BNR48mvoazZj28t3nP7H1vg5vcqbNh67hORyJqEDZFEZnmH4Xp2Y8Q1xQJhZt
	 2btevNfiCNFZA==
Message-ID: <sashiko-outbox-280839@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v36 15/16] ALSA: virtio: reprepare capture on resume for
 Apple VZ
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>
Cc: linux-sound@vger.kernel.org, virtualization@lists.linux.dev, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261221-fix-virtio-snd-recovery-final-v36-15-7d78a4654466@gmail.com>
References: <20261221-fix-virtio-snd-recovery-final-v36-0-7d78a4654466@gmail.com>
 <20261221-fix-virtio-snd-recovery-final-v36-15-7d78a4654466@gmail.com>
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
Date: Mon, 21 Dec 2026 01:49:19 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] ALSA: virtio: TOCTOU race bricks capture stream in
  RESET_REQUIRED
- [Medium] ALSA: virtio: hardcoded /hypervisor DT path in
  virtsnd_capture_needs_restart()
- [Medium] ALSA: virtio: ctl_settle_locked() can overwrite
  RESET_REQUIRED
- [Medium] ALSA: virtio: stale capture_refills waiters starve capture
  streams
- [Medium] ALSA: virtio: TOCTOU race permanently bricks capture
  pause_restart_state
- [Low] ALSA: virtio: redundant teardown checks and parallel state
  machine duplication
--

commit 616df1a143ad3a5ce7e7193e3388c736954a7243
Author: Joonho Lee <mynameisjune111@gmail.com>

ALSA: virtio: reprepare capture on resume for Apple VZ

This commit adds a capture_pause_restart mode, auto-enabled on Apple VZ
guests or via a module parameter, that releases capture streams on PAUSE
and reprepares them on resume. It tracks capture control transitions
through a new pause_restart_state machine across prepare, trigger, and
teardown paths.

> diff --git a/sound/virtio/virtio_pcm.c b/sound/virtio/virtio_pcm.c
> index 54dc73727e675..f2eaa6c3b5285 100644
> --- a/sound/virtio/virtio_pcm.c
> +++ b/sound/virtio/virtio_pcm.c
> @@ -4,10 +4,31 @@
>   * Copyright (C) 2021 OpenSynergy GmbH
>   */
>  #include <linux/moduleparam.h>
> +#include <linux/of.h>
>  #include <linux/virtio_config.h>
> =20
>  #include "virtio_card.h"
> =20
> +static int capture_pause_restart =3D -1;
> +module_param(capture_pause_restart, bint, 0444);
> +MODULE_PARM_DESC(capture_pause_restart,
> +		 "Release and reprepare capture on pause (default: auto, 0: off, 1: on=
)");
> +
> +/* Apple VZ can acknowledge START after STOP without returning RX buffer=
s. */
> +static bool virtsnd_capture_needs_restart(void)
> +{
> +	struct device_node *node;
> +	bool restart;
> +
> +	if (capture_pause_restart >=3D 0)
> +		return capture_pause_restart;
> +
> +	node =3D of_find_node_by_path("/hypervisor");
> +	restart =3D node && of_device_is_compatible(node, "apple,virtualization=
-generic-platform");
> +	of_node_put(node);
> +	return restart;
> +}

[Severity: Medium]
Should virtsnd_capture_needs_restart() avoid looking up the hardcoded
/hypervisor Devicetree path?

Treating a Devicetree node path as ABI violates Open Firmware policy and
fails if the hypervisor node carries a unit address or different name;
matching via of_find_compatible_node() avoids relying on the node name.

The "apple,virtualization-generic-platform" compatible string is also not
documented under Documentation/devicetree/bindings/. In addition, when
CONFIG_OF is disabled or an Apple VZ guest boots via UEFI/ACPI without a
Devicetree, of_find_node_by_path() returns NULL and auto-detection silently
disables the workaround unless capture_pause_restart=3D1 is passed manually.

> diff --git a/sound/virtio/virtio_pcm_ops.c b/sound/virtio/virtio_pcm_ops.c
> index a0bb3d26556ea..115e92c4d2b09 100644
> --- a/sound/virtio/virtio_pcm_ops.c
> +++ b/sound/virtio/virtio_pcm_ops.c

[ ... ]

> @@ -181,7 +189,10 @@ void virtsnd_pcm_ctl_settle_locked(struct virtio_pcm=
_substream *vss, u64 epoch,
>  		if (vss->resetting || vss->reset_epoch !=3D epoch ||
>  		    !vss->control_late)
>  			return;
> -		if (!status) {
> +		if (virtsnd_pcm_pause_restart_enabled(vss)) {
> +			vss->pause_restart_state =3D status ? vss->restart_previous :
> +							   vss->restart_next;
> +		} else if (!status) {

[Severity: Medium]
Can virtsnd_pcm_ctl_settle_locked() clear a latched
VIRTSND_PCM_PAUSE_RESTART_RESET_REQUIRED state?

This assignment does not check that vss->pause_restart_state is still
VIRTSND_PCM_PAUSE_RESTART_PENDING. If another path already moved the
substream to RESET_REQUIRED while vss->control_late is non-zero, the late
reply replaces RESET_REQUIRED with restart_previous or restart_next and
clears vss->control_uncertain, allowing later PCM commands to run against an
unknown device state.

[ ... ]

> +static void
> +virtsnd_pcm_pause_restart_fail(struct virtio_pcm_substream *vss,
> +			       bool reset_required, u64 epoch)
> +{
> +	bool notify_xrun;
> +
> +	scoped_guard(spinlock_irqsave, &vss->lock) {
> +		if (vss->resetting || vss->reset_epoch !=3D epoch)
> +			return;
> +		notify_xrun =3D vss->runtime_active;
> +		vss->xfer_enabled =3D false;
> +		vss->stopped =3D true;
> +		vss->xfer_xrun =3D true;
> +		if (reset_required)
> +			vss->pause_restart_state =3D
> +				VIRTSND_PCM_PAUSE_RESTART_RESET_REQUIRED;
> +	}
> +	if (notify_xrun)
> +		virtsnd_pcm_schedule_period_elapsed(vss);
> +	snd_pcm_request_sync_stop(vss->substream);
> +}

[Severity: Medium]
Can virtsnd_pcm_pause_restart_fail() overwrite a freshly settled
pause_restart_state with VIRTSND_PCM_PAUSE_RESTART_RESET_REQUIRED?

virtsnd_pcm_pause_restart_send() checks vss->control_uncertain before
escalating VIRTSND_PCM_PAUSE_RESTART_PENDING, because a timed-out or
freezer-interrupted command legitimately stays in PENDING while awaiting its
late reply. Callers such as virtsnd_pcm_pause_restart_start(),
virtsnd_pcm_pause_restart_pause(), and virtsnd_pcm_prepare_locked() instead
sample state under vss->lock without checking vss->control_uncertain, drop
the lock, and call virtsnd_pcm_pause_restart_fail(vss, true, epoch):

CPU0                              CPU1 (<irq>)
virtsnd_pcm_pause_restart_start()
  lock(&vss->lock)
  state =3D PENDING
  unlock(&vss->lock)
                                  virtsnd_pcm_ctl_settle_locked()
                                    lock(&vss->lock)
                                    pause_restart_state =3D restart_next
                                    control_late =3D 0
                                    control_uncertain =3D false
                                    unlock(&vss->lock)
  virtsnd_pcm_pause_restart_fail(..., true, ...)
    lock(&vss->lock)
    pause_restart_state =3D RESET_REQUIRED  <-- overwrites settled state

With control_late already zero and pause_restart_state only cleared on
device suspend or removal in virtsnd_cancel_period_work(), closing and
reopening the capture device cannot recover and all further operations fail
with -EIO until reprobe or suspend.

[ ... ]

> +	scoped_guard(spinlock_irqsave, &queue->lock) {
> +		guard(spinlock)(&vss->lock);
> +		if (vss->resetting || vss->reset_epoch !=3D epoch) {
> +			rc =3D -ECANCELED;
> +		} else if (vss->xfer_xrun) {
> +			rc =3D -EPIPE;
> +		} else if (vss->pause_restart_state !=3D
> +			    VIRTSND_PCM_PAUSE_RESTART_PREPARED ||
> +		    vss->msg_count || !vss->runtime_active) {
> +			rc =3D -EBADFD;
> +		} else {
> +			rc =3D virtsnd_pcm_capture_send(vss);
> +			if (!rc)
> +				vss->xfer_enabled =3D true;
> +		}
> +	}

[Severity: Medium]
Can a stale waiter on snd->capture_refills starve virtsnd_pcm_capture_send()
here and leave a newly started capture stream with zero RX buffers?

Paths that disable capture transfer or stop a stream=E2=80=94including
virtsnd_pcm_pause_restart_stop(), virtsnd_pcm_pause_restart_fail(), and the
native STOP, PAUSE_PUSH, and SUSPEND handlers=E2=80=94never unlink
vss->capture_refill_entry from snd->capture_refills. If stream A hits
-ENOSPC in virtsnd_pcm_capture_enqueue(), joins snd->capture_refills, and is
then stopped or paused without releasing its in-flight descriptors, it
remains at the head of snd->capture_refills with xfer_enabled false.

When stream B later starts or resumes via virtsnd_pcm_capture_send(), the
head check forces quota to 0:

sound/virtio/virtio_pcm_msg.c:virtsnd_pcm_capture_send() {
	...
	if (vqueue && vqueue->num_free < virtqueue_get_vring_size(vqueue) &&
	    !list_empty(&vss->snd->capture_refills)) {
		/* Share returned descriptors before refilling an older stream. */
		if (!list_is_first(&vss->capture_refill_entry,
				   &vss->snd->capture_refills))
			quota =3D 0;
	...
}

virtsnd_pcm_capture_send() then returns 0 with msg_count still 0, and stream
B sends VIRTIO_SND_R_PCM_START with no queued RX buffers. With A stopped on
the device, no RX completion fires to drain capture_refills, and in default
managed mode virtsnd_pcm_period_elapsed() skips virtsnd_pcm_capture_refill(=
),
stalling stream B until A releases its buffers or the device resets.
Unlinking vss->capture_refill_entry when a stream disables transfer or stops
would avoid this.

[ ... ]

> +static int virtsnd_pcm_pause_restart_stop(struct virtio_pcm_substream *v=
ss,
> +					  bool suspend)
> +{
> +	enum virtio_pcm_pause_restart_state state;
> +	int rc;
> +	u64 epoch;
> +
> +	scoped_guard(spinlock_irqsave, &vss->lock) {
> +		if (vss->resetting)
> +			return -ECANCELED;
> +		epoch =3D vss->reset_epoch;
> +		if (suspend)
> +			vss->suspended =3D true;
> +		if (!vss->prepared && !vss->msg_count)
> +			return 0;
> +		vss->xfer_enabled =3D false;
> +		vss->stopped =3D true;
> +		vss->capture_stopping =3D true;
> +		vss->capture_quiet_sequence =3D vss->capture_submit_sequence;
> +		state =3D vss->pause_restart_state;
> +	}
> +
> +	if (state =3D=3D VIRTSND_PCM_PAUSE_RESTART_RESET_REQUIRED ||
> +	    state =3D=3D VIRTSND_PCM_PAUSE_RESTART_PENDING) {
> +		virtsnd_pcm_pause_restart_fail(vss, true, epoch);
> +		return -EIO;
> +	}

[Severity: High]
Can an unprivileged user trigger a race here via SIGKILL that bricks the
capture substream in VIRTSND_PCM_PAUSE_RESTART_RESET_REQUIRED and pins its
RX buffers?

virtsnd_ctl_msg_wait_pcm() uses wait_for_completion_killable_timeout(), so
killing a process while a PCM control request is in flight defers the
request with vss->control_uncertain set and pause_restart_state left in
PENDING. Process exit then runs snd_pcm_release_substream() -> snd_pcm_drop=
()
-> virtsnd_pcm_pause_restart_stop(), which reads PENDING without checking
vss->control_uncertain, drops vss->lock, and calls
virtsnd_pcm_pause_restart_fail(vss, true, epoch).

If the deferred reply completes in interrupt context before
virtsnd_pcm_pause_restart_fail() reacquires vss->lock,
virtsnd_pcm_ctl_settle_locked() settles the state and clears
control_uncertain, and virtsnd_pcm_pause_restart_fail() immediately
overwrites pause_restart_state with RESET_REQUIRED. Once wedged in
RESET_REQUIRED, virtsnd_pcm_pause_restart_sync_stop() refuses to send
VIRTIO_SND_R_PCM_RELEASE, so vss->msg_count stays non-zero,
virtsnd_pcm_hw_free() skips virtsnd_pcm_msg_free(), and the capture messages
and pages remain pinned while all subsequent operations fail with -EIO until
device suspend or reprobe.

Checking vss->control_uncertain under vss->lock and returning -EIO without
escalating to RESET_REQUIRED (as virtsnd_pcm_pause_restart_send() does)
would prevent wedging the stream.

[ ... ]

> +static int
> +virtsnd_pcm_pause_restart_sync_stop(struct snd_pcm_substream *substream)
> +{
> +	struct virtio_pcm_substream *vss =3D snd_pcm_substream_chip(substream);
> +	unsigned long js =3D virtsnd_control_timeout();
> +	enum virtio_pcm_pause_restart_state state;
> +	long waited;
> +	int rc;
> +	u64 epoch;
> +
> +	scoped_guard(spinlock_irqsave, &vss->lock) {
> +		if (vss->resetting)
> +			return -ECANCELED;
> +		epoch =3D vss->reset_epoch;
> +		vss->xfer_enabled =3D false;
> +		vss->stopped =3D true;
> +		if (vss->direction =3D=3D SNDRV_PCM_STREAM_CAPTURE) {
> +			vss->capture_stopping =3D true;
> +			vss->capture_quiet_sequence =3D
> +				vss->capture_submit_sequence;
> +		}
> +		state =3D vss->pause_restart_state;
> +	}
> +	cancel_delayed_work_sync(&vss->elapsed_period);

[Severity: Low]
Are the direction check and cancel_delayed_work_sync() call redundant here?

The sole caller, virtsnd_pcm_release_locked(), already calls
virtsnd_pcm_quiesce_period_work(vss) (which executes
disable_delayed_work_sync(&vss->elapsed_period)) and guards this call with
virtsnd_pcm_pause_restart_enabled(vss), which already requires
SNDRV_PCM_STREAM_CAPTURE.

In sound/virtio/virtio_card.c, resetting vss->pause_restart_state in
virtsnd_cancel_period_work() also splits it away from the other PCM control
fields reset together in virtsnd_reset_vqs(). More broadly, maintaining the
9-state enum virtio_pcm_pause_restart_state alongside the existing native
control flags duplicates much of the trigger and sync_stop logic instead of
extending the existing state tracking.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-fix-virtio=
-snd-recovery-final-v36-0-7d78a4654466@gmail.com?part=3D15
