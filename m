Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444326;
	b=gpPEhsUv17SScmTzm6lvpZH89x5VQIIg03KE22rR0w3AM0Fm2ZzVD1CEw7f5Nf3TVSl6
	 +wKeBBB3tJ7frRH8cN0+luqkT1nJ6leoJpo3roNYEkHH1Ee17I6HjxvvvDMwWT7jgwWoY
	 xvCgPomBDpA4vZ3jp867fqPyfjJAPqDxLZuV3kcCmcBme3vaVVfXqbYAsIrtO4AycDL25
	 xpv+9gESySJOBrQ9jb0MdrIZbHQwvLeGgS/6qj2yWUgSRiLv+TpbhSfau2E0Of4+CIpz0
	 u5WaQQeydpMb4USllScJWMHtkR2Mjntq2QEhm53gORlCUaeLISE9Bof2R4s49+B+1Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444326;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=86z3vroSc/Gn+488+IOhm6nAEHJHKRmndBcqfrzBV/k=;
	b=DwaCNE29AdEu5egI3pU+3p6J9FWylD6POPH52FsjKHkPc1BwlzdNiRvQznQ/i43nxJNI
	 QACbAkP/j4izmNw6PAQGEjuI4dtBlbj0HRtvqYAsSwvktiyHcqXdIcXY0yPmYkQNGe6Q+
	 56MEbnMxtGX7fYGC4VETszFweVJIalr9ihfXRnbX3Bv5hIutaTRzUZoRpQ2wdnvNwMpvR
	 iB3zEwKSNVXJgCuaFeFsKm81WA9d98tGatWeuzDrOHKfebw2lqtsP4BLYYjLICved/94d
	 C3MPEN5BdwnjUheqle9L5cyYrnOUTMP9dtR654A+8hyxDEO3IbEaeRJBIAxr8Xklhkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V4S4xYCW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD50C606A68F
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 18:05:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V4S4xYCW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C6E01F01562;
	Wed, 16 Dec 2026 18:05:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797444326;
	bh=86z3vroSc/Gn+488+IOhm6nAEHJHKRmndBcqfrzBV/k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V4S4xYCWrNf63uQnvX8QvFL0XNLJwRg6GoVkHwklB1aR7TyMzL/bXIzDe2cnX/epY
	 IAAUcN19ebAEZdEnqsBE45Wac1BPS1FaDvMhhRrorsN/sZWUU4UB7eAefmwTWFrkYc
	 XFqArTzgcs8AdGwPij0aJi233LimRF1hm4qQBHFrSgSgCnFJxNn9PJp9rROWG6wdcR
	 ZqrHJefP2Qn0G5A9cG3ooMFNKsODK4On5pvS4xbd9sDX8I2rWE5WKkGYMMpsmCsvQ3
	 Apuf8cSNpvo7cxbD9Kjqrd09PYhF0fHBwgBQpDpxBiTQx85dNAITK4Sl+HDDldQl6b
	 dhq+tF9jYTPWQ==
Message-ID: <sashiko-outbox-273633@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] can: virtio: clear vqs[] on error and reset device
 in del_vq()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Elkin Cruz" <elkin@google.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261216175511.99239-1-elkin@google.com>
References: <20261216175511.99239-1-elkin@google.com>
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
Date: Wed, 16 Dec 2026 18:05:25 +0000

> virtio_find_vqs() makes no guarantees about the contents of the vqs[]
> array when it fails: transports such as virtio_pci can leave an
> ERR_PTR() or freed virtqueue pointer in priv->vqs[] on partial setup
> failure.
>=20
> If virtio_can_find_vqs() fails during virtio_can_restore(), the device
> remains bound while priv->vqs[VIRTIO_CAN_QUEUE_TX] is non-NULL. A
> subsequent virtio_can_remove() or virtio_can_freeze() calls
> virtio_can_del_vq(), bypasses its `if (!vq)` guard, and passes the
> ERR_PTR() or dangling virtqueue pointer to virtqueue_detach_unused_buf().
>=20
> Clear priv->vqs[] when virtio_find_vqs() fails, matching the cleanup in
> virtio_can_del_vq(). Also move virtio_reset_device(vdev) ahead of the
> `if (!vq)` return in virtio_can_del_vq() so a subsequent unbind after
> any failed restore (whether in virtio_can_find_vqs(), devm_krealloc(),
> or virtio_can_open(), after virtio_device_restore_priv() sets
> VIRTIO_CONFIG_S_FAILED) still resets the device before
> virtio_dev_remove() checks WARN_ON_ONCE(dev->config->get_status(dev)).
>=20
> Fixes: 083082a4e6d8 ("can: virtio: Add virtio CAN driver")
> Cc: stable@vger.kernel.org
> Suggested-by: Michael S. Tsirkin <mst@redhat.com>
> Signed-off-by: Elkin Cruz <elkin@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216175511.9923=
9-1-elkin@google.com?part=3D1
