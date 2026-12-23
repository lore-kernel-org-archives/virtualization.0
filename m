Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027800;
	b=5Dz8o7wo4jCRUGll1Y6moNRIRnbCmatC0KvsCvh3uEENHydMCkp0vS5GM4K+uh/DBVqw
	 q5WAeaVXFbVFemEhpL11MeKgC4aOJPSSiet3iOLRw2nYQ4g8mBK9vWWXhvsLg0OK0rW54
	 CRxXvjrUXXDb0FWQnSv+mpX3YQHJgnwMqDb3vmZ8dSi02f4W6ry/cYbetvOPvdhoIch4u
	 5suAaXuREKjcldH7NRiMPqbZpN3aCjWwsnqNbm81QGkmRUV84LgiQb+uHdsdch72AJ+jh
	 LlJpP+GSfCPzbyVYOJAABbUF/acb5H9L8HIHCaL1h+wYsktETT9Ki8EF9ggBc8RArBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027800;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sIqVjzlDJc43GGEcZTVQe8H8b2u02E7+ehKgJ1kW32U=;
	b=FqMP+m7d27tA1GONzvj9rgNxx4zYFGr5FH7RJbSrZmid0C+4cJRPUxChgohkz6YnnCGu
	 MelwmAQ/Q9/l+9Z++IuWcNuZCymc2twcrGHsJH6Xn/BmqNeCzexHEn+UUuz/6MD5FnMm2
	 1/SAnUVzETUH6PfEeLtpVEov3jHBcvc3GaDxsdEZYxhyuhjS32Gc1DwlLBRGlxLTasQfl
	 Lt8xoBuosgviFVsdFRgUi8b77P0vLMBaOntwOFBqmmZi5WLKQKzeXqNnLSSg4DlRoAGAD
	 2D9LiF0bTOoYffNEqW1Alqg8Cvzy7Ov6CKJ29JPXe2jdQTh9vwssgUjsJUZFEUF8pTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=It0ysqql;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A175606A31A
	for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 12:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=It0ysqql
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF1611F000D9;
	Wed, 23 Dec 2026 12:09:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798027799;
	bh=sIqVjzlDJc43GGEcZTVQe8H8b2u02E7+ehKgJ1kW32U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=It0ysqqlsueoDt4Je741+YE0LxvEJ9NfjdrwFBrszeuSohZVN9gbtxTBWZW3aJwg+
	 1JuAsJltMnmz0+RvSt+GB9EwqXqfaQT7TxtdzXMm/4TS8/gIZJBSde/RUCC0bhbmcZ
	 9mAeZ9+ZVXlo1UpRrKLAj7nemhLmDgKobybcAOAPgnRbta0Czc9D5W/AkOLk5rnQIV
	 qOLh1gJK/ZaoLfPfRZ2PZM1rC3SQAKK76vE0hus4A+Kj5HoF5Tnjm2E0BX9eCfDHjl
	 tRYQSwvx/5eK3688uUfsDA512KJse40LRK9FjKkyZ3YB7jKplz6nWmWEJVC/45x1gS
	 DZNRqBiPgY7+w==
Message-ID: <sashiko-outbox-286058@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] vdpa/mlx5: do not use a fixed Toeplitz key for the
 RX TIR
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Sawyer" <james@jamessawyer.co.uk>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261223-b4-vdpa-rss-key-v2-1-47f5bfd26832@jamessawyer.co.uk>
References: <20261223-b4-vdpa-rss-key-v2-1-47f5bfd26832@jamessawyer.co.uk>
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
Date: Wed, 23 Dec 2026 12:09:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] vdpa/mlx5: missing Fixes trailer for fixed Toeplitz key in
  create_tir()
- [Low] vdpa/mlx5: ndev->rss_key is not rotated in
  mlx5_vdpa_compat_reset()
--

commit 242a1b1dae7a0a6e8fd2909eeb282de08a742bee
Author: James Sawyer <james@jamessawyer.co.uk>

> vdpa/mlx5: do not use a fixed Toeplitz key for the RX TIR
>
> create_tir() programs a fixed, built-in Toeplitz key, so which receive
> virtqueue a guest flow lands on depends only on its 4-tuple, and anyone
> with the driver source can compute it. A remote sender can therefore
> pick flows that share a chosen flow's virtqueue (and vCPU), defeating
> the spreading the TIR exists to provide.
>
> Give each device its own random key, generated once when the device is
> added and kept across teardown and setup.
>
> netdev_rss_key_fill() is not used, for two reasons. The guest can see
> which virtqueue each of its flows arrives on, and Toeplitz is linear in
> the key, so a guest could solve for the host-wide key that the host's
> own NICs use. And the TIR hashes symmetrically
> (rx_hash_symmetric, i.e. RXH_XFRM_SYM_OR_XOR), so each port enters the
> hash twice, as sport | dport and sport ^ dport. The fixup in
> netdev_rss_key_fill() sets the key bit that maps a field's lowest bit
> to hash bit 0 at every 16-bit offset. With the two port fields on
> 16-bit boundaries, flipping bit 0 of sport for an even dport flips both
> inputs and the two contributions cancel, so with two virtqueues sport 2k
> and 2k + 1 always share a queue (Sashiko pointed this out on v1; a
> simulation of the fixup agrees).
>
> Signed-off-by: James Sawyer <james@jamessawyer.co.uk>

[Severity: Low]
This fixes the hardcoded Toeplitz key introduced in create_tir().  Should
this include:

Fixes: 1a86b377aa21 ("vdpa/mlx5: Add VDPA driver for supported mlx5 devices=
")

> diff --git a/drivers/vdpa/mlx5/net/mlx5_vnet.c b/drivers/vdpa/mlx5/net/ml=
x5_vnet.c
> index a175f734517d4..aa2b1b7ddcd7f 100644
> --- a/drivers/vdpa/mlx5/net/mlx5_vnet.c
> +++ b/drivers/vdpa/mlx5/net/mlx5_vnet.c

[ ... ]

> @@ -3922,6 +3919,7 @@ static int mlx5_vdpa_dev_add(struct vdpa_mgmt_dev *=
v_mdev, const char *name,
>  		return PTR_ERR(ndev);
> =20
>  	ndev->mvdev.max_vqs =3D max_vqs;
> +	get_random_bytes(ndev->rss_key, sizeof(ndev->rss_key));
>  	mvdev =3D &ndev->mvdev;
>  	mvdev->mdev =3D mdev;
>  	/* cpu_to_mlx5vdpa16() below depends on this flag */

[Severity: Low]
Should ndev->rss_key also be rotated on device reset in
mlx5_vdpa_compat_reset()?

Reusing a vDPA device across sequential guests via /dev/vhost-vdpa-N
open and release calls vhost_vdpa_reset() -> mlx5_vdpa_compat_reset()
without re-adding the device.  When vq_reset is true, it recreates the
RX TIR using the same ndev->rss_key from mlx5_vdpa_dev_add().

A prior guest that solved for ndev->rss_key from its RX virtqueue
assignments can later, as a remote sender, craft 4-tuples that collide
onto one RX virtqueue and vCPU of the next guest.

Rotating ndev->rss_key before setup_vq_resources() when vq_reset is true
isolates sequential tenants while keeping the key stable across
mlx5_vdpa_change_map().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-b4-vdpa-rs=
s-key-v2-1-47f5bfd26832@jamessawyer.co.uk?part=3D1
