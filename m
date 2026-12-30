Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637138;
	b=rgqxj4EOW6TCGj+JgUybsZ36Mll1OxnF8et+5Ku8VfYw2iAYQ/JWdN/2qP1ZDqr1i9tJ
	 ve5bdUXd+8RNpfSqvW4APOp1w5TbnNEGhkcFoNib+R8Gaya4IFJAhmO+6g9V1hKivS1df
	 MqgBCIByfRdlvan8YmaNrwoB27c3JFBL+15n+mMjXFFFGeBaApd9LKDN3TFl01tKLSa3b
	 e5mIW4cjfy1v+N6PIv5hE2J3yQ7A0oROMBoaTZ5ozU94hQ4i/t4WMgXM9bOGuezyresvl
	 KsU7dAjXbhG0iS/cM8No2rR1DuvkxVE1zlORS+MC2c/XtQ83E9gc+wm+yEvwAw8MGOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637138;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5L7f5Q7XlubQ73IMrrgHsRMmeM0+4LrWjM8aZouKioo=;
	b=yPV3r//Pdc6CJ2Gl6m1ztkEV90mzSBYxANR5cgl7maX5nC5maDZu6B6mlKT5uNiEmnSo
	 dZ/rGLCX/GRTjyNaB8ssW1ZAsRD4yWYaxB4vwGUEmt9vAr8vmFqYVZ4C9AVb7KTMA69wn
	 ZbTYhXEljG1ILCPpuMfzQqAoH1ijXSMgB+gnmdwWReFcj0YgDgc3jTN2lgsNma4Iz+/45
	 cP60tbQFY4a0W59IPUWy2kNZ0tyrbQtOtirG+lBYYHW8WRgT85GOjMuoa0PYeydsVnU0W
	 AgZaufZpDcZRzrBDT2Fgx+9f9qu+kcBUeD4C1tIpKjJczNOgIaPsY4fgFJ+R4B/6USA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O4B6b6se;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87E55606A31F
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 13:25:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O4B6b6se
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C0101F000D9;
	Wed, 30 Dec 2026 13:25:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798637138;
	bh=5L7f5Q7XlubQ73IMrrgHsRMmeM0+4LrWjM8aZouKioo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O4B6b6seJ6+uP+w0VBzWgE2Y3RMreyUcMgdsNuQJQhn67cnxmUAAI47MNKYhw/t4p
	 2bMbeIASKDmWQROLQaW6ga0KGHXZSgOeqCjRjvsaK2v/zRio3oR2aN14JUK0iZ+Bmd
	 gbOZqzvpI8qjdHYgZBDjHYfM0P6Vaz8981V9X5XRg2QKNyRl8wKqvRgZ5K3FuFy2eY
	 dRt+8GxznuODZGxlIpBdNvEdH/a5wMmLG/YVogdhrub/RrhCezlSDCtacrwq3OWkr4
	 CfXP36r5emOsTF4Zi1zvSRVL14SyKe+KOvUHhRwdU4UFphM8U0hdkECTNWxKJZVZc4
	 cCP7219StRPtw==
Message-ID: <sashiko-outbox-292855@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] iommu/virtio: copy device-provided probe properties
 before reading them
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yehyeong Lee" <yhlee@isslab.korea.ac.kr>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261230131431.2564190-1-yhlee@isslab.korea.ac.kr>
References: <20261230131431.2564190-1-yhlee@isslab.korea.ac.kr>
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
Date: Wed, 30 Dec 2026 13:25:37 +0000

> viommu_probe_endpoint() walks the PROBE response in place and reads the
> property header and the RESV_MEM payload directly through pointers into
> the probe buffer. The cursor advances by a device-controlled length, so
> those pointers need not satisfy the alignment the property structures
> declare, and reading members through them is reported by
> CONFIG_UBSAN_ALIGNMENT as a misaligned access in viommu_add_resv_mem()
> and in the property walk.
>=20
> Copy each property into a correctly-aligned on-stack structure with
> memcpy() before reading its members, so no member is accessed through an
> under-aligned pointer. With CONFIG_UBSAN_ALIGNMENT=3Dy and a probe buffer
> that places a property at an odd offset, this removes the
> misaligned-access reports; the parsed reserved regions are unchanged.
>=20
> The driver only builds on HAVE_EFFICIENT_UNALIGNED_ACCESS architectures,
> so there is no functional change there beyond the copy.
>=20
> Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230131431.2564=
190-1-yhlee@isslab.korea.ac.kr?part=3D1
