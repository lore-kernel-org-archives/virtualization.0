Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798053687;
	b=tR5JQs+GrOMOEgwOwiVFXSMjeVa7vpLY+fCiM16IEIV8rz09LX/0T5zZGtHZwaOsakYi
	 OVRHR2Bda43CiEII1LfvWwIsBdy0NwoEsN3C9nX3RP2u+nHq22hNEr6owY0sl7jRvb8m0
	 2yNBXu1T4TPiPA9yysZ+y8d3qVPyZEgRIe5Qrpfpi/skBgZgSpv6xRFYeGY9+AiyLP55l
	 zLq++x1z/N3O2dxyiPbFU7wivdLEsJeBMRndhMsmxwWnXFzHjsTznCRwGU+HfamN271Cq
	 wdmPreb0AzftnkwMn1IYcO2c30Qos9laVx6AgCE7x6ezTDZEzz2WrvCho4ExWs5Cu2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053687;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1agwAtt3dZnaXVxNruMKChwsOt/nb2GKOTv8fMq35lI=;
	b=W+EDbyJgdgaT//3S8lC6dVA2R2YxBBOrihUGQ79epWx7P0634r9efzydeGRrplELumC8
	 OneKkj7F5zNjaxkaJPGZz8Ze2HoaPURPu7Rd7kNNOfW3gCEqdBic64NhHqeSx6jRGmLxx
	 4xXwT0if9obvvP9zRge9/L0JxLUPCgLmZp99xHOmgtU4JqkpPyek/uMhOthYwvZmw6wBK
	 iLbnzy7VakVKZngVD8dGD5ckPSQD4vpi2P4XK9yPBBDZRmOBDQKFt/2TgM6dMEjl0o59N
	 Fb7sJKLFR3KyCNxGXgkjCrd++neYBet8JPJeWcXRQf0wxExYxjaUxY5ir2bQpdbJiLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LqxZmJZX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8AF6606A31A
	for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 19:21:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LqxZmJZX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B4831F000D9;
	Wed, 23 Dec 2026 19:21:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798053687;
	bh=1agwAtt3dZnaXVxNruMKChwsOt/nb2GKOTv8fMq35lI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LqxZmJZXBr9ubwy4o+mdBeHkmU5zr7rCvtOYDvyXOCCb9sK7Vin7jMaBEEkIcJhGd
	 VXs+3Azxkcq/nWm2kWQRH6Id/po5ExtSXIqIk+bfgM0Xo5mOfHJPJwWZn80L2pEgXi
	 W6ijDqV8eG1FK+LVqbTUIyyozxcFdE2u3ZwOkXFaZbMVtMN/pTCjf/PwU7y7UoCoOd
	 J+nOca8zwZoBCSHoUZayfbxp0CgMb34x+WwUinyidmcXl1685mFZf3Hvs0YbGqkH2X
	 LuQqHlVWLw9hc8L5WTUnyMKT/ZyOTSxKZAFdfVznDxoWcDN65P3B349Jn8/WveJOsX
	 VWZKiBp90WXyA==
Message-ID: <sashiko-outbox-286547@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net: virtio: fix out-of-bounds read in
 virtio_net_hdr_tnl_to_skb()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xiang Mei" <xmei5@asu.edu>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261223190548.3010183-1-xmei5@asu.edu>
References: <20261223190548.3010183-1-xmei5@asu.edu>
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
Date: Wed, 23 Dec 2026 19:21:26 +0000

> inner_nh is never bounded against the frame directly.  It is bounded
> through inner_th, which it must not exceed, and inner_th is csum_start,
> which __virtio_net_hdr_to_skb() -> skb_partial_csum_set() checks against
> skb_headlen().
>=20
> That chain breaks because the two ends read csum_start in different byte
> orders: here with the caller's @little_endian, but the parsing below is
> called with a hard-coded little_endian =3D true.  On a big-endian tun
> device the two differ, nothing constrains inner_nh, and
>=20
> 	iphdr =3D (struct iphdr *)(skb->data + inner_nh);
>=20
> reads up to ~64K past skb->data.
>=20
> The tunnel offsets beside csum_start in the same header are __le16, and
> [ ... ]
>=20
> Cc: stable@vger.kernel.org
> Fixes: a2fb4bc4e2a6 ("net: implement virtio helpers to handle UDP GSO tun=
neling.")
> Reported-by: co+f9eeccae9ffdde11@bugs.sh
> Signed-off-by: Xiang Mei <xmei5@asu.edu>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223190548.3010=
183-1-xmei5@asu.edu?part=3D1
