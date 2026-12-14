Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251478;
	b=oaPZkEOKbmCrulnRaJ4K1u/nFcOoJLC0OS9RMWLfpW00RserOwum33OyhMwYCDNNoCbU
	 BQ5hg9/G8yoEp0GRzcPioW+wTxK/pmhz500hGfQaliLRoscFkEzt4WLmbFpgFbTV4wqtB
	 hCrxLWd7PhTXTGHSE4K/E+nn/uD+Ot4tkcWeDtZTPz821c5Fk5ILLKsTNKvwEYRQtipob
	 cujMdNmUuLTjzRocqq2vmH0LM4pE2MsH53JWDINeVdTptTXDhgGYTd9Xdrk9ygRNCWF/N
	 y1lvRlp5dSghmN9MyLmi3QSO303L++adUDuv23qCP+NUvkZe87r6bxOxbrLfiOJUIwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251478;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XcAVfQx3WRUiw8Fjz9kO47BN3RdVlz1pWZV35hsJRvw=;
	b=0aJXLcfFLcISK6Ln9643hryv9NfzcV5ZHwHqOT3jCj+gIYER72g9KPHoSKNHyymXxm70
	 zniQ7ENukiMx8p5aUKXc8i/9DvQkfVFYs/J9iekD4hkalA4kZQ8MmpClcbrL1V1UWZ39q
	 Nv6558Fe9iBqhWq4iNyZiUiviwIQBOnUSTnbiOJjDv2MXoUVJNII23/FcoTM7qq37+nvY
	 z7PgUkxCSiqSUDkSrONwuzW5EQKQ/Xxn17nOFrUzZ0ki17CrqRblBc2cq0u92uLM06ZYR
	 UfX8HexDo2s/49i2mNQPzY4wcM+af6UfXKJpVpzcUWJCJH2Ss/nyLgZidrpbBSPi11w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T8fBA59G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A154606A33C
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 12:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T8fBA59G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FF421F0156C;
	Mon, 14 Dec 2026 12:31:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797251478;
	bh=XcAVfQx3WRUiw8Fjz9kO47BN3RdVlz1pWZV35hsJRvw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T8fBA59GbJAVY1RhjZH/y6N2P6NEdk2q67NrUuHuKODSbcjii2EQGIo5Wzu5bh4Ku
	 unyDFP1AuzxQ4qjj6rNWu1AVUSr7NkwtLpLxoQHfttq64tuNcWTaEMy6yxSqb3V0R+
	 6jU39Hi53pDSfR2Dj9OXD2rs9Yh5aip2905M3DBxDVhLs/K9q8lTyup96LdyM1s6qL
	 He27di+wrHZ9y0p12NkmR6wJWRbxoTjXCgQQhtYsMUsv7Qxcue15Dc9u5FXTSc0Pre
	 GJrN5QzqkCPi0/tm8cQhUSAeBsmbX2dKxd9ulyl4xjHwCmCtw3XRxxDSBLmFFIde7z
	 PmX1KkZdDG7og==
Message-ID: <sashiko-outbox-268525@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] drm qxl increase qdev->release_count is missing
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?w5NzY2FyIE1lZ8OtYSBMw7NwZXo=?= <megia.oscar@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261214122308.128822-1-megia.oscar@gmail.com>
References: <20261214122308.128822-1-megia.oscar@gmail.com>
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
Date: Mon, 14 Dec 2026 12:31:17 +0000

> Due to the lack of an increment in qxl_alloc_surface_release_reserved()
> when the condition (surface_cmd_type =3D=3D QXL_SURFACE_CMD_DESTROY &&
> create_rel) is met, qdev->release_count becomes negative after Log Out
> from WM.
>=20
> atomic_inc has been moved to qxl_release_alloc() so that the increment
> occurs in a single location. As a result, an increment also takes place
> in qxl_alloc_surface_release_reserved() when the condition
> (surface_cmd_type =3D=3D QXL_SURFACE_CMD_DESTROY && create_rel) is met.
>=20
> Fixes: 5f6c871fe919 ("drm/qxl: properly free qxl releases")
> Signed-off-by: =C3=93scar Meg=C3=ADa L=C3=B3pez <megia.oscar@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214122308.1288=
22-1-megia.oscar@gmail.com?part=3D1
