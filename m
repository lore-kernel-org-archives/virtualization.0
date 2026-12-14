Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240639;
	b=rt2Xzc1P3ZvPoQWjVd3jMxpJyWf9MVHwpQSQC9JMPB4InqrN+eM5izZ1QWIZeogqW3lZ
	 7jkYUWBIPH747B5w631sA/UHCWK9ABPFuxalqPEoQnCZm19y6iesX6X3vlVYbLKGiaYPk
	 CRjLDi2gQOJeDcpXmMSfwVyuC2p91kXxAHsaFfxOThbD2jYXoLDLyw18IAzKXsBDS+jRm
	 6w77J/AG3FsVjNqLLrYwne3OVrBIKUmxwTFKjuv0Y0zOrDhOD0OqwsSxcIXk15iURPPE3
	 WTu9FtliOtPsNa30KgcNgdcANWsiy48pZR4Hhrc7KnQOrNUIGOJteLn+OhKdrv+9f9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240639;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/QDZsQVyq8UEPDCWW+Wqxsu8E9CxxXvPEsKP+6pGAxY=;
	b=PAzhj3KYDOD8TZnXa7IJpmSImUidBsOGmR5ekgTHfJngpT1r8lEHU4zHl4WRit5T2pY0
	 MVjNFS4mMIirz5DA8acEuzZhbpXQCrNTVNHDRMbNfKloAZx3JOEjWo1Sw8G0T9Ilbo5SI
	 PQ3/NUEVP7HmwMVTZowlBVFcpAYtKvpjL7eIvRyBbCdTRYIjshrRjN3bpgWIr+VndykYM
	 61iilDdDnt/t1HQbYUXpfFfAaI/0yBdGFwtZYWHBIJNLof5RT/+EskIQev/xAphPk/ZPy
	 xcAldIlcOWgfpOUSAkX30G4b3oamjuPSKTprABuUwlH212ShZYf31KAaBAugRUDlvAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OB/Wb2oZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B2E606A329
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 09:30:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OB/Wb2oZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ECB41F01563;
	Mon, 14 Dec 2026 09:30:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797240638;
	bh=/QDZsQVyq8UEPDCWW+Wqxsu8E9CxxXvPEsKP+6pGAxY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OB/Wb2oZ4ULD3CD2gZ9TM7NNryb4+xeRv9jfZ9w/07R8iZyDzPk3qviixziP/eUw6
	 dUF/Cs+69femGuTbH1y1/p15veTb5LqOM6u8g7XR05oa8pzRrWBO1OhgpxmzMTeIDx
	 I3tP8alR4w1bztb6fpfyW44uTm31k2b+hBaDBT23JP/OqjY2T4sokCGHGGyac2Sd3W
	 2CRc/Ch2sIwucvEQ30zWwohgLR+clOTPmFlb/3igFJ63/3qEY9UpHGwhCDiMy3r/X1
	 +lY7AEJefSEwdX/WgB/D3WgA3Js5YNZauTDh9rb0TlTdnfNCRcycbOmLzNrYGPHGeU
	 c2c+EAEUCuPig==
Message-ID: <sashiko-outbox-268183@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm qxl increase qdev->release_count is missing
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?w5NzY2FyIE1lZ8OtYSBMw7NwZXo=?= <megia.oscar@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261214091815.82054-1-megia.oscar@gmail.com>
References: <20261214091815.82054-1-megia.oscar@gmail.com>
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
Date: Mon, 14 Dec 2026 09:30:37 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/qxl: Fixes trailer cites wrong commit f64122c1f6ad
- [Low] drm/qxl: duplicate late release_count inc instead of
  qxl_release_alloc()
--

commit cf4cac5d71df173eb912ebda539b7d11a36b7194
Author: =C3=93scar Meg=C3=ADa L=C3=B3pez <megia.oscar@gmail.com>

> drm qxl increase qdev->release_count is missing
>
> Due to the lack of an increment, qdev->release_count becomes negative
> after Log Out from WM.
>
> Fixes: f64122c1f6ad ("drm: add new QXL driver. (v1.4)")
> Signed-off-by: =C3=93scar Meg=C3=ADa L=C3=B3pez <megia.oscar@gmail.com>

[Severity: Low]
Should the Fixes tag point to commit 5f6c871fe919 ("drm/qxl: properly
free qxl releases") instead?

Commit f64122c1f6ad ("drm: add new QXL driver. (v1.4)") predates
qdev->release_count.  Commit 5f6c871fe919 ("drm/qxl: properly free qxl
releases") added release_count but only incremented it in
qxl_alloc_release_reserved():

  Fixes: 5f6c871fe919 ("drm/qxl: properly free qxl releases")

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
Would it be cleaner to move atomic_inc(&qdev->release_count) into
qxl_release_alloc() after idr_alloc() succeeds, and drop the caller-side
increment in qxl_alloc_release_reserved()?

qxl_release_alloc() is the sole constructor for struct qxl_release, while
qxl_release_free() unconditionally decrements qdev->release_count.

Keeping the increment at the end of qxl_alloc_surface_release_reserved()
duplicates the accounting and leaves release_count unincremented across
qxl_release_list_add() and qxl_release_map(), where adding error cleanup
via qxl_release_free() would underflow the counter.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214091815.8205=
4-1-megia.oscar@gmail.com?part=3D1
