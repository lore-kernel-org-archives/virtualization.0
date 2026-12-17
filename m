Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797487128;
	b=YK2RgfOYcWaTqrVFq+RwA3Xpm1sbVaGzH9Snl2xqYVvATgzzF3fo4h6GneqlHglPeKRQ
	 uBrGTlOmvhbUxDUXICjrRBXBIOMM+Us/dKlCO3PxAcAR+Ix9WONFsBesK+n1yRf1Ws2q3
	 8VURirAymh0DJwhGVkaJmwrUdA724RlOYBKNQt4An835YFWpDvfl4nfed5N7vdxOeQYmL
	 6XEFxLqmY1LbPV+u6/L/3HHP21Pv3XuYtF1ClPQp2Pw5SYWAxfyCyi7CC+BNnTxQJH+sL
	 dt0Lch7uwDrQnhxL7h/uZ/WEYC16Gox+ITePFR8//5UGH5+/iY6tX/Y1D1xVGmB5Xcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487128;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tD6o/VFlyloMhbZA9JMTLXUCy+Uo8f3btJ4Jg6gorPI=;
	b=c8FriuriEOlYTVXivTUtBCld6SOnVY7oB7DcBADWhmnrQqo7jax/wuevi7y1/HdXcMdK
	 qFRyPIJr3jIP6GRgn+9uUuZyIyDHI34uLxgajWAQz7AGqgQ86AcXbEhB+l1qNT7lGJjsz
	 4UNSiXSb79e8t+2ynkWpDhOJt81OhsHGcFRgRgsru2Ph0iD+YQz38dbfUi07vfXlrV1LC
	 gfezb93o8S+YLopKWtsKfHFSEPr8ScM5MA0HXVCIjhKz2ZPorn3eknfat/5/Cbfo0iQti
	 jbgi76JrUbfok8UTwt7RU4jQIvRrG7wnDm5ZZ+yOAb+q8Au+B/c/b7+svomeZKttKag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jwo+hF5m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E29606A31D
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 05:58:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jwo+hF5m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAF721F00936;
	Thu, 17 Dec 2026 05:58:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797487128;
	bh=tD6o/VFlyloMhbZA9JMTLXUCy+Uo8f3btJ4Jg6gorPI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Jwo+hF5mZ8fukdHqJ9PMMNdQ6McIQBlwXgbakPqbdAc8d5QcTiaUyTnneIcvNuobz
	 iKrh86W2yAbC4QAOv3XlezRCemUGZkpEJ98LYLH2jthGM9mKFz66+7sP7rgGWb9j+3
	 YmllH8fshEx7R8i4PwAeKOHZqQNAyn7OabZyq/gGDbpIxgyazujSjTfsXIim4n5nKf
	 zQFOcicb2FIyKBeVEAEQFTGogGEbrez7qZTAyeqY6wGMh5wkfXpHX2ekyUduIMIaw+
	 4cMiODWf8fmTxveYNY0MOfwp1VTpkfgOA1vmHQ9MzhHmI0XKQGovPb2kY08+EWIiR0
	 H1GY7fcxihTig==
Message-ID: <sashiko-outbox-274575@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] gpio: virtio: use the virtqueue passed to the event
 callback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuho Choi" <oss.patchbox@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261217054913.550369-2-oss.patchbox@gmail.com>
References: <20261217054913.550369-2-oss.patchbox@gmail.com>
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
Date: Thu, 17 Dec 2026 05:58:47 +0000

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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217054913.5503=
69-2-oss.patchbox@gmail.com?part=3D1
