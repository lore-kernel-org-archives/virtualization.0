Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006165;
	b=0DMZFFs3LShH85EuhqF/37ASrOSF7bMScEFAMqWyo1jgodlJYKcNkAHYrZMM4FPgBmBY
	 h3r7yILNgnvYU6mvhKrSJYulQpsSwcytlum3M01OgwnqjdjwBgJEh86vSrDvxOQGLg8nj
	 C9V9gXuwTIiTwra0CKyeS4IWrWrZ6UjpAIrGv020z/nWdBxm7B4efi9kNsyNkrazybjO9
	 mBSHvyLQcwlYnskbDa59fF1mRpXrv59Yxm4Dcc+E5loQhs9xKOZmk3o1CAmrScVtv2kui
	 h/D86YlHwycXdF/z22LUBqyAA2wwnQQEZp6eT3sN33MO4M1lYUzGPao6dPwmPFdl6BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006165;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xbyzQMlFAuNC03pjfio8ex/mrBMWNy7H5xVOFdlrGIg=;
	b=NBzUcRWDGutDcHE2ILxFtNKeI09z00bMRyaSUheEphZwWA5fjbgI3UsVenKXR9xr9CO+
	 rkQOkkIiuP8I/BwpgZdUUzfpiVv39yAQiyF9Gfrn+NnhCGd52Mi00QM+qGaC7f9BJ6ClQ
	 yM+r+BVxT6cDzD8/lnz9njP+LQ2yqEYuREdD5NWuCshcLIC7+nwLfzDnHksNZg/LQUU/a
	 A1L/JrSxcMen+fNprPcw+EFQhjYPS3booB8v+YS9Ldbmz3dNJk3BcxJS458G+I1jZS+Ld
	 ZJ4EanOQ4KKI1QHyrzwy6te2AOaDKWUr32sGAf/esy2vie1R2VtPo24xUeBwaW9/ynQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I7/EXI2v";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC05606A31A
	for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 06:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7/EXI2v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAEA01F000D9;
	Wed, 23 Dec 2026 06:09:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798006165;
	bh=xbyzQMlFAuNC03pjfio8ex/mrBMWNy7H5xVOFdlrGIg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I7/EXI2vjTn4bqr3Qoo6vQNuiP+Lkg/PlLTo+sULjLmE/JzV35T5aH9+MNEZqCN9f
	 IlT4aRE6H3Of02vJuzbG7RA1hYLSJd/ewTYWE8sNUwImT4wisOG6yI3N9i9KvYn71Z
	 G/2mHZI2VKz5PlemRWVO1ImsBUpBC2xQPL4HqGTEPYDwCjtuAFB9n5KMVwj2JJ80Ad
	 OfdCAJJ9TRAMFieUw3fsxrZSv4jcayayhxxfWJEC92hT1yvaoO39/ae+bUpWWLv4ez
	 jF1DEstMzbzjI0czsaGUc8CJBwCn/6qp0Wo2kpuLAuFJw6yYlwSoPKkEFY3mZ+ZKGu
	 d0Gh5CaFPt7Uw==
Message-ID: <sashiko-outbox-285630@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] drm/qxl: fix lost release ring notification in
 garbage collection
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?w5NzY2FyIE1lZ8OtYSBMw7NwZXo=?= <megia.oscar@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261223055621.431448-2-megia.oscar@gmail.com>
References: <20261223055621.431448-1-megia.oscar@gmail.com>
 <20261223055621.431448-2-megia.oscar@gmail.com>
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
Date: Wed, 23 Dec 2026 06:09:24 +0000

> After further investigation, I have discovered the root cause of the
> stall, which manifests as the following error:
>=20
>     [TTM] Buffer eviction failed
>=20
> I observed that upon exiting qxl_garbage_collect()
> =E2=80=94just before the error occurs=E2=80=94 the state is as follows:
>=20
> [   45.461983] qxl_garbage_collect gc end prod=3D3685 cons=3D3685
>                notify_on_prod=3D3686
> [   45.483887] qxl_garbage_collect gc end prod=3D3688 cons=3D3688
>                notify_on_prod=3D3689
> [   45.519273] qxl_garbage_collect gc end prod=3D3692 cons=3D3691
>                notify_on_prod=3D3692
> [   61.996800] [TTM] Buffer eviction failed
>=20
> This indicates that the host has pushed new data after notify_on_prod
> was assigned. However, this new data will not trigger
> a notification, thereby breaking the notification chain.
>=20
> After assigning notify_on_prod, a memory barrier must be inserted
> (the order is critical), followed by a re-check to ensure that
> prod has not changed; this guarantees that notify_on_prod holds
> the correct value.
>=20
> Fixes: f64122c1f6ad ("drm: add new QXL driver. (v1.4)")
> Cc: stable@vger.kernel.org
> Signed-off-by: =C3=93scar Meg=C3=ADa L=C3=B3pez <megia.oscar@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223055621.4314=
48-1-megia.oscar@gmail.com?part=3D1
