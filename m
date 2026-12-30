Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612790;
	b=WucgU9NK4/Qek3+yZ/wWvBGIGimSC6nEV/pCb34tIvbXFLs9JlzmrDWuNKm/RG1smXHD
	 v5jEPbUbobVAYKD1gonjGcY0+d14iZxCcJ3SNAJ45LDt4qggFogASe89n4BFm+KasMeQk
	 Cz24hmL4NZHNEGOCJ6Ke2e//JWGR0j6pHmejqdJFo6NCkPIl/VNOX+YzAqc2dBNkoNj7Z
	 5PBXW2pcTnb24BSE/oPafm57SpDB7SrRweWT2samOdMOWQm26E56K+r4BUBRxl46CGgaV
	 5Lom2Ib37/4rK0MgifavyqzaXon41lx89lUBAtU1cFWg3dqRtp42aS/l/56vSw3SHXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612790;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OzSW0P9slRTDLmUDOfADhEEgMoRQsTNmvDL/utvSBzU=;
	b=Y4P5tT5dyiBBOBAikyF9Gnbd17JwiGSs6e5BPWkIiIE540Jc0S7mldORECkEm5T7I+sU
	 K9gvZ7YQns8/pcXSpH8EIPFx6mVN585+cPicBDouuKi6YB+R/jBtQmJRfaNtenHTA3otM
	 ekHFTBotet24xLcfXWBvHzWJsTxdbT5LPO8lZzmBseOt0q+/zY16kVizHHjuWEhIKfKqK
	 dDw0Gsi13NrpADJcCDbyDRWfuVsrnJOK36lElYVS26U/P7EFC4KhnKLeUBLg20yA/asEJ
	 Vhz5VlBQcjJdkOF6G7ODCjNd0YNIuj7mjBEYfRdhibvOR4n8q3pF8PPhPz9hmiVfvFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JEPZJInB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 263DB606A31F;
	Wed, 30 Dec 2026 06:39:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JEPZJInB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47B5B1F000D9;
	Wed, 30 Dec 2026 06:39:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798612789;
	bh=OzSW0P9slRTDLmUDOfADhEEgMoRQsTNmvDL/utvSBzU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JEPZJInB90ZhbgOr7oxxPGOTeHGjEx3myoyzQPpGFgp9dPag37uTO4pS4pBsT63oR
	 0MHyvQHA7j4NhtjviZHQ98petRnygK9N2b/PTmBwekgthG5abylNiINNwvJeZgohag
	 7BrxN4IhFAdi9GlOWbNm4W1UiSvwT7Yi33y/sTscfmS6i6gkzimvG/3SSsMdu87Wkn
	 SBlUWogzqb/NdbxYHe5DSKmMInAcasNFf5BbSRK4ThqhEHSHK61k4lSm9gXUBKdGjf
	 RhDLysLc5FOLpMs2b/1kaxpxBUwxyQ1JDnTEwhyNIREUUbefPPw1wUJKjIyzLZAyf0
	 JKulKH944jwTA==
Message-ID: <sashiko-outbox-292371@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 23/25] drm/msm: Support KMS backends without a
 display IRQ
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-23-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
 <20261230-jshekhar-dcp-v4-v5-23-a036104d5bbf@oss.qualcomm.com>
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
Date: Wed, 30 Dec 2026 06:39:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/msm/dcp: duplicate msm_kms_init() leaks workqueue and
  kthreads
--

commit a408558085016a6b9b8e0b46e4b537cdac34990e
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm: Support KMS backends without a display IRQ

This commit changes msm_irq_install() to return 0 instead of -ENOTCONN
when irq is IRQ_NOTCONNECTED, allowing KMS backends without a host
display interrupt to initialize through the MSM DRM framework.

> diff --git a/drivers/gpu/drm/msm/msm_kms.c b/drivers/gpu/drm/msm/msm_kms.c
> index 9fa770db7a480..5b57f2ec77a8c 100644
> --- a/drivers/gpu/drm/msm/msm_kms.c
> +++ b/drivers/gpu/drm/msm/msm_kms.c
> @@ -72,7 +72,7 @@ static int msm_irq_install(struct drm_device *dev, unsi=
gned int irq)
>  	int ret;
> =20
>  	if (irq =3D=3D IRQ_NOTCONNECTED)
> -		return -ENOTCONN;
> +		return 0;
> =20
>  	msm_irq_preinstall(dev);

[Severity: Medium]
Does the duplicate msm_kms_init() call in the DCP driver leak a workqueue
and pending-timer kthread workers?

In commit "drm/msm/dcp: Add DCP VirtIO driver", dcp_virtio_probe() calls
msm_kms_init() before registering the component master.  On component
bind, msm_drm_init() -> msm_drm_kms_init() -> dcp_kms_init() (commit
"drm/msm/dcp: Register DCP display pipeline") calls it a second time:

drivers/gpu/drm/msm/dcp/dcp_virtio.c:dcp_virtio_probe() {
    ...
	ret =3D msm_kms_init(&dcp_kms->base, &dcp_dpu_kms_funcs);
	if (ret) {
		dev_err(&vdev->dev, "msm_kms_init failed: %d\n", ret);
		goto err_hfi_deinit;
	}
    ...
}

drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c:dcp_kms_init() {
    ...
	ret =3D msm_kms_init(&dcp_kms->base, &dcp_dpu_kms_funcs);
	if (ret)
		return ret;
    ...
}

Because msm_kms_init() allocates kms->wq and MAX_CRTCS kthread workers in
kms->pending_timers[] without checking for prior initialization, the
second call overwrites those pointers and permanently leaks the first
workqueue and kthread workers on every DCP probe/bind.

Separately, if msm_drm_alloc_priv() or dcp_component_register() fails in
dcp_virtio_probe(), err_hfi_deinit does not call msm_kms_destroy(),
leaking the same resources on probe failure.  Removing the msm_kms_init()
call from dcp_virtio_probe() would avoid both leaks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-jshekhar-d=
cp-v4-v5-0-a036104d5bbf@oss.qualcomm.com?part=3D23
