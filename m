Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084266;
	b=Y1BLamLLHzQwkMIxD8K9S4dI8GLTfUVinAYT+y4shj3dB1HOJ30JL9z+2ykO6ujeDLI8
	 thNo6i7J0NYRznp0CYr2HkpJurBdzk72kHGR3Z7oFn5pd+m3U97KFIe3Bc2eQRxdNk4w3
	 hdhWG+RNpXB41vAYvUijCsRAIgyr8m0FjfsHZh7KbRFzVbVtQKG1gqW4hwc44luvTImcD
	 KgQHhFFHore484OpFZq2WASSxm08LtGXYpm0piRO9uiEjQjk0RCNbmU98yHfGEdzrfmPS
	 VIRLKLPjTLC8RJseNq3NFXAdotjz4biBS/8lvyytR8G3qX18VjlNup9r+6v16GOc+lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084266;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kOIxH9AUvz7D1X61FHOPMSEq9WpOIMjWWUcfVfj/4pM=;
	b=kGzlhUjWwnEpZm1Y0HlNbN6kP4QNdAM8W5uW+MwA1VvLthX8+uLirGxMHL9RwQI0QKbF
	 9hwsp1KYT6bbDx9H8OK3yWXbeOvvwWpfsTNtAHxOAMrzsjnszJxKMGW/44cAIwv4CksgN
	 U2Wz3Cjsunfs6JoIl7hK6ZzhsF/y4zhwPFbHPfzGZaxWLDjO9CfadQ+uryATo/PEnOiDD
	 lg/N4d5T5DQlQCnoijBXhWiy0zp8QxsE0lVgdmG3aYF3ncPVzyKcFoy7nj6CTofE95U57
	 IjDaeuRMYnZCPWzhd7KAUNv7JVQ5Q9NAWki4ZC7zb1ErptYQ7SOuiS3SSm8z3skukFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MD7gf+7q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56664606A31A;
	Sat, 12 Dec 2026 14:04:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MD7gf+7q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8DBC1F01564;
	Sat, 12 Dec 2026 14:04:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797084265;
	bh=kOIxH9AUvz7D1X61FHOPMSEq9WpOIMjWWUcfVfj/4pM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MD7gf+7qXMlzxJspyPwS/IwXGVnXc1CyHjVb2lq614wwBzxY3Gm3Xc6vSZT5NfFXK
	 3NWX1Elmv8eBHqiVQWbIer5aK0TZH1sYO3n8t/p7ujeAZzfBZU0PHBsHfRKoH/op3l
	 DvcG0OXArFPCgCEYYH1GFZWTOgU6xe60jDWAOiK6mCedQyD370N/+1aFA1u5ToQCFf
	 KuKYpJqffnuDKT0dD0BczY3wdbeWfhXyucw6AJqPd93lpnBQkY2ev2c6KHTjwanGwX
	 qJ4e4j36BRJftXs2fslek3i2XwOkUdjtpyTJWj+etVPgzxEUjz8JI1Xz151i5UQl8d
	 s+7woeC9wAa6w==
Message-ID: <sashiko-outbox-265628@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v35 04/16] ALSA: virtio: propagate playback send
 failures through ACK
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>, linux-sound@vger.kernel.org
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261212-fix-virtio-snd-recovery-final-v35-4-01f61ec0cdbd@gmail.com>
References: <20261212-fix-virtio-snd-recovery-final-v35-0-01f61ec0cdbd@gmail.com>
 <20261212-fix-virtio-snd-recovery-final-v35-4-01f61ec0cdbd@gmail.com>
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
Date: Sat, 12 Dec 2026 14:04:25 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] ALSA: virtio: commit message contradicts virtsnd_pcm_reset() and
  pcm_lib.c
- [Low] ALSA: virtio: commit message contradicts virtsnd_pcm_reset()
  implementation
- [Low] ALSA: virtio: undisclosed ALSA core change in
  pcm_lib_apply_appl_ptr()
--

commit 8b3c259c29a1d9b548db8f0d60443afb29074975
Author: Joonho Lee <mynameisjune111@gmail.com>

ALSA: virtio: propagate playback send failures through ACK

This commit propagates virtio-snd playback submission failures through the
ack callback, gates ack admission around prepare and teardown, adds a reset
callback, and guards __snd_pcm_xrun() in pcm_lib_apply_appl_ptr().

