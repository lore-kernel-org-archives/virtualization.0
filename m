Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614021;
	b=ywv4mYVfLHoiNoAS3blhfOAuD+TOidYNne3ufMkQxFe8DwKfqxKT1RP9yDgyoTR95BzQ
	 HP7zsFw2C+GzN4F7+rrfmtCXog9gmAkBjf8cKX0+2gS2WCETJeGCTEph44U4xb1iNifdn
	 e5TBkgORnwH/ph964oPLDc68lEFJRXwEly4SyOA95qTKEvNur+0+ZVrjY+Oa/2eN6cxZm
	 sCYy2fpuOTIpLXWadJyYT+Sq3XdZip5dA9NMD/WrL/lxTgoDkel01YidsNBLJBv0QU6MU
	 pRJKC0DfTYvrfrX5OcvnfX7VG4jQE9WoSWYozZxLG7J28TcMaoE+yoB8Wxe2pL/xDjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614021;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=byzGCmULDGqv6eQkt1lXCNNBwc9d0cdKj2sQtZeTDgo=;
	b=sFPPy5f85yQkywqQUU1MTaNxnB9Ct0sU3NlabXDmub3lakxtREjjagKOFmfgpGIqxfcZ
	 6TXzmlgzKTllyYFQR1d/tBaLWPr1N1d3Ua1UqBlSy6+fsp8EVwcY2njnVmkPg+P13WPqS
	 H7yCaTIzXmxlsJgT3ewWFiK6uXDpVB2XrgwX3qpDJRuYUM8mT8toxXVuDVFaee14+0+Xp
	 2k4AUehLAEnGpqV4eKbLoiX2OeikVKMTt9hJxRG8YuCu23vCE8s+Xsn2INJ0/FefMpUDL
	 KRyUlDqHzh7YBf35pavpK/H3DolcXLHgXzIkxdsi9UVOGljn1VT8aaE3qH9nqmvnHUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CeaBDVXV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B4B606A322;
	Mon,  7 Dec 2026 03:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CeaBDVXV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 224961F0093B;
	Mon,  7 Dec 2026 03:27:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796614021;
	bh=byzGCmULDGqv6eQkt1lXCNNBwc9d0cdKj2sQtZeTDgo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CeaBDVXVXNlFXlRaNSlRyUMFeO18stl1mEitEPnIvt21gBPRxkGnLEnD6FDEXULGX
	 UyQl1JfTDdw9FDvIrq+Q9maRegu3Tjw/KNKnWscdFsl6b1bkYbg0QCa6RACdam7xLm
	 ++IdRnVvLBfrdMcef+x/Qzoj+Mx+tYiDh1SAPdUHE7wZy2NBTWkxtH4AgKyXeKBfoJ
	 N0X1KdPuzUBBoh68iozW7garjDxx9brHcI8a5y6J32StmtzZ4E5Yb/9E/SyR7VywZ7
	 YZ6i4rUE1/ESYbGy8PVqiqV1zdLGThqIkujn8w6AqdhTxkNRXN2QNXRuCeKUM+J6fI
	 S19L7Myb1tO8A==
Message-ID: <sashiko-outbox-253211@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v34 15/16] ALSA: virtio: preserve playback progress
 across pause and buffer access
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>, linux-sound@vger.kernel.org
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261207-fix-virtio-snd-recovery-final-v34-15-819b5b30b259@gmail.com>
References: <20261207-fix-virtio-snd-recovery-final-v34-0-819b5b30b259@gmail.com>
 <20261207-fix-virtio-snd-recovery-final-v34-15-819b5b30b259@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 03:27:00 +0000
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
- [High] ALSA: virtio: hw_queue_size cap breaks 2-period TX
  double-buffering
- [Medium] ALSA: virtio: virtsnd_pcm_period_elapsed() drops playback
  timer and SIGIO
- [Medium] ALSA: virtio: PAUSE_RELEASE starts device before refilling
  playback TX
- [Low] ALSA: virtio: playback lacks periods >=3D 2 guard for
  hw_queue_size
--

commit 27d46cf3c1282544712c930abed773bb56307bca
Author: Joonho Lee <mynameisjune111@gmail.com>

ALSA: virtio: preserve playback progress across pause and buffer access

This commit caches playback latency in stream state, lets pointer-context
ACKs refill committed playback data while buffer access is closed, caps
playback hw_queue_size to buffer_bytes - period_bytes, and checks for
pending playback progress in the period worker and trigger paths.

> diff --git a/sound/virtio/virtio_pcm.c b/sound/virtio/virtio_pcm.c
> index 5240e0a1c9ae6..03a5736fa8b2e 100644
> --- a/sound/virtio/virtio_pcm.c
> +++ b/sound/virtio/virtio_pcm.c
> @@ -338,6 +338,9 @@ static void virtsnd_pcm_period_elapsed(struct work_st=
ruct *work)
>  	}
> =20
>  	if (vss->direction !=3D SNDRV_PCM_STREAM_CAPTURE) {
> +		/* Ignore stale work after RESET rebases the playback cursors. */
> +		if (!virtsnd_pcm_playback_progress_pending(vss))
> +			return;
>  		snd_pcm_period_elapsed_under_stream_lock(substream);
>  		return;
>  	}

[Severity: Medium]
Can virtsnd_pcm_period_elapsed() drop ALSA PCM timer ticks and SIGIO
notifications for playback?

