Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797817181;
	b=y3zmZS6aQ25W88cKXbzQZKN6J0PiaqrE6ui1Evh7odsq859xzEG9TcxnkPn210YgvdRq
	 muCY/qI9LCHEza30jYqglYIiwOD6kEHo2AIUwlS5IFUA+3VX54yyqDL1eFkkruLKXivU1
	 uouZLLzol1s7P4CKbD6OYi0z4vrQ6SdjSgHVnXnYkNenBdeRfu8Q1HkneSSq2xcA+vg/G
	 BCTjVheMh4P/r+r+ovDJ8oT1/GNHmLWdZ4uXcSfmRZwzoaqOwaByZHpQxz8vwyl1jSaat
	 /HDwJtc/F8dh81wWBaR4+FFqqkZd1eyT1jIvtd1G5+ib3M7Jc73hi+ETlTfXHLJvPIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797817181;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NTPOzUibKp2vu9JPPgaHDa9J4bLivcHdsNCpE0FlcjQ=;
	b=Y1N0BishiW3gKUPKYck2GncxVcJD7cIi5UPgLiO9vV0z/Hvb2Fhnb7Lh9mOMq8wkUFE7
	 7l66vr+vjz0ZryY1KVJ4KY1nuXuK8XS55o8lGBf5n3bonKOuDZiW4WcTejZ5bhA4xhAxX
	 1dV95jdpJHClPJl2081VW++cbk68X4iTMuEagcE9ujrgXfbO+LYjWfoyCS08y9tjfMUkL
	 FSPDSO+H3vhMTN787QDqe8sFvtzNRopryj+PnOhEaX7xe/MWEWL0a7r2dAtHtPY3Z72Oq
	 RQWjFouht1JsQpuZLqdyayHFfr0EeRVhFdEd1SQKGVFlqALui2iG/AK+DUc6Msxqz+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kS4pu4ZZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72901606A31A;
	Mon, 21 Dec 2026 01:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kS4pu4ZZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C99381F000D9;
	Mon, 21 Dec 2026 01:39:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797817181;
	bh=NTPOzUibKp2vu9JPPgaHDa9J4bLivcHdsNCpE0FlcjQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kS4pu4ZZRohRqF2q5MnJGERefW68T7wrCthzQc4KvcPpeDAEZMI3+TcRbWff/hUZ9
	 cXwgmvqggyFBXQW3X5Dbp+Vev/G8L2M2ux2ELfhCUCF9gk2jcb1cojvkYN1Zh/3cSS
	 eNtbp/7aX9ghhU44+a1udXg6x37co74XEKoyP8iOr9SgeMQBwLRp3ije4OS8lSvS10
	 cHIb8eNcfTqBx6FsqrFulIE3WfjPwnkLfWeAjREc+TkAkckHko+ZNzyDU2ioT1I8sl
	 VgZiyYMeqXm8hOdI+NKKhAQDn0jf84KwfbRrq0AaKaBhN4WSeY3vnR7SNGLahzfPj+
	 zdyN/SYwq8PGQ==
Message-ID: <sashiko-outbox-280836@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v36 10/16] ALSA: virtio: retain queued messages through
 device reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>
Cc: linux-sound@vger.kernel.org, virtualization@lists.linux.dev, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261221-fix-virtio-snd-recovery-final-v36-10-7d78a4654466@gmail.com>
References: <20261221-fix-virtio-snd-recovery-final-v36-0-7d78a4654466@gmail.com>
 <20261221-fix-virtio-snd-recovery-final-v36-10-7d78a4654466@gmail.com>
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
Date: Mon, 21 Dec 2026 01:39:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ALSA: virtio: queue-wide bidirectional DMA on RX adds capture
  cache writeback
--

commit 6419b471fa0ce852cdf0becbd849ef24ecebbe07
Author: Joonho Lee <mynameisjune111@gmail.com>

ALSA: virtio: retain queued messages through device reset

This commit quiesces the virtqueues and detaches outstanding descriptors
during device reset before deleting virtqueues and freeing queued messages,
and enables bidirectional input mapping on the RX and TX virtqueues.

> diff --git a/sound/virtio/virtio_card.c b/sound/virtio/virtio_card.c
> index 8932d327e7fa0..899edd20057c8 100644
> --- a/sound/virtio/virtio_card.c
> +++ b/sound/virtio/virtio_card.c

[ ... ]

> @@ -129,8 +139,11 @@ static int virtsnd_find_vqs(struct virtio_snd *snd)
>  		return rc;
>  	}
> =20
> +	virtqueue_set_inbuf_bidirectional(vqs[VIRTIO_SND_VQ_RX]);
> +	virtqueue_set_inbuf_bidirectional(vqs[VIRTIO_SND_VQ_TX]);

[Severity: Low]
Does enabling queue-wide bidirectional mapping on VIRTIO_SND_VQ_RX add
unnecessary cache writebacks for PCM capture buffers on non-coherent DMA
platforms?

In virtsnd_pcm_msg_send(), capture submissions pass both PCM_MSG_SG_DATA
(the multi-page capture period buffer) and PCM_MSG_SG_STATUS (the 8-byte
status trailer) as device-writable input scatterlists, while only
msg->status is written by the CPU before submission.

With virtqueue_set_inbuf_bidirectional(), every RX input buffer uses
DMA_BIDIRECTIONAL when VIRTIO_F_ACCESS_PLATFORM is enabled.  On non-coherent
DMA platforms (such as ARMv7, PowerPC, MIPS, and RISC-V), this turns
PCM_MSG_SG_DATA invalidate-only syncs into cache writebacks on every period.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-fix-virtio=
-snd-recovery-final-v36-0-7d78a4654466@gmail.com?part=3D10
