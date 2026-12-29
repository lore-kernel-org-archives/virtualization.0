Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524499;
	b=y1c5Ns93b/wF00p3oO17Zof7ath0p6bdkbpsLws4QrZeVsn+j8+FVZP14kM7K0GZ2TqB
	 HGDWP+Dg9PDx7l1QV8ZSwDcQPPMJoP5SDQ3q/eA5GqQ3OsLpRYNcaNwdtIQS0uXiBFsLx
	 +VXv6832jGGn9+h3+U2Z7LH4ysleuSZIorPkOT/kEM4SCquqwvk+Wr7vt+USzE/pdaMw0
	 0rfYonIDS+E4XrqXM85kcu2wRR2CWd79G9qjP5TY9IDIVBu+wAMsKzYmm2uPZk0tb0U7y
	 59VkV2cz6sjdOnbHdI6fHeuw39VNi9feGHFqmcC0Uj7+0JotiuVRU0MWc6RyXAh5Sjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524499;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6gSKG8FxmcYCv8KhHhP0rhb3vCJwDcmDy7HPrMw+lsQ=;
	b=kfCBOIrqTpKcOQfJUV11OKHeGtFUG+6U/WCy8ntgSH5SCvXmjQTbzFOq66nZ8lOuxzxk
	 6UORpP4MaTI5vsgEPC+tBgKuROUunfp0X2ijbzH0OFNjfIC/Q/eqF72T21bCVxXNBH9cm
	 p7rsutSKYEF2F6TPJE+gTG56/na9o+xTTsOAXIjOTCOHns7pnWP2DRFnnFCZXVTFziYxZ
	 t4fTC4vdwi2KYzYGGxtrw42s9YvlOhztHYc80IVHfEUX5XSWo+QwvIm3aaEO1y8Ne5YNu
	 M+SeZ5CJqBzFdvuLwwDGRP//tq0kp9DsM286wA3kR7ogni/fPI7jARY3gw+WC7R1+gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTyypvDC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97170606A31F
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 06:08:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTyypvDC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A4E01F000DB;
	Tue, 29 Dec 2026 06:08:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798524499;
	bh=6gSKG8FxmcYCv8KhHhP0rhb3vCJwDcmDy7HPrMw+lsQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RTyypvDCIL/5WujPbn7tahZPi11jsB2NeS9fPB6Jn3ZwzZ5pwluaxUnqYvB+iGRl4
	 S9XPOHq8E11fWAZvoqEVAh+c7i2vTxcuz6RTUI9CIY2vOU3wTf4vxsVNOm+MY4lwvF
	 bD3hKAnCChD/l+u+t95sMtN7J2N5hKiEWaB3aWTcQUXUb4iSRojc7hD1hG60NvE4vR
	 zCcoLsqKB4dbyuGuj7mQZqym8dpicP4mSJs6X18H/nUKo8bi/W4M5yZXmrhJyciz5m
	 fixwgQhc7L5a/zqyaPeYatk701LmJl7EpwCmGCnX1AOQEa64D6NJ30VlU3Mpj3WtNV
	 5ld+XxMxU55lQ==
Message-ID: <sashiko-outbox-291194@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] hv_sock: release sock lock before sock_put() in
 hvs_open_connection()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yangxi Xiang" <xyangxi5@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261229055841.218990-1-xyangxi5@gmail.com>
References: <20261229055841.218990-1-xyangxi5@gmail.com>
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
Date: Tue, 29 Dec 2026 06:08:18 +0000

> In hvs_open_connection(), vsock_find_bound_socket() takes a reference on
> sk before lock_sock(sk), but the out: path calls sock_put(sk) before
> release_sock(sk).
>=20
> If the socket is closed via __vsock_release() between
> vsock_find_bound_socket() and lock_sock(sk), it is removed from the
> bound table and its other references are dropped, leaving
> hvs_open_connection() with the last reference on sk. When jumping to
> out: (for example on a state mismatch or vmbus_open() failure),
> sock_put(sk) can free sk before release_sock(sk), causing a
> use-after-free.
>=20
> Call release_sock(sk) before sock_put(sk), matching
> hvs_close_connection() and hvs_close_timeout().
>=20
> Found by static analysis and manual code inspection. The race was not
> reproduced at runtime. Built hyperv_transport.o with W=3D1 and tested the
> patched kernel with KASAN enabled on Hyper-V (WSL2, VMBus 6.0) across
> 20 concurrent hv_sock sessions.
>=20
> Fixes: b4562ca7925a ("hv_sock: add locking in the open/close/release code=
 paths")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229055841.2189=
90-1-xyangxi5@gmail.com?part=3D1
