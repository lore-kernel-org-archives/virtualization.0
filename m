Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796964547;
	b=NSs1/LMBBU1TtVikdBnW55QmRa056V3sxztzYE6ITJarzSFFbLknxG8b8WDVzOmfy2s+
	 Wv2ERiZkc9p5VMNDaFoOwyKi31dkErr6ox2oXougBL7Q34xiJrXqf/kJyWzYJR2iqK40J
	 gmbBDhUFSa/iNDmINIOATgTCsQoptpiAE89xw7HZ0oJsN71TTFudG04DE4bszsO9/r3YP
	 u/xrKoyEudgQWpaD3U1ldDVs+YimFDORvC3MovQIHM6W805iztCEOq9wVfLWjyQoZvNYN
	 6UcBsLmKR6v8v8+eXJsKkBIChgyMX3jgNNjDDmMv+mADaXy5WVQyoN7x0kGv7E2fRkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796964547;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=urz/i1bPmC3ymGQIfpOvj/WFVLRWz3ZexOPRyUeVX/s=;
	b=HwJr2esSLXGNpZ852vOoIygIwh/1hdlnLJ4z4Rf9IxQVWSZD4g19yYOjgPp2gh3PKheQ
	 nkgzSEl1orwpjjS1ajBDBZCGDwHBf/z5gJ4h2pjnEJG4/eZEvPJ3PbIYuPpwJoSeh9wwA
	 WlnP1UXO4IDv0Hbm5UYa877JDhGmOXLWBxFAjFT+uQQrYAu3nsaRCEfOuK6dmXnwO/wUV
	 yGvjttkRQPJPFHPXzB7/JYZhk+maopxDnv3Lio89rww52yofXduoDWZbZZfVxpY0N40cX
	 YkqpgvLHvwfLTkeDrXhTpkSw0B0RJiiTP2rL9M8skAOqBqlUsxfjp9cN4XorU2r74+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kx0e+kUr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99369606A31A
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 04:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kx0e+kUr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01F691F0093B;
	Fri, 11 Dec 2026 04:49:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796964547;
	bh=urz/i1bPmC3ymGQIfpOvj/WFVLRWz3ZexOPRyUeVX/s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kx0e+kUrvBqBub+GfmbPMj6osxxsp3oI8DEljp3cgM1H9Zp45xM0OlF41wUfb0j5U
	 OQzCJDzPI6MLCn6eJuJgziEdsBBu7i9W+pAE1xshzlCyEOM9ejkIQTnM0qLMYvnonw
	 39HUfbxp3vt7vdG9PhfPQNfoZj3/Ikk8gLHRJ1sfn6B6IBDiY2heO2rk3X2vSMYqmy
	 DGRExit2rGg0a0pffvnshsB0+7VNJdrOuPnC/DXIZZ6wv8qSXtsaQbLSVJcORVTDB0
	 QSsWq7xgiOjCEpE4YlBry023gY6wIkFIHt0UXOAdFDM8dfZUZPM7qMA0BH4aRAlwUo
	 4hgI+CGJlB1kA==
Message-ID: <sashiko-outbox-262583@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] virtio: console: fix use-after-free after failed
 restore
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jia Jia" <physicalmtea@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261211042721.28865-1-physicalmtea@gmail.com>
References: <20261211042721.28865-1-physicalmtea@gmail.com>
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
Date: Fri, 11 Dec 2026 04:49:06 +0000

> virtcons_freeze() tears down all virtqueues via remove_vqs(), which
> deletes the virtqueues and frees portdev->in_vqs and portdev->out_vqs,
> but leaves port->in_vq, port->out_vq, portdev->c_ivq, portdev->c_ovq,
> portdev->in_vqs, and portdev->out_vqs dangling.
>=20
> If resume/thaw fails -- either in virtcons_restore() when init_vqs()
> fails, or earlier before virtcons_restore() is called -- the device
> remains bound with pm_freezing still set and no virtqueues. Subsequent
> virtcons_freeze() or virtcons_remove() calls then dereference the freed
> virtqueues, double-free in_vqs/out_vqs, or call del_vqs() again. After
> tasks thaw, char-device file operations and HVC get_chars() can also reach
> the stale queue pointers.
>=20
> Reuse the existing pm_freezing state to skip repeated teardown in
> virtcons_freeze() and remove_vqs() in virtcons_remove(). Clear the
> cached queue pointers under their respective locks in remove_vqs() (and
> on init_vqs() failure), guard the low-level queue accessors
> (get_inbuf(), reclaim_consumed_buffers(), __send_control_msg()), use
> portdev->vdev instead of port->out_vq->vdev in port_fops_splice_write(),
> and drop the stale BUG_ON(!port->in_vq) in get_chars().
>=20
> Fixes: 2b8f41d84699 ("virtio: console: Add freeze and restore handlers to=
 support S4")
> Signed-off-by: Jia Jia <physicalmtea@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211042721.2886=
5-1-physicalmtea@gmail.com?part=3D1