> Register the playback RESET callback and close ACK admission during
> exclusive PCM buffer operations. The callback rebases indirect
> state under the stream lock.

[Severity: Low]
Does the commit message match what this patch actually implements?

virtsnd_pcm_reset() only calls snd_pcm_lib_reset(substream); it does not
acquire any lock or rebase vss->pcm_indirect (the indirect-state rebase is
only added later in this series).  In addition, virtsnd_pcm_reset() is
registered for both playback and capture in virtsnd_pcm_ops[], not only
playback, and the sound/core/pcm_lib.c change to pcm_lib_apply_appl_ptr()
is not mentioned in the commit message.

> diff --git a/sound/core/pcm_lib.c b/sound/core/pcm_lib.c
> index ef7649b022af1..95e5e7661f4a0 100644
> --- a/sound/core/pcm_lib.c
> +++ b/sound/core/pcm_lib.c
> @@ -2317,7 +2317,7 @@ int pcm_lib_apply_appl_ptr(struct snd_pcm_substream=
 *substream,
>  		ret =3D substream->ops->ack(substream);
>  		if (ret < 0) {
>  			runtime->control->appl_ptr =3D old_appl_ptr;
> -			if (ret =3D=3D -EPIPE)
> +			if (ret =3D=3D -EPIPE && runtime->state !=3D SNDRV_PCM_STATE_XRUN)
>  				__snd_pcm_xrun(substream);
>  			return ret;
>  		}

[Severity: Low]
Should this core ALSA change be split into its own ALSA: pcm patch or
explained in the commit message?

Suppressing __snd_pcm_xrun() when runtime->state is already
SNDRV_PCM_STATE_XRUN affects all drivers that implement ops->ack, yet it
is not mentioned in the subject or changelog.  In this patch,
virtsnd_pcm_ack_state() returns -EBADFD in SNDRV_PCM_STATE_XRUN rather than
-EPIPE, so virtio-snd does not even exercise this guard until commit
"ALSA: virtio: use request-owned capture and serialize recovery".

> diff --git a/sound/virtio/virtio_pcm_ops.c b/sound/virtio/virtio_pcm_ops.c
> index a4b944a8a4848..83dd7ca780f6f 100644
> --- a/sound/virtio/virtio_pcm_ops.c
> +++ b/sound/virtio/virtio_pcm_ops.c

[ ... ]

> +static int virtsnd_pcm_reset(struct snd_pcm_substream *substream)
> +{
> +	return snd_pcm_lib_reset(substream);
>  }
> =20
>  /* PCM substream operators map. */
> @@ -525,6 +691,7 @@ const struct snd_pcm_ops virtsnd_pcm_ops[] =3D {
>  		.hw_params =3D virtsnd_pcm_hw_params,
>  		.hw_free =3D virtsnd_pcm_hw_free,
>  		.prepare =3D virtsnd_pcm_prepare,
> +		.reset =3D virtsnd_pcm_reset,
>  		.trigger =3D virtsnd_pcm_trigger,
>  		.sync_stop =3D virtsnd_pcm_sync_stop,
>  		.pointer =3D virtsnd_pcm_pb_pointer,
> @@ -537,6 +704,7 @@ const struct snd_pcm_ops virtsnd_pcm_ops[] =3D {
>  		.hw_params =3D virtsnd_pcm_hw_params,
>  		.hw_free =3D virtsnd_pcm_hw_free,
>  		.prepare =3D virtsnd_pcm_prepare,
> +		.reset =3D virtsnd_pcm_reset,
>  		.trigger =3D virtsnd_pcm_trigger,
>  		.sync_stop =3D virtsnd_pcm_sync_stop,
>  		.pointer =3D virtsnd_pcm_cp_pointer,

[Severity: Low]
Should virtsnd_pcm_reset() rebase vss->pcm_indirect here, or should the
commit message be updated to match this passthrough implementation?

As written, virtsnd_pcm_reset() delegates directly to snd_pcm_lib_reset()
without locking vss->lock or rebasing vss->pcm_indirect, and it is wired up
for both playback and capture.  The indirect-state rebasing and running
reset handling are only added later in commit "ALSA: virtio: use
request-owned capture and serialize recovery" and commit "ALSA: virtio:
preserve playback progress across pause and buffer access", so this commit
leaves a misleading changelog entry in git history.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-fix-virtio=
-snd-recovery-final-v35-0-01f61ec0cdbd@gmail.com?part=3D4
