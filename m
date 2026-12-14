Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246228;
	b=RA3Pyek/zrlRjPfmT2OEWR0KhP6mpn2VGjif5jTucth8hp+3dof7zF1LKha33MBvfnmj
	 OzbATUts+f35GiLUpW+VHCkl4Rc1ismsvaFrvxAE0ypgxRSQGfYjNV69w49WcILEa4tjZ
	 zUCQiLqA/G5eHAoleOvyKZnRhMh1ov2MoUhEpTVnfotywjSsm0/PWA0gi2OLCvKM+e3u5
	 g1GA063KYeGqdPCtqLVCCTyECkcZGuQEwjRIF+4/KxBO7NL8Sp6yb4BD5NKEwqNi+Seul
	 KNrjTzNINMuRW7rzVrCGZFLKN6IcH51FWq38HGsrQd8Z3cbOOzQ5kB2gqRXzQuo1hbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246228;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Leoathk9mqs1KrkSKrJhE+xtFAsxo4Oe7Ai3jhbYMF0=;
	b=W/66yFh5d30vuL11ieTYQE08nSWXWSbXsfHLss6GaGJufhZ3/C8MEj5Q08Ase82sEHzr
	 ctflR2ypgQzGfJpx1AUuf3nCvabBtazRhNo6Fi6a/xBz2fmkLEYfTJj3OJYY/My+A7ei4
	 xfbYzGTRVJmKQPKGr4tlBSoypiO+SVzmqAf0Kpof9fDzSAzTFQ6sPPvvs0f0U/1+XIG65
	 Z1Wfv2mzcGjX7EZgPeW/F0VY6zRMwUue7RaoiujB6J6IJOv5Loqdo+nfJ4OMNSSNz/cFf
	 2ObVarZQBs3m7OYiDplzJyh8KwsLHZnlXgBj5o38uUoz/S0vfmmRg6Bu9zfSmQCxpOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DEhu+7cs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 511F7606A330
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 11:03:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DEhu+7cs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A06F21F01565;
	Mon, 14 Dec 2026 11:03:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797246227;
	bh=Leoathk9mqs1KrkSKrJhE+xtFAsxo4Oe7Ai3jhbYMF0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DEhu+7csZkHnRjJ4Lzojdc5CttKFKnv9ebcofhWt1HQ/zSlknrA2R6mc/Fo0m65vx
	 9puF29FEECo2owVtctrqQ38RsdqhFvIowU2l6fyxqg++LLEHdYqcxRqhoDJaeMvz4r
	 HYexRHfNGNv/hJ91VeuG8yLSJLpvSbqmcTXEOiIymbEZlyHR+NTeWEkhytZqYpkAIk
	 x9El/bznchXaWyDRHv1KJCh5I8kEVhoG9gUqXzp7DHA+fhK1Ghz4eDB8Fhv71R6AAm
	 JQPfataut8q/FENIPlMFG/IrU7CEhEqDAbn+QA6iE2I1CbK6mLxk1T/YB0r5RdSZw8
	 Pe6gx9uZ8c82A==
Message-ID: <sashiko-outbox-268374@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm qxl increase qdev->release_count is missing
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?w5NzY2FyIE1lZ8OtYSBMw7NwZXo=?= <megia.oscar@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261214105217.86899-1-megia.oscar@gmail.com>
References: <20261214105217.86899-1-megia.oscar@gmail.com>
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
Date: Mon, 14 Dec 2026 11:03:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/qxl: duplicate late release_count inc instead of
  qxl_release_alloc()
--

commit 3886627471e4844007631558788251d66d6a357d
Author: =C3=93scar Meg=C3=ADa L=C3=B3pez <megia.oscar@gmail.com>

drm qxl increase qdev->release_count is missing

This commit increments qdev->release_count in the QXL_SURFACE_CMD_DESTROY
path of qxl_alloc_surface_release_reserved() so the counter stays balanced
with qxl_release_free().

> diff --git a/drivers/gpu/drm/qxl/qxl_release.c b/drivers/gpu/drm/qxl/qxl_=
release.c
> index 2608d82f7370c..1247772fed438 100644
> --- a/drivers/gpu/drm/qxl/qxl_release.c
> +++ b/drivers/gpu/drm/qxl/qxl_release.c
> @@ -279,6 +279,7 @@ int qxl_alloc_surface_release_reserved(struct qxl_dev=
ice *qdev,
>  		info =3D qxl_release_map(qdev, *release);
>  		info->id =3D idr_ret;
>  		qxl_release_unmap(qdev, *release, info);
> +		atomic_inc(&qdev->release_count);
>  		return 0;
>  	}

[Severity: Low]
Should atomic_inc(&qdev->release_count) move into qxl_release_alloc() inste=
ad
of being duplicated here?

qxl_release_alloc() is the sole allocator of struct qxl_release, and
qxl_release_free() unconditionally decrements qdev->release_count.  Doing t=
he
increment at the end of this branch leaves the release in qdev->release_idr
uncounted across qxl_release_list_add() and qxl_release_map().

If error handling calling qxl_release_free() is added there, it would
underflow qdev->release_count.  Moving the increment into qxl_release_alloc=
()
after idr_alloc() succeeds and removing the copy in
qxl_alloc_release_reserved() pairs it directly with qxl_release_free().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214105217.8689=
9-1-megia.oscar@gmail.com?part=3D1
