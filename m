Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797085067;
	b=MXqM89velUCh4yEzCUItmmLSuHsH2I+M6GSSGEtWiIrIgEGiM6KfYPdafp5RGftLKz7h
	 LX6PLyQnzP9uUTcn2W1tvFwCwU0Ci2NpkuuXfXfEl1j3olD3bDjRQeuNoKxxmQWV4B9TZ
	 YCJzboe+NL9HKkI0nCpDzwk0P3ysqNZ4gGx6lQ+tX0JOWwjHpdKXX/ZQ+zxMwh3QrhMja
	 /xGI4vd4JUwyyUeC00DCwUBM4HIjO9ZowqUmAvcB6nghYAc+sM6T6L2L0QKG7nrwszuN/
	 lh1Ex6CS0EgDFEs+T2I4rf7NSxjz0dXAf1FBL3ibGNiS8Y6klNA7/4MgLTqowC4Qc2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797085067;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CdxwIr3bysNpl6tJizN8WcVSF9fc4cp+BPAMYYlLwYI=;
	b=jYaJ9mhWp12vDLW2YVefXyNlaUPIUtIzx7VT7/HQilkL4KQVIc69V3yEx5uX4KmoS92s
	 J9VkG9p7vMiovhqj6olIcYoa2PJX7sdQl6t0u0zuWtsYNp16B0NNw0+ZSBv1RTmWzYPzU
	 lHUGy9oBjHdgOLgSYgNcrKKTZkr4LpoealEhGbflQu3QQqZi3bqnfV7+yCrKyx2CkFHUv
	 C7J1doLeUvfiBGdO/5JTMhzHaCrpObG4rKkO/ltgzFNiJcapCGBa7CfrxDIkEARQJ4VO+
	 q9JnKVZx9x/y22SQNSU76fea0vZ/hq4oY2h6IBmtfMEm4lVjvq/blduhoYL8LYLa1Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EliSrMBO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2616A606A31A;
	Sat, 12 Dec 2026 14:17:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EliSrMBO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6C771F01562;
	Sat, 12 Dec 2026 14:17:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797085067;
	bh=CdxwIr3bysNpl6tJizN8WcVSF9fc4cp+BPAMYYlLwYI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EliSrMBOz/wnZ+u6pfsU/LDcixssCELaSnH2wtBZb2zP7n8mYmuG1uXeAUqs7rA2P
	 jpFB8UXd0F4ElPDnsWpU0alvsqXfPlwjt+BIC3UylKA5+p+/lCP1IIw66IaT0dEY8O
	 JBq3pspQBwhL/vBx9AJS13jGGrehZmZ07+4aBVExdlTW/HXPdeNT0R7WBrKJIgs8KT
	 3UfeF2yf02VRHSTMX4w3PfqwLfAz2nq7ESTH0XBUAgECRecjF8m7icgYv5d6UzH2YH
	 FD4X1MRvejeS0BJ/sycxh9gm26MZoRqzCRCucRVP1gtd40fFWWytqTUYUnrV08yjyd
	 CHnIc2qcsaQoQ==
Message-ID: <sashiko-outbox-265646@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v35 15/16] ALSA: virtio: preserve playback progress
 across pause and buffer access
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>, linux-sound@vger.kernel.org
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261212-fix-virtio-snd-recovery-final-v35-15-01f61ec0cdbd@gmail.com>
References: <20261212-fix-virtio-snd-recovery-final-v35-0-01f61ec0cdbd@gmail.com>
 <20261212-fix-virtio-snd-recovery-final-v35-15-01f61ec0cdbd@gmail.com>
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
Date: Sat, 12 Dec 2026 14:17:46 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ALSA: virtio: stale playback_period_pending causes false wrap
  XRUN
- [Medium] ALSA: virtio: virtsnd_pcm_period_elapsed() drops blocked
  playback wakeups
--

commit a8e82b01fc02d809efe5723590d835d7ac8d4b76
Author: Joonho Lee <mynameisjune111@gmail.com>

ALSA: virtio: preserve playback progress across pause and buffer access

This commit tracks completed playback bytes separately from the ring
offset, caches device latency independently of the ALSA runtime, and
guards playback period notifications and pointer-driven ACK refills
across pause, reset, and blocked buffer access.

> diff --git a/sound/virtio/virtio_pcm.c b/sound/virtio/virtio_pcm.c
> index 71dd781cac014..3f3f30437b686 100644
> --- a/sound/virtio/virtio_pcm.c
> +++ b/sound/virtio/virtio_pcm.c
> @@ -338,6 +338,12 @@ static void virtsnd_pcm_period_elapsed(struct work_s=
truct *work)
>  	}
> =20
>  	if (vss->direction !=3D SNDRV_PCM_STREAM_CAPTURE) {
> +		scoped_guard(spinlock_irqsave, &vss->lock) {
> +			if (!vss->xfer_xrun && !vss->playback_period_pending &&
> +			    !vss->playback_pending_bytes)
> +				return;
> +			vss->playback_period_pending =3D false;
> +		}
>  		snd_pcm_period_elapsed_under_stream_lock(substream);
>  		return;
>  	}

