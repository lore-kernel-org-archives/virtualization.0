Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807223;
	b=msD4hJpaGNotBXfC0H5rsQ+zglGyqu732PlvSczC916pUQBhEhGPS8uIlnkz8aTWPNhW
	 1lwY8CuQYN2M1EeQk827OBfO8ixBCct7kjv7JN4VBWYTGT17vXvpG72xx1XBFpTUSZ2Si
	 FzaT5k5rG+wj57V+RLm7RGTQRn+sIWfc5k2SQjp477RcAs/pe0kbmYva4dKNxDZQRp5cT
	 5LRKC7Z/V5cShZONlh7SQGPcpMNNYrHRRsx/n4GLp2EZ77nGDq9fUXN1uYR4iAgb9M4GF
	 f7iOlTXFbqG613O4OcR8SR3UWa4yRuLXIv7yS6TTkNELOpiumuXcS9L2mZkSMCjBH+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807223;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VjpYhk3NaL26AFYaxPzpG8VpMyXkZ7SeudED1hHMDcI=;
	b=KAiVdKyRmJVVPN48thSvtaL6XWzUCxY4No3AtKmwVfJnp7xk2I/tF6gjFPNgCF2GfGwk
	 lJXelBHkOByf16bqiWncNmDe/YweQ7sziVCDLZF901dQSvZuK3QwfwYK140xhmPKmCyIe
	 KiP1EdPh+bmDAMQy92zop84DNDl7ZDl7xjxinLKS8XY212zguMPAQw4FZML50/xJsRscf
	 uOcRQ8qM+9ZrkGNS/JkbHoFoOsizemtziLQFMML/QEGtO5MxSAZln5FwDCzwxybVwijZt
	 M2amA2m/A2JteOoSkTZGCShWLlPT8as9NHHD0xZ0ZH+OFIq2rlfl9ZNVAy5BajheY0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JP30C128;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC74F606A31D
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 09:07:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JP30C128
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F0E41F00A04;
	Wed,  9 Dec 2026 09:07:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807223;
	bh=VjpYhk3NaL26AFYaxPzpG8VpMyXkZ7SeudED1hHMDcI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JP30C128Qpg+SKZdNt1TyfAZL++gxAUhkJoqvf1dowoaTaBPyOgcR3JBI0mdTYQp8
	 EZR1PlXQN3swrYhQmNVCxy59aLJpDXXzPIyvg+bfHlxDrUa/4MJAuv2NizNF4uQZvZ
	 i0JEO4F33j7eXebI0cFQrXpWxp1XMYoi3HCrFsx46YlW3M/rqF5Nd18ov2xTUhT7Qx
	 RDGljQ+BAcntqCE5YPHrgBeeGPwm5HOrC/GwAaF59u/MeDnlYo8IrB+f1VS0ZdQlJX
	 Q1vznoUtr+pBg6s9wLEwX3r5SketZMrIpkq/3mtCRQsa6UON5O00nkngzCwuDpoOe1
	 K4dPkDCceSkoQ==
Message-ID: <sashiko-outbox-258339@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] vhost_net: make the XDP batch path drop bad TX
 packets like sendmsg()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com>
References: <20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com>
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
Date: Wed, 09 Dec 2026 09:07:02 +0000

> With unlimited sndbuf, handle_tx_copy() batches packets as XDP buffers.
> A packet that vhost_net_build_xdp() rejects with -EINVAL or -EFAULT,
> e.g. one with a bad virtio-net header, is then retried forever and the
> TX queue stalls, while on the sendmsg() path tun rejects the same packet
> and vhost drops it.
>=20
> Drop it in the batch path too. -ENOMEM still falls back to the single
> packet path.
>=20
> Found by code review. Tested with a bad packet followed by a good one on
> /dev/vhost-net: the queue stalled before, both packets complete after.
>=20
> Fixes: 0a0be13b8fe2 ("vhost_net: batch submitting XDP buffers to underlay=
er sockets")
> Reviewed-by: Jiaming Fan <fan.jiaming@hotmail.com>
> Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209075838.5487=
2-1-yanhaishuang@cmss.chinamobile.com?part=3D1
