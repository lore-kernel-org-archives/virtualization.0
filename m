Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797144292;
	b=kVPtJAYOkIXVSQJpdLKnH/3jyGTzjTpZMupqg5cuLQ6rJKum4Ym95cXu6ZaIIpsgihoG
	 iT91xk8K0Ovj1J7i991ceEtnPoSMZlRS2Jedvvg1ozxySIDWYs6Gs5DhA7maI/k4imJBu
	 laAAlaZcXf/dgvjSj9eDNiGd6Q1hv/0H9Uw+wv7368a+BFTjHSlnOdPxgijML2GHw9COC
	 23sE6K4Rv9cHAvBB1I0eodkCtV5VOWVTNeocoR2cRD1ElKASVRfW82ZLnZweSSurlVolq
	 /QOXVfw1t6BaPCLCSwXltPkka9ClQx2Vt6KtR+J4/TL3D5K9JME7J3tT6MrZNrOeMOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797144292;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6+O6JdSDAeV3nl0iZE6E1PEmmT8viMGPPYkcVhvB21E=;
	b=fNufyq3YZ5OCvHo+UL8mQG+qvLa5cX3tPB+JJBfkVKXejmr973OzbjL+3XBB2m4x521f
	 tzxK3N04Y8L4I1teGpp677Fz2V4mbkcj9Sba1cwf9DKdMPsSDrFvIvLOgN5fJ/tTiQtOn
	 LAafFs2a9uV/YW2dqWcRRHQ4cGI57aBwtGorjNrBkLc+1gS0xwXHpxlq0/Ch2lPDoagIb
	 JACzllusiv5lXTQKdgXAtLdKF1+eCatLgk5S8KgR1XHM3t3sBBXI04BVBjwewFk5YtP6g
	 xCIg7bTpNHMiCCgNQRh9SjGHC8JTp7LEwyWVB5SX4Ddr6eRWsxwEq0trhcGzmgaY2QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Lmqi/VS3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA067606A31D
	for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 06:44:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lmqi/VS3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31B291F01562;
	Sun, 13 Dec 2026 06:44:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797144292;
	bh=6+O6JdSDAeV3nl0iZE6E1PEmmT8viMGPPYkcVhvB21E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Lmqi/VS3TaWZNoGV9DG3Nl3cKVQaxEsa2rhm773GGcJy805UA4bzreuuBPv87vu9K
	 GIVGlITp18viaIql72qPbdtRXjOeUYiy3rns0xr39YaqL1EAuhFyaPNiuZGtw4Knq5
	 tFjvBpXOJa/veV8a1C9dvyITYK/Q2pWGt2aw4gBGz2ehbLcw+scje93RhCDnB2gMnC
	 6N2irMEhHXCNlSiZc7RRN1KAbMzUkUWosoEJmt/HZ3sUCgeeIU40UfAOQj0lqgab0b
	 bifQWwmX1nmJpCTTqFwyeZquQU20JNBq7pE31n3CtbOzh7CouWpA+SkZQJH0LZUyt/
	 lgs0mXhq0iBuA==
Message-ID: <sashiko-outbox-266367@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] gpio: virtio: use the virtqueue passed to the event
 callback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuho Choi" <oss.patchbox@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261213063656.1523948-2-oss.patchbox@gmail.com>
References: <20261213063656.1523948-2-oss.patchbox@gmail.com>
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
Date: Sun, 13 Dec 2026 06:44:51 +0000

> virtio_gpio_event_vq() takes the virtqueue from vgpio->event_vq, which
> virtio_gpio_alloc_vqs() sets only after virtio_find_vqs() returns, while
> vdev->priv is already set.  A device that sends a used notification that
> early (the spec forbids it before DRIVER_OK) makes the callback pass NULL
> to virtqueue_get_buf() and crash the guest.
>=20
> Use the virtqueue the callback is given, as virtio_gpio_request_vq() does.
>=20
> Fixes: eff5cdd745a6 ("gpio: virtio: Add IRQ support")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213063656.1523=
948-2-oss.patchbox@gmail.com?part=3D1
