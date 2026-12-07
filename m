Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612221;
	b=3TvSPDagowJ9YQwkm7+PKwu9bjWtBqL6svYJBmihYCx28fImQRcg0Fzplw4jnMB6qrLX
	 lgyRLkiA2HKBqM532z+MkSDziS8nUdVcVUG1VciTL5PgILdRUhbKiacXxwnOD9MTFoV4R
	 X1PD68MnvBiyPldSQoR86XkvHMKR+nFtt8cPJV18vxp0G6hBm6nN87LIOSktWdQ0vrs/5
	 SREsdx86tlvegWPH10VPbS/Dl+Hu9za2XRjAwT4OYpP7CsgvZgxKZ+cFAmsxSEe6ihxNk
	 +CaGGFyrOAoKk9UBahz4scN/1J1DmEfF7kAsAa588CTcCUvvEhaS2ky2k3RwNN8x+xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612221;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=nFs3XXL1fH7g5ldtZmzl1z/tK+5GvUcsHckl0qaPWDM=;
	b=B+ytkEMCCPltbQSasbaKZFUasVi1jkrtUVqMs8q8BjgBNx+qT/Odwt16M7X8BDM2ljcA
	 wTl9ldFiht4xSLC2toItQkeG/Ij/zV1wH2nOAT2+rc7q36wJMezJm9CRERdXw6beLXwHx
	 CuDb1oHGpIy2KR3bQO4NssAY5ztVYz8BTYkCSE1/x6I2BIDtNszyrc/jDI1/OzVAT4fQ8
	 zu2ALAZfHFV+a4mjbIZ43ZuwmcWKwLf8LhJsOA3CgwQGs49o6miAHF6gcA3o1iIQ1sZZF
	 BNg6F5neBI2ht/aL8H20T493KxfgYBKcG6vGInRASKuDtlwntfz/hOiW4LnFXRKH7Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=auiW31uv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60359606A31F;
	Mon,  7 Dec 2026 02:57:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=auiW31uv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E5981F00936;
	Mon,  7 Dec 2026 02:57:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796612220;
	bh=nFs3XXL1fH7g5ldtZmzl1z/tK+5GvUcsHckl0qaPWDM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=auiW31uvyfO3gbdhiopTEfUe+IWOzsqvYJDvPg8zVX4oBvoYv1nDzz2vtaueLuNZu
	 B+6TvtN0qnSKTNeRzRBIa/mzdVN5puyvpH+m8gK91VhWXtYZGrsOhf9ILNx1gTllPM
	 N5xStNdPYUQgWveuUmv9x5JnucjXpClzwKguoss4+8nCou2+L5LzfoNn5+2eGl9MI5
	 ywSL/oyao+WUAbUWQ6Wot3WUxGoy0JtSgl6p53JnIi+WfYZMFY3O+ZKwE5h0d3rYIG
	 ACwR6XZubDQvaahah1PFfIlMiV/QlM9SnbezOwYS33d7bBLiuazfkFZWVGt5rgCPHu
	 ohYWwtoBvnELw==
Message-ID: <sashiko-outbox-253149@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v34 09/16] ALSA: virtio: wait through signals for PCM
 teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>, linux-sound@vger.kernel.org
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261207-fix-virtio-snd-recovery-final-v34-9-819b5b30b259@gmail.com>
References: <20261207-fix-virtio-snd-recovery-final-v34-0-819b5b30b259@gmail.com>
 <20261207-fix-virtio-snd-recovery-final-v34-9-819b5b30b259@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 02:56:59 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: virtio: uninterruptible PCM waits lack timeout bound
  and remove reset
--

commit e2a34fbd4a1419359db481cede7eea5012a86282
Author: Joonho Lee <mynameisjune111@gmail.com>

ALSA: virtio: wait through signals for PCM teardown

This commit switches VIRTIO_SND_R_PCM_STOP and VIRTIO_SND_R_PCM_RELEASE
control waits to wait_for_completion_timeout() so pending signals do not
interrupt PCM teardown, and widens the timeout and return variables to match
the completion APIs.

