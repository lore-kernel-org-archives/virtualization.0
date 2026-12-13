Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797137506;
	b=AvPbWw2YIRANNEga0Z8PWv/MlEpBNAy5Np866HY9o8eCPGkPzetYIhOEtrT6C6u445hQ
	 aVvhFUmhbwkYkQWfWemHZq9zgKh02hwuH+s2kdiiAkreFeloqbK1uyhbsWGbJqJJn7hTr
	 0epBye+DSygo0AEZpKGKWllwIhKx2d/5mDUNsrZfQBjx758J+yBlYeWxtRWfvwcEVepdr
	 WBuVIGxbbW5ox+CJ5z4CnEP4ymM5mUsMLHzbFAdIPML9DixA5FyidsQn3pbDG4kH9DreR
	 wXoPD+XpVTHt7fOgqn9zt/fRWj79xoY7LDzyJCjSvNxajPVC5VAgrMrJ3IHTIOaRofQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797137506;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p4dQtOtviwr+0wsTjL024EzVGBHLCaeyImZG3XXJlzo=;
	b=yUxOGCE95k9+EYXqZWkHigmg44jgnsJrW4FG+9U0mFkJfvsppaL0/2z387Bosb4IkET4
	 3td6atGjz5vauJBhInzq4fTsOJ2hW5N6wr1aOwQQw3ncYksvRI6bFsvUUEafJaDpx5rsr
	 fxHiiBN0idDsPbNgd04ThctKMWMHs5BzgDjBZKT+BCcXklBMswdrgfh/TgvQO7s/Z8vel
	 mwycatqWTHvxAJ1DJ2k2H7cFWAmK96G/Cbs3IfM0sQrFs0HKJm1rrGnc+OI4YzNg/OHbA
	 bScRu2A692RfS01B9SMYVfx/HpbQAbefOhR57d2CXLGHJ9xnUorTIu6voxVvPRqjpRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R5VpaQUT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5290D606A32F
	for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 04:51:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R5VpaQUT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD4071F00936;
	Sun, 13 Dec 2026 04:51:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797137505;
	bh=p4dQtOtviwr+0wsTjL024EzVGBHLCaeyImZG3XXJlzo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R5VpaQUTI7wwZpNM06EpsO4b7OTF6NXgJT6O58zZdJSUmO1yaMMUk3rwd+buw9E0v
	 wz4QQeahgJWLe0zyTyHs+dl/4Cfxi2O5yR1Nqt06at8wdbgEbTbNd2SGXavmNZyMdW
	 GcS/7jU+ihpFxJJHy8hcgTTB+vLvjlUzMUYMHcMqTr09YdMGjPIJRpCsWzjEXBowPf
	 7rxMqQ4AAp5O7G7NrcbTFLRqIczbREEqyhcDo9Vu8qM91DdU63lH+GW4N0l6yxw8zf
	 6jDrgDxw9vCVAo2tmpscYvkxTjHRx7XhYd2ULIXvxPVc/eSiSLdht+EyCLw/IXMS4A
	 g3NLAtEmWiePg==
Message-ID: <sashiko-outbox-266284@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] vhost-vdpa: check DRIVER_OK before mutating vq state
Reply-To: sashiko-reviews@lists.linux.dev
To: "lite luna" <NicoleBarnes6102@outlook.com>
Cc: =?utf-8?b?dmlydHVhbGl6YXRpb25AbGlzdHMubGludXguZGV2?= <virtualization@lists.linux.dev>, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <DM5PR20MB213465BE22E7311A0E6F8305D2512@DM5PR20MB2134.namprd20.prod.outlook.com>
References: <DM5PR20MB213465BE22E7311A0E6F8305D2512@DM5PR20MB2134.namprd20.prod.outlook.com>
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
Date: Sun, 13 Dec 2026 04:51:45 +0000

> From: luna lite <nicolebarnes6102@outlook.com>
>=20
> vhost_vdpa_vring_ioctl() calls vhost_vring_ioctl() before checking
> whether VIRTIO_CONFIG_S_DRIVER_OK is set and v->suspended is false for
> VHOST_SET_VRING_ADDR and VHOST_SET_VRING_BASE.
>=20
> For VHOST_SET_VRING_ADDR, vhost_vring_ioctl() overwrites vq->desc,
> vq->avail, vq->used, vq->log_used, and vq->log_addr. It also resets
> the IOTLB metadata cache. For VHOST_SET_VRING_BASE, vhost_vring_ioctl()
> updates vq->last_avail_idx, vq->next_avail_head, and vq->avail_idx,
> along with vq->last_used_idx on packed rings. Returning -EINVAL
> afterward leaves vhost_virtqueue out of sync with the vDPA device.
>=20
> Check VIRTIO_CONFIG_S_DRIVER_OK and !v->suspended before calling
> vhost_vring_ioctl() so both ioctls fail with -EINVAL without changing
> vhost_virtqueue state. Remove the duplicate post-call checks.
>=20
> Assisted by Antigravity and Gemini for analysis and QEMU KASAN testing.
>=20
> Fixes: a09483c4065f ("vdpa: Block vq property changes in DRIVER_OK")
> Signed-off-by: luna lite <nicolebarnes6102@outlook.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/DM5PR20MB213465BE22=
E7311A0E6F8305D2512@DM5PR20MB2134.namprd20.prod.outlook.com?part=3D1