[Severity: Medium]
Can clearing vss->playback_period_pending before virtsnd_pcm_pb_pointer()
drains vss->playback_pending_bytes leave the flag stale and trigger a false
hw_ptr wrap XRUN?

Because the PCM is nonatomic, guard(pcm_stream_lock_irqsave)(substream)
acquires a mutex without disabling interrupts, so a TX completion can run
between releasing vss->lock here and reacquiring it in
virtsnd_pcm_pb_pointer():

CPU0 (kworker)                    CPU1 (TX IRQ)
virtsnd_pcm_period_elapsed()
  lock(&vss->lock)
  playback_period_pending =3D false
  unlock(&vss->lock)
                                  virtsnd_pcm_msg_complete()
                                    lock(&vss->lock)
                                    playback_pending_bytes +=3D period
                                    playback_period_pending =3D true
                                    schedule_work(&elapsed_period)
                                    unlock(&vss->lock)
  snd_pcm_period_elapsed_under_stream_lock()
    virtsnd_pcm_pb_pointer()
      lock(&vss->lock)
      drains playback_pending_bytes  <-- playback_period_pending stays true
      unlock(&vss->lock)

virtsnd_pcm_pb_pointer() consumes all pending bytes (including the racing
period) without clearing vss->playback_period_pending, leaving
runtime->status->hw_ptr equal to runtime->hw_ptr_interrupt while the flag
is still set.

When pause and resume backdate runtime->hw_ptr_jiffies in
snd_pcm_do_pause(), virtsnd_pcm_trigger_inner() sees
virtsnd_pcm_playback_progress_pending() return true and schedules
elapsed_period.  The worker then calls
snd_pcm_period_elapsed_under_stream_lock() with zero new progress, and
snd_pcm_update_hw_ptr0() treats the equal cursors and backdated timestamp
as a full-buffer wrap and raises a spurious XRUN.

Clearing vss->playback_period_pending under vss->lock inside
virtsnd_pcm_pb_pointer() once all pending bytes are consumed would close
this window.

[ ... ]

> diff --git a/sound/virtio/virtio_pcm_ops.c b/sound/virtio/virtio_pcm_ops.c
> index 7be4962a7bded..42bafb2e5e936 100644
> --- a/sound/virtio/virtio_pcm_ops.c
> +++ b/sound/virtio/virtio_pcm_ops.c

[ ... ]

> @@ -1612,8 +1647,13 @@ virtsnd_pcm_pb_pointer(struct snd_pcm_substream *s=
ubstream)
>  		return virtsnd_pcm_cached_pointer(runtime);
>  	}
> =20
> -	return snd_pcm_indirect_playback_pointer(substream,
> -		&vss->pcm_indirect, hw_ptr);
> +	vss->playback_pointer_active =3D true;
> +	position =3D snd_pcm_indirect_playback_pointer(substream,
> +						     &vss->pcm_indirect, hw_ptr);
> +	vss->playback_pointer_active =3D false;
> +	if (full_ring && position !=3D SNDRV_PCM_POS_XRUN)
> +		virtsnd_pcm_schedule_period_elapsed(vss);
> +	return position;
>  }

[Severity: Medium]
Can virtsnd_pcm_period_elapsed() permanently drop the wakeup for a deferred
full_ring period or final TX completion when buffer access is temporarily
blocked?

virtsnd_pcm_period_elapsed() returns without rescheduling while
snd_pcm_buffer_access_blocked(runtime) is true:

sound/virtio/virtio_pcm.c:virtsnd_pcm_period_elapsed() {
	...
	if (!runtime || snd_pcm_buffer_access_blocked(runtime))
		return;
	...
}

On a running or draining stream, a concurrent ioctl such as
SNDRV_PCM_IOCTL_HW_REFINE or a virtsnd_pcm_playback_reset() returning
-EBUSY temporarily acquires snd_pcm_buffer_access_lock(runtime) before
failing, and snd_pcm_buffer_access_unlock() does not notify the driver.  If
elapsed_period runs during that window when vss->msg_count has already
reached zero, no further TX interrupt will arrive to re-trigger it, leaving
the held-back period in vss->playback_pending_bytes stranded and stalling
poll() or drain.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-fix-virtio=
-snd-recovery-final-v35-0-01f61ec0cdbd@gmail.com?part=3D15