> diff --git a/sound/virtio/virtio_ctl_msg.c b/sound/virtio/virtio_ctl_msg.c
> index 07df43f923f55..7de20c3da9c2e 100644
> --- a/sound/virtio/virtio_ctl_msg.c
> +++ b/sound/virtio/virtio_ctl_msg.c
> @@ -265,7 +265,7 @@ int virtsnd_ctl_msg_send(struct virtio_snd *snd, stru=
ct virtio_snd_msg *msg,
>  {
>  	struct virtio_device *vdev =3D snd->vdev;
>  	struct virtio_snd_queue *queue =3D virtsnd_control_queue(snd);
> -	unsigned int js =3D msecs_to_jiffies(virtsnd_msg_timeout_ms);
> +	unsigned long js =3D msecs_to_jiffies(virtsnd_msg_timeout_ms);
>  	struct virtio_snd_hdr *request =3D virtsnd_ctl_msg_request(msg);
>  	struct virtio_snd_hdr *response =3D virtsnd_ctl_msg_response(msg);
>  	unsigned int nouts =3D 0;

[ ... ]

> @@ -314,7 +314,20 @@ int virtsnd_ctl_msg_send(struct virtio_snd *snd, str=
uct virtio_snd_msg *msg,
>  		 */
>  		virtsnd_ctl_msg_unref(msg);
>  	} else if (!nowait) {
> -		rc =3D wait_for_completion_interruptible_timeout(&msg->notify, js);
> +		/*
> +		 * Teardown must observe completion even with a pending signal.
> +		 * Otherwise a subsequent open can retry RELEASE while the device
> +		 * is still processing the previous teardown request.
> +		 */
> +		switch (le32_to_cpu(request->code)) {
> +		case VIRTIO_SND_R_PCM_STOP:
> +		case VIRTIO_SND_R_PCM_RELEASE:
> +			rc =3D wait_for_completion_timeout(&msg->notify, js);
> +			break;
> +		default:
> +			rc =3D wait_for_completion_interruptible_timeout(&msg->notify, js);
> +			break;
> +		}

[Severity: Medium]
Can switching VIRTIO_SND_R_PCM_STOP and VIRTIO_SND_R_PCM_RELEASE to
wait_for_completion_timeout() leave tasks stuck in unkillable D-state and
block device removal on an unresponsive backend?

virtsnd_msg_timeout_ms is a writable u32 module parameter with no upper
bound.  With js widened to unsigned long, any value >=3D 0x80000000 causes
__msecs_to_jiffies() to return MAX_JIFFY_OFFSET, turning this wait into an
effectively infinite unkillable sleep that SIGKILL can no longer interrupt.

In addition, device reset does not wake these waiters during removal because
virtsnd_remove() calls snd_card_free() first:

sound/virtio/virtio_card.c:virtsnd_remove() {
	...
	if (snd->card)
		snd_card_free(snd->card);

	virtsnd_ctl_msg_cancel_all(snd);

	virtsnd_reset_vqs(snd);
	virtsnd_ctl_msg_cleanup(snd);
	...
}

snd_card_free() -> snd_pcm_dev_disconnect() holds the global ALSA
register_mutex and pcm->open_mutex while stopping running substreams, then
waits for open file descriptors to close.

A waiter blocked in an uninterruptible stop or release therefore prevents
virtsnd_remove() from reaching virtsnd_ctl_msg_cancel_all() and
virtsnd_reset_vqs(), wedging removal and global ALSA PCM operations until
the timeout expires (or permanently when msg_timeout_ms >=3D 0x80000000).

Similarly, during suspend freeze_processes() tries to freeze userspace tasks
with fake_signal_wake_up() before virtsnd_freeze() can run, so a task in
wait_for_completion_timeout() fails suspend with -EBUSY if msg_timeout_ms
exceeds freeze_timeout_msecs.

Bounding virtsnd_msg_timeout_ms in a custom module_param setter and
cancelling or resetting control waits before snd_card_free() would avoid
both the unbounded D-state hang and the removal stall.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-fix-virtio=
-snd-recovery-final-v34-0-819b5b30b259@gmail.com?part=3D9
