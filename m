Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265376;
	b=z6JrLRdFzsZ3KfceWWwWMxORRKoH3cGHllPce5qrjp7lCezUMtOjQkUp6VvOxOofUZpQ
	 Q8TRk5G2QIVhzTDHO4JgzUM+9rMBnlmnqHOKfw0Hvb0m2F+pKvGKHLQeevLMTy9UPhLz4
	 miAxvoCTJ+s260KLbI9Qzb6XY3GtppRWSDNzlE/7+5KC2u2kRxeBwVrguovj+UXYxG24F
	 zVh1MGa8o5MZoeH5zlFb9C+I2XTI1Ev2kQN0O/5/YIVepgPhfjvE75sFlEnnIW26JDjg/
	 OKrS7Vtn+PBpJKAqRGdpdMrJWWK/qQIvq1jTG+VsllNIxsFG12m6vkyvs9REL/9uapA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265376;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k7di6ViN9N6pWne3wM/7e4sWjEevmad91Nt8xbcTJ+8=;
	b=mNsoN1bWN6HNIXqkUlX2tqDB6df72SLbu3HWyxgPrRxqAAvsx7XxHkWlS3Rbd4nmzEL0
	 nxv3hhhSWQXbGCq5rVymW1ef5SaymdjSTTA9uv0J4gVO3P34VLGcuIi/IEyxqv//hJPn3
	 yx1H29KfoARWC85YImYFtrt082btLU0cFHNF8Ba1psfPPhzj2WmhjQKWseai4sLBtgjTO
	 jfJj0LXm9C/roEZjbJXlxCANNa+Vcle6kNc0wH7HMx8yGxqgwsneMGpYvD7eD2RqIQ2xL
	 eIV4NVo0lUXfZbwo57AF4mu7QpFGBFVqek9/ErR/ApoQa4LfrMHmUC0jZSjwM2xT6XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ij3MmzJw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEEFF606A329
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 16:22:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ij3MmzJw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F3BB1F00936;
	Mon, 14 Dec 2026 16:22:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797265376;
	bh=k7di6ViN9N6pWne3wM/7e4sWjEevmad91Nt8xbcTJ+8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ij3MmzJw1SB7rRz/RAuHnBM3TCgoOel5UO0hD9Hp6i9vbj5KofBYWfFVMArVwCG4T
	 6ZFv/qZXV4+gB7fqghd3UfxBIVg+loWZRuh0gaFYn32T7hEBXHQF/FTw3yRuf/9bW/
	 PkD3P2bTL6n/o6m/NMGiaxhpAlOs4zcM15UOXOPAdJoaJ6boGeGYzbDmLg89He2WK9
	 dN4ohexie+q23RbOgnA+LekCqO22mGiXRckt1/qDRpZaxInO5G+D/PQj/uplXPZ7hO
	 r/dUB466yAqZ2uo56YWoFw/GhTxaVZLVvO3mUEjHCsPAWuEDYzbRWBpo96/XL2eUF/
	 A2G+lDD5CH6LQ==
Message-ID: <sashiko-outbox-268994@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] virtio_net: don't send guest offloads commands without
 the feature
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RXVnZW5pbyBQw6lyZXo=?= <eperezma@redhat.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>
In-Reply-To: <20261214161049.1401125-1-eperezma@redhat.com>
References: <20261214161049.1401125-1-eperezma@redhat.com>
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
Date: Mon, 14 Dec 2026 16:22:56 +0000

> virtnet_xdp_set() turns the guest offloads off when an XDP program is
> attached and back on when it is detached, sending
> VIRTIO_NET_CTRL_GUEST_OFFLOADS_SET whenever vi->guest_offloads is not
> zero. Since VIRTIO_NET_F_GUEST_HDRLEN is part of vi->guest_offloads,
> that also happens when the device offers it without
> VIRTIO_NET_F_CTRL_GUEST_OFFLOADS. But the virtio spec only lets the
> driver send the offloads commands when VIRTIO_NET_F_CTRL_GUEST_OFFLOADS
> is negotiated.
>=20
> Only send the command when VIRTIO_NET_F_CTRL_GUEST_OFFLOADS is
> negotiated.
>=20
> This was discovered in the work of enabling CVQ for VDUSE devices, by
> removing the rtnl in the path of sending the different CVQ commands.
>=20
> Tested by:
> * Create a VDUSE net device able to handle CVQ commands.  Manually
>   comment out the CVQ block in VDUSE kernel module.  It just prints the
>   CVQ commands received.  Enable or disable the
>   VIRTIO_NET_F_GUEST_HDRLEN feature.
> * Load it with virtio-vdpa, and load and unload an xdp program on it
>   with "ip link set "$IF" xdp obj "$XDP" sec xdp" and "ip link set "$IF"
>   xdp off"
>=20
> Fixes: be50da3e9d4a ("net: virtio_net: implement exact header length gues=
t feature")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Eugenio P=C3=A9rez <eperezma@redhat.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214161049.1401=
125-1-eperezma@redhat.com?part=3D1
