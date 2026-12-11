Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995807;
	b=muxSqbVLPe9z40KvOcsImdRQwT7l57KiYbsuWPvwy1ph7AGzwzZ+X0dAuDbvLONqnfJa
	 l17NE7DFgQcwnkF4tRrH3UN4s4sxEeqHYKXqikaz1r28U1ce0Eu1ljoEZO8yiZHJQQOoN
	 Ky/T/QROYD1By/L+03TTXtECNOzHNcoiE4p4e7Ajljy4HQsiIyHj6NoRYkBn33o4Mp7mO
	 Rpg0vBel4Mnkwf/uZRXom3dmjJaxSLIetD1798N9l8R90a65aDynk6diUEEZBTmzZ4WWY
	 8OXv3nB4BptjDsSk3e/y8+gsXf5Fr+2CGUBQYON+o+QwLhjyUfwwk47SWTZ/n2yka/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995807;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oHdvVLmJJjYkkAnc4ds6YnRpOH1YHu60IyldsD6oouA=;
	b=SrBX7Dj9m0O/Ec7o4YDFyC3ydSN0CDE6pyHSTENjcjXFJwbRYOh0vsaKzBpbjgw741Ty
	 Fng9WbcVJFOUk8nszEo/8mZymrI6TGlomVxDpgC+mTtbprlP27wrKFQx/C4n2/9MvUuTC
	 v91D2GdW8+9ISdkDB8kDaUDyPtm7UZeModU8p8FoG8JcfSpj+sXaBlaY0WnxcXCa/kZZ/
	 hxCyisWDg/EopCA5okyVMyavZ6z1LCBCGs/mdDTZnKkbr+OLr4vmpz3OAECELhRrS5YeG
	 QZCM+PzlQS3rprvt83UOQbJG/aNJtAn/zVpLH3Cxvlh0iED39C1CyBZ7Ea0oko/4bNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yg2Viu1i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0855606A327;
	Fri, 11 Dec 2026 13:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yg2Viu1i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25B1F1F0092B;
	Fri, 11 Dec 2026 13:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796995807;
	bh=oHdvVLmJJjYkkAnc4ds6YnRpOH1YHu60IyldsD6oouA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Yg2Viu1iiivyN6pBvl0V67M3QbEjJpsmoLL6SxdktbF6Sh1a7ouqjILGV57cnImp6
	 MKujIV4RNo1azJx82srRfTD1JqT4x60/nC2Otxtg6Mp1lUbjO0IXsDX9czyUQtkS/l
	 GLBP2oMKFzgbdxNYegR28Fp5D1sOZ7K3MmzLrbSz44yU0XPG+Cqlfm8GsmGtm1leGA
	 yZAdHE3u+6/XQs4BrSu9VsrCfrutZeN8F+C7YR9kVj/dDSuqCluu+1m6YeFvCI7z/2
	 XYeorYgq+yzWiN+mCfwVO7oo8ETnSruY0bxQInLePilb/GG9emlGtoP7RERuc1N3Ec
	 DI+//1tFhf8+w==
Message-ID: <sashiko-outbox-263513@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/11] ALSA: virtio: Synchronise message allocation and
 freeing with ack callbacks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, virtualization@lists.linux.dev, linux-sound@vger.kernel.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261211130835.3757133-9-lee@kernel.org>
References: <20261211130835.3757133-1-lee@kernel.org>
 <20261211130835.3757133-9-lee@kernel.org>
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
Date: Fri, 11 Dec 2026 13:30:06 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ALSA: virtio: virtsnd_pcm_msg_free() races with
  virtsnd_pcm_pb_pointer()
- [Low] ALSA: virtio: virtsnd_pcm_msg_alloc() mixes goto unwinding with
  scoped_guard()
--

commit ec7ba99034d576a9e6f03ae0c2051994d4dcb8be
Author: Lee Jones <lee@kernel.org>

ALSA: virtio: Synchronise message allocation and freeing with ack callbacks

This commit populates the message array locally before publishing vss->msgs
under vss->lock in virtsnd_pcm_msg_alloc(), detaches vss->msgs and zeroes
vss->pcm_indirect under vss->lock in virtsnd_pcm_msg_free(), and guards the
ack callbacks against NULL vss->msgs or inactive stream states.

> diff --git a/sound/virtio/virtio_pcm_msg.c b/sound/virtio/virtio_pcm_msg.c
> index 0d19a3eada2d5..8355d3b870ef3 100644
> --- a/sound/virtio/virtio_pcm_msg.c
> +++ b/sound/virtio/virtio_pcm_msg.c

[ ... ]