virtsnd_pcm_playback_progress_pending() only checks vss->xfer_xrun and
vss->hw_ptr !=3D vss->pcm_indirect.hw_io.  If a userspace write() queries
the pointer before the deferred worker runs, the non-interrupt update
advances hw_io without delivering timer or fasync notifications:

CPU0 (TX IRQ / kworker)           CPU1 (write())
virtsnd_pcm_msg_complete()
  vss->hw_ptr +=3D completed_bytes
  schedule_work(elapsed_period)
                                  __snd_pcm_lib_xfer()
                                    snd_pcm_update_hw_ptr()
                                      virtsnd_pcm_pb_pointer()
                                        pcm_indirect.hw_io =3D hw_ptr
virtsnd_pcm_period_elapsed()
  virtsnd_pcm_playback_progress_pending() -> false
  return;  <-- skips timer tick and SIGIO

Previously snd_pcm_period_elapsed_under_stream_lock() still ran and
delivered snd_timer_interrupt() and snd_kill_fasync().  Tracking pending
period notifications separately from hw_io, like capture_notified_periods,
would avoid dropping them while still filtering stale work after reset.

[ ... ]

> diff --git a/sound/virtio/virtio_pcm_ops.c b/sound/virtio/virtio_pcm_ops.c
> index f8a1af5a59f7e..bc36c9717b1b8 100644
> --- a/sound/virtio/virtio_pcm_ops.c
> +++ b/sound/virtio/virtio_pcm_ops.c
> @@ -770,6 +770,13 @@ static int virtsnd_pcm_prepare_locked(struct snd_pcm=
_substream *substream)
>  		memset(&vss->pcm_indirect, 0, sizeof(vss->pcm_indirect));
>  		vss->pcm_indirect.sw_buffer_size =3D vss->buffer_bytes;
>  		vss->pcm_indirect.hw_buffer_size =3D vss->buffer_bytes;
> +		if (vss->direction =3D=3D SNDRV_PCM_STREAM_PLAYBACK) {
> +			/* Keep unobserved completions below one physical ring. */
> +			vss->pcm_indirect.hw_queue_size =3D vss->buffer_bytes -
> +				snd_pcm_lib_period_bytes(substream);
> +			vss->playback_latency_bytes =3D 0;
> +			substream->runtime->delay =3D 0;
> +		}
>  		if (vss->direction =3D=3D SNDRV_PCM_STREAM_CAPTURE) {
>  			vss->capture_boundary =3D substream->runtime->boundary;
>  			rc =3D virtsnd_pcm_capture_refresh_mode_locked(vss,

[Severity: High]
Does capping hw_queue_size to buffer_bytes - period_bytes break
double-buffering on two-period playback streams?

virtsnd_pcm_build_hw() still advertises pcm_periods_min (default 2), so
a two-period ring gets hw_queue_size =3D=3D period_bytes and
snd_pcm_indirect_playback_transfer_appl_ptr() keeps at most one TX
message in flight while holding the second period in sw_ready.

Each time that single period completes, the host TX virtqueue drains to
zero across the IRQ, elapsed_period workqueue scheduling, sleeping
pcm_stream_lock acquisition, and refill path, causing host underruns or
spurious XRUNs.

Tracking monotonic completed playback bytes (like capture's
capture_copied_total) would disambiguate full-ring wraps without
sacrificing a period of TX queue depth.

[Severity: Low]
Is playback guarded against periods =3D=3D 1 when computing hw_queue_size?

pcm_periods_min is a writable 0644 module parameter, so root can change
it to 0 or 1 between virtsnd_pcm_validate() and virtsnd_pcm_build_hw().
Unlike capture, which rejects periods < 2 in virtsnd_pcm_msg_alloc(),
playback has no such check.

With periods =3D=3D 1, hw_queue_size becomes 0, which pcm-indirect treats as
hw_buffer_size.  A full-ring completion then wraps vss->hw_ptr back to
pcm_indirect.hw_io, causing virtsnd_pcm_period_elapsed() to skip the
notification and stall playback.

[ ... ]

> @@ -1204,7 +1212,8 @@ static int virtsnd_pcm_trigger_inner(struct snd_pcm=
_substream *substream,
>  				return -ECANCELED;
>  			vss->device_running =3D true;
>  		}
> -		if (!rc && (vss->direction =3D=3D SNDRV_PCM_STREAM_CAPTURE))
> +		if (!rc && (vss->direction =3D=3D SNDRV_PCM_STREAM_CAPTURE ||
> +			    virtsnd_pcm_playback_progress_pending(vss)))
>  			virtsnd_pcm_schedule_period_elapsed(vss);
>  		return rc;
>  	case SNDRV_PCM_TRIGGER_SUSPEND:

[Severity: Medium]
Will SNDRV_PCM_TRIGGER_PAUSE_RELEASE start the device while the playback
TX virtqueue is empty?

If in-flight TX messages complete while paused, vss->msg_count drops to
zero with committed audio still in pcm_indirect.sw_ready.  Unlike capture,
virtsnd_pcm_start_queue() submits no playback TX buffers, so
VIRTIO_SND_R_PCM_START is sent before the deferred worker refills TX.

A strict or real-time backend can immediately underrun or report a
spurious XRUN on resume before the worker runs.  Refilling committed
playback buffers before sending VIRTIO_SND_R_PCM_START would avoid
starting with an empty TX queue.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-fix-virtio=
-snd-recovery-final-v34-0-819b5b30b259@gmail.com?part=3D15
