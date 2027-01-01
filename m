Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798820767;
	b=zoXrOoqw1SuhHgD8wkIu8wKrxMEomE+duRnnACDOtxKGig0inad1souTFpRyNFnNQOFT
	 lGad7oZ3M4UQn8XD7oG2fidEt1NXDl9Pw9kFt/SbcEYRR1LZRLY+vnOJ4HsvTXZY4n8y/
	 hHMiKnbnUY0IVbj5Ce2s4+3u0+tM2t49YEZnJDpa+XgaceJuwZtDHMz3JItsNhCqB+jQM
	 N8P8MFhHNL/kJh0i4JVUL8IEiTrDJQ99nJO92nXXELon7gAb9ueiQsk0iAsL8OAxOJPEA
	 luUh7cMTXCkw4RDGV4u6dHv385zt6D+7buBeFA/D/NwmQrBmuKxF6yYolLNTom03ZFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798820767;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1Da8bxAD6aOqazjV24HnRLUhTXdZwyq7dRcVAX5rQzM=;
	b=bUPQR/1wACzjBjBZ97LOMPKrfhcG8p1V6vJXqLw34jr7ya9ognm0TozPMaAukP/lY8Dc
	 2lK3kI2RcO57xwRCNw61r6TViNEvtwP8Y+a/DhadsA3Y9FhVMcdH4Ko0bYxBVJNf4RQJO
	 jJxZuGy5mKi+1z9iJrOqU+98HdwMKMmWOLKe5LCz7GdXa1S2pttLOxOFDwSBIA8PL52EI
	 j4XgCZuOSDYwFKGyIfeM6nncaThicvvWGa2NPrnTDZ0k8KJz5ZqkxW8tMTJ7iMJAyLuxP
	 d887x+tazoSSA/GQ7jjYYQOzZ7JlNitxEeUdkTvXvURTe9zT709nTnipMAZynXxrCmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9mCtEyF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D002606A31F
	for <virtualization@lists.linux.dev>; Fri,  1 Jan 2027 16:26:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9mCtEyF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 139BB1F000D2;
	Fri,  1 Jan 2027 16:26:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798820767;
	bh=1Da8bxAD6aOqazjV24HnRLUhTXdZwyq7dRcVAX5rQzM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q9mCtEyFUWXa87Xum9lRWE48emtp4ncM8tIUAtOafuarhBbTtI2GrqL+prQGr7CLw
	 PxDhj4A94kosc273DNaDyPGflJ8mo3EojP/IqOPv8744o1hBff9fFyjIigCR66WsrQ
	 TFFDoKWN2iDbZDNME4z9+XHf3RTN0OKt0PIgxzs3TvrPhQvx/lKN8mXJpj/E8BDRwz
	 2uqlw1FL1fbPzWk+fjfzhIMXaNsmp7pnj7d1CnWfyyeXMXaST40zu3461tt/sKwJKK
	 kA+gop80tfPBOXt6DRFZbJjybAMkZomWEblEDMpDTzYdfI1EKRyt9sJqhLlWA3ihZ3
	 ZJ5l6jz2qG2mA==
Message-ID: <sashiko-outbox-294850@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] virtio-net: disable DEVICE_STATS and
 CTRL_GUEST_OFFLOADS without CTRL_VQ
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mingshu Liu" <17868388227@163.com>, virtualization@lists.linux.dev
Cc: "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261231162529.116793-1-17868388227@163.com>
References: <20261228065653.506891-1-17868388227@163.com>
 <20261231162529.116793-1-17868388227@163.com>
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
Date: Fri, 01 Jan 2027 16:26:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] virtio-net: virtnet_xdp_set() still hits BUG_ON(!CTRL_VQ) on
  guest offloads
--

commit 3dd584a8df6001354ce4011d79ffb94357da4f78
Author: Mingshu Liu <26031212613@stu.xidian.edu.cn>

virtio-net: disable DEVICE_STATS and CTRL_GUEST_OFFLOADS without CTRL_VQ

This commit clears VIRTIO_NET_F_DEVICE_STATS and
VIRTIO_NET_F_CTRL_GUEST_OFFLOADS in virtnet_validate_features() when
VIRTIO_NET_F_CTRL_VQ is not negotiated, so the device can still probe
without issuing control virtqueue commands for those features.

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 5eef2c3159638..b60b06831a840 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -6737,6 +6737,15 @@ static bool virtnet_validate_features(struct virti=
o_device *vdev)
>  		return false;
>  	}
> =20
> +	if (!virtio_has_feature(vdev, VIRTIO_NET_F_CTRL_VQ)) {
> +		if (VIRTNET_FAIL_ON(vdev, VIRTIO_NET_F_DEVICE_STATS,
> +				    "VIRTIO_NET_F_CTRL_VQ"))
> +			__virtio_clear_bit(vdev, VIRTIO_NET_F_DEVICE_STATS);
> +		if (VIRTNET_FAIL_ON(vdev, VIRTIO_NET_F_CTRL_GUEST_OFFLOADS,
> +				    "VIRTIO_NET_F_CTRL_VQ"))
> +			__virtio_clear_bit(vdev, VIRTIO_NET_F_CTRL_GUEST_OFFLOADS);

[Severity: High]
Is clearing VIRTIO_NET_F_CTRL_GUEST_OFFLOADS enough to prevent
virtnet_xdp_set() from hitting BUG_ON(!virtio_has_feature(vi->vdev,
VIRTIO_NET_F_CTRL_VQ))?

virtnet_probe() populates vi->guest_offloads from guest_offloads[], which
includes VIRTIO_NET_F_GUEST_HDRLEN, VIRTIO_NET_F_GUEST_UDP_TUNNEL_GSO, and
VIRTIO_NET_F_GUEST_UDP_TUNNEL_GSO_CSUM.  The !VIRTIO_NET_F_CTRL_GUEST_OFFLO=
ADS
check in virtnet_xdp_set() omits those three features.

If a device without VIRTIO_NET_F_CTRL_VQ negotiates VIRTIO_NET_F_GUEST_HDRL=
EN,
attaching XDP bypasses -EOPNOTSUPP and calls virtnet_clear_guest_offloads().
That helper only checks !vi->guest_offloads, so it calls
virtnet_send_command_reply() and panics on the BUG_ON.

Checking vi->guest_offloads in virtnet_xdp_set() when
VIRTIO_NET_F_CTRL_GUEST_OFFLOADS is absent, and guarding
virtnet_clear_guest_offloads() and virtnet_restore_guest_offloads() on
VIRTIO_NET_F_CTRL_GUEST_OFFLOADS, would close this path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231162529.1167=
93-1-17868388227@163.com?part=3D1