> @@ -148,7 +147,7 @@ int virtsnd_pcm_msg_alloc(struct virtio_pcm_substream=
 *vss,
> =20
>  		msg =3D kzalloc_flex(*msg, sgs, sg_num + 2);
>  		if (!msg)
> -			return -ENOMEM;
> +			goto err;
> =20
>  		msg->substream =3D vss;
>  		sg_init_one(&msg->sgs[PCM_MSG_SG_XFER], &msg->xfer,
> @@ -158,10 +157,22 @@ int virtsnd_pcm_msg_alloc(struct virtio_pcm_substre=
am *vss,
>  		virtsnd_pcm_sg_from(&msg->sgs[PCM_MSG_SG_DATA], sg_num, data,
>  				    period_bytes);
> =20
> -		vss->msgs[i] =3D msg;
> +		msgs[i] =3D msg;
> +	}
> +
> +	scoped_guard(spinlock_irqsave, &vss->lock) {
> +		vss->msgs =3D msgs;
> +		vss->nmsgs =3D periods;
>  	}
> =20
>  	return 0;
> +
> +err:
> +	for (unsigned int j =3D 0; j < i; ++j)
> +		kfree(msgs[j]);
> +	kfree(msgs);
> +
> +	return -ENOMEM;
>  }

[Severity: Low]
This isn't a runtime bug, but virtsnd_pcm_msg_alloc() newly mixes goto
error unwinding with scoped_guard().  Since err has only a single jump
site inside the if (!msg) branch, freeing msgs[0..i-1] and msgs inline
before returning -ENOMEM avoids mixing cleanup styles.

[ ... ]

> @@ -172,14 +183,22 @@ int virtsnd_pcm_msg_alloc(struct virtio_pcm_substre=
am *vss,
>   */
>  void virtsnd_pcm_msg_free(struct virtio_pcm_substream *vss)
>  {
> -	unsigned int i;
> -
> -	for (i =3D 0; vss->msgs && i < vss->nmsgs; ++i)
> -		kfree(vss->msgs[i]);
> -	kfree(vss->msgs);
> +	struct virtio_pcm_msg **msgs;
> +	unsigned int nmsgs;
> +
> +	scoped_guard(spinlock_irqsave, &vss->lock) {
> +		msgs =3D vss->msgs;
> +		nmsgs =3D vss->nmsgs;
> +		vss->msgs =3D NULL;
> +		vss->nmsgs =3D 0;
> +		memset(&vss->pcm_indirect, 0, sizeof(vss->pcm_indirect));
> +	}

[Severity: Medium]
Can this memset(&vss->pcm_indirect, 0, ...) race with
virtsnd_pcm_pb_pointer()?

virtsnd_pcm_msg_free() zeroes vss->pcm_indirect under vss->lock without
holding pcm_stream_lock.  virtsnd_pcm_pb_pointer() only holds vss->lock
while reading vss->hw_ptr and releases it before calling
snd_pcm_indirect_playback_pointer() on &vss->pcm_indirect.

On a non-empty SNDRV_PCM_STATE_PREPARED playback stream, snd_pcm_drain()
does not check runtime->buffer_accessing < 0 in snd_pcm_pre_drain_init()
and can transition the stream to SNDRV_PCM_STATE_DRAINING while
snd_pcm_hw_free() (or snd_pcm_hw_params()) is running:

CPU0                                  CPU1
snd_pcm_hw_free()
  snd_pcm_buffer_access_lock()
  pcm_stream_lock_irq()
  /* state =3D=3D PREPARED */
  pcm_stream_unlock_irq()
                                      snd_pcm_drain()
                                        snd_pcm_do_drain_init()
                                          /* state -> DRAINING */
                                      snd_pcm_status64()
                                        ...
                                        virtsnd_pcm_pb_pointer()
                                          lock(&vss->lock)
                                          hw_ptr =3D vss->hw_ptr
                                          unlock(&vss->lock)
  virtsnd_pcm_msg_free()
    lock(&vss->lock)
    memset(&vss->pcm_indirect, ...)
                                          snd_pcm_indirect_playback_pointer=
()
                                            <-- data race on vss->pcm_indir=
ect

Zeroing hw_buffer_size and sw_buffer_size mid-update breaks wrap-around
calculations in snd_pcm_indirect_playback_pointer(), and it can write
stale non-zero hw_io, hw_ready, and sw_io values back after
virtsnd_pcm_msg_free() cleared the struct.

virtsnd_pcm_pb_pointer() cannot simply hold vss->lock across
snd_pcm_indirect_playback_pointer() because it calls virtsnd_pcm_pb_ack(),
which takes queue->lock before vss->lock.  Rejecting
SNDRV_PCM_STATE_PREPARED in snd_pcm_pre_drain_init() when
runtime->buffer_accessing < 0 (matching snd_pcm_pre_start()) would prevent
starting the stream during hw_free or hw_params.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211130835.3757=
133-1-lee@kernel.org?part=3D8
