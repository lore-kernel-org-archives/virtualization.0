Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974387;
	b=GV5PLpFxMO4abkZctfU/lheKf6pUW9LgHCM4NneXsH2GTfzWP7njJyrY82vuvvG3UsTg
	 i7vObE1XJNx6nmykiQmA5it2VpzV1uhklHb+DuvazhQoyYTzdSb2T9fc/yhVPYUhZ7nEG
	 o/FZpLgsmbkevqlXmRUUBRBqGfNQigmvwR8+c9G1EktYTQSGaIRSYy+UUMwYEISfDNfeY
	 3PX91ZAGQTaJSvGD82s1twUIxrc3CCm01zIvnTgiIVSKTMI+TQ0kw2od7XsWVAoF5pkRC
	 U7faCrzNcffMSPCpitzySDBMUu9IXx10daOGBFhXKlaX6N5AV4CWeC0WEVxGevss0oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974387;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pUiC/Nz5qscImgCSuMxp1HP5BY1pLF4AL4+jAjevsUo=;
	b=XFJG4Buqlg2+6ldX1dDimCemQAVW0ePRsGNbo/dpH8znApqIZi9d5ajAe/Ba6QkIBB0P
	 8o9upZ3PIbAMqVL71OhAOprz3gCCzurDDPva6egOoBTvrecjd0cmd58YuJwIbcY+Vdpfc
	 RDpiBKk3XqNbjg3qsZBcp7nmPfZQQv+au/Ek/YbhTgxIHupYdiJwTZwcCdT4EadPfSNBk
	 qOMrgOpidpLGM3q5TLaLB2dZgIqt8RJHY5pD2b4TqoEU0RipKAyPLLuz3E0zhI871L4jt
	 7XVm78cOel17XOFy8SN/8bP0WAR077zCYazHMLGm8QZIrLFYewe4Cds1ThwWqAkcvAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IuDPj32d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C0AC606A31A
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 07:33:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IuDPj32d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 794961F0092B;
	Fri, 11 Dec 2026 07:33:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796974386;
	bh=pUiC/Nz5qscImgCSuMxp1HP5BY1pLF4AL4+jAjevsUo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IuDPj32dmZNxfXngVHleQe3B2/TlHX2hegcNG5u4TsSXdgKUNvB4ESyTVWjfwsWPc
	 lYpL9MhzL1qwD0d2X4K9TRWIGQIUGWZ+gT+XoC+I0onEa5pP3JpcaXmBBUTcaaFt4P
	 eMNlFmys6SWJdoQPuaILeApq/RTzJkpnmBtjzM9tfW30FM6L5bDIcBfFcMCmt+zoxM
	 PXch7YF+Flf7thR10kwh5XrBE3K3uvVYLyI263hLem2DbpiFE6xYg+1GlAD9tKKQX+
	 U7Q1MJPTDr5bYJx/EaRH9ojdpHKED4Kp03DxgB2PBNnCK3qSzZ472E2a96EcXx5hxz
	 i3p5Zl0qmrpzw==
Message-ID: <sashiko-outbox-262791@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] vdpa_sim_blk: add support for FUA writes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alberto Faria" <afaria@redhat.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261211070740.318433-3-afaria@redhat.com>
References: <20261211070740.318433-1-afaria@redhat.com>
 <20261211070740.318433-3-afaria@redhat.com>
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
Date: Fri, 11 Dec 2026 07:33:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] vdpa_sim_blk: missing hdr.flags validation in
  vdpasim_blk_handle_req()
--

commit 7003627d620990f0f3f9332380758a9777c3bec9
Author: Alberto Faria <afaria@redhat.com>

vdpa_sim_blk: add support for FUA writes

This commit exposes VIRTIO_BLK_F_REQ_FLAGS and VIRTIO_BLK_F_REQ_FLAGS_OUT_F=
UA
in vdpa_sim_blk and adds a feature-validation callback to vdpasim to ensure
VIRTIO_BLK_F_REQ_FLAGS_OUT_FUA is not set without VIRTIO_BLK_F_REQ_FLAGS.

> diff --git a/drivers/vdpa/vdpa_sim/vdpa_sim_blk.c b/drivers/vdpa/vdpa_sim=
/vdpa_sim_blk.c
> index 4d3e36fb59d50..e0ed9eb729cf3 100644
> --- a/drivers/vdpa/vdpa_sim/vdpa_sim_blk.c
> +++ b/drivers/vdpa/vdpa_sim/vdpa_sim_blk.c
> @@ -32,7 +32,9 @@
>  				 (1ULL << VIRTIO_BLK_F_TOPOLOGY) | \
>  				 (1ULL << VIRTIO_BLK_F_MQ)       | \
>  				 (1ULL << VIRTIO_BLK_F_DISCARD)  | \
> -				 (1ULL << VIRTIO_BLK_F_WRITE_ZEROES))
> +				 (1ULL << VIRTIO_BLK_F_WRITE_ZEROES)  | \
> +				 (1ULL << VIRTIO_BLK_F_REQ_FLAGS)  | \
> +				 (1ULL << VIRTIO_BLK_F_REQ_FLAGS_OUT_FUA))

[Severity: Low]
Should vdpasim_blk_handle_req() validate hdr.flags when
VIRTIO_BLK_F_REQ_FLAGS is negotiated?

vdpasim_blk_handle_req() only reads hdr.type and hdr.sector, so a request
carrying unsupported hdr.flags bits (such as VIRTIO_BLK_REQ_FLAG_OUT_FUA
on a read or when VIRTIO_BLK_F_REQ_FLAGS_OUT_FUA was not negotiated)
silently succeeds with VIRTIO_BLK_S_OK instead of VIRTIO_BLK_S_UNSUPP.

Checking vdpasim32_to_cpu(vdpasim, hdr.flags) against the allowed
negotiated flags for the request type when VIRTIO_BLK_F_REQ_FLAGS is set
would match the existing flag checks for discard and write_zeroes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211070740.3184=
33-1-afaria@redhat.com?part=3D2
