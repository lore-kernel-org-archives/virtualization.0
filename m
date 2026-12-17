Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501481;
	b=lJP6Ehw0/PRERYv036uYc8M+GJ1fPrVqJS46ThX+RsJi78eD7F5BJQOd12jquopoFwA/
	 02JQW/zNhVOktTs+V3PBK6PgJ2kgkHbDeOhboTWDU+q+LMoPL4mAdcZfAIcZ0kSxhbSFC
	 FUDc2IAf2z8BQQZ515ykwW+6gbTCyemk6iBsGq9jo5XZp8+txczY1e1WozJAqaYTRhjfh
	 QrbdGkHcGv7AfEWwxphBgcQf5rW+LGobces+sXbVq1UFelDqPWMyi+sq0NsXXeyBeKnpN
	 nSKg9qlMaWQGO46EV/tcKEEWMRPmxzg6wfPEngUej7XzBkiMEBCEyyOmK5WjYV9D1kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501481;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8m1O2Q06Nh2zhWFzao9D3JpM2KhvIUvc0bxX1f2OVz0=;
	b=wjVI+zpN3Nb01EjBnUnJa1og4h8eSMMKaUvRgFmlAf/BwnvC4UEz6PRM+ud28+fXOTc5
	 FlshpmJ8bC5HlDLdGIjg/tAev5Awy8svGOA80rMWbb65rmn2jtm/d7F/qKuU8VL591KLo
	 3Y/4zDJDBJarJ8Wyuq0r+1d5KWS1yo9v761erKKV4YjltC1P/sr1gU/Wx+HgEpt+2YVxU
	 nz0UcSlRbGB8j0orNoatv1YdDMCDEtA61H8LcRNEbneMaOWWibI6BjODeep3AV1brt7ES
	 hcHcVNY5Ax8rX6gNDIPr/crKOgY5L4riEn9/MUfG/poi8yQ/RtQlhAlsYp1aMEuhulA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a846PMOH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD6A606A31D
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 09:58:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a846PMOH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E0951F01566;
	Thu, 17 Dec 2026 09:58:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797501480;
	bh=8m1O2Q06Nh2zhWFzao9D3JpM2KhvIUvc0bxX1f2OVz0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a846PMOHW6iOg6Sd2HNOgI0nAAOIEiPF4t7EeGIOOjZDhtblr+dsXawW1ou/lDDgQ
	 a+/MPYtef84Puv5UhTExz+L87yUK/CTIObUQLt94ioCoAFsTb2AvMLOhMVAo4aQePq
	 Hn6DIplMYdV+Sb3+Y+LRMp0XnYeltp29jQsKTZ2tqE3urBsiplKfjBBd5RbBCSXJS8
	 J6OMWMjncmKEjvih4x48XHqWxTOtYW8Y1pUYHluWCuUpLkx5GUlQdiGhWe6lgXw5NZ
	 2xAeXUQIE7HT/RqHM0lDL9AvVayeLjU7IckBf4VBQMgEBhaR6Ts1jm7EPGChbFwC0k
	 sxz5BOjpjwBDw==
Message-ID: <sashiko-outbox-274946@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 2/2] drm/ci: uprev mesa
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vignesh Raman" <vignesh.raman@collabora.com>, dri-devel@lists.freedesktop.org
Cc: linux-amlogic@lists.infradead.org, amd-gfx@lists.freedesktop.org, intel-gfx@lists.freedesktop.org, virtualization@lists.linux.dev, neil.armstrong@linaro.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261217094916.3260449-3-vignesh.raman@collabora.com>
References: <20261217094916.3260449-1-vignesh.raman@collabora.com>
 <20261217094916.3260449-3-vignesh.raman@collabora.com>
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
Date: Thu, 17 Dec 2026 09:57:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/ci: drm_virtgpu tests listed in vkms-none-fails.txt instead
  of skipped
--

commit f8129d17e5f4ca2efab6c4ce6d023b8f295ffeb8
Author: Vignesh Raman <vignesh.raman@collabora.com>

drm/ci: uprev mesa

This commit updates the Mesa CI revision and container tags, adjusts
disabled CI jobs, and refreshes the DRM CI expectation files.

[ ... ]

> diff --git a/drivers/gpu/drm/ci/xfails/vkms-none-fails.txt b/drivers/gpu/=
drm/ci/xfails/vkms-none-fails.txt
> index 029bd4956e859..a5ed963da2812 100644
> --- a/drivers/gpu/drm/ci/xfails/vkms-none-fails.txt
> +++ b/drivers/gpu/drm/ci/xfails/vkms-none-fails.txt
> @@ -1,3 +1,7 @@
> +drm_virtgpu@drm-virtgpu-3d-transfer-from-host,Fail
> +drm_virtgpu@drm-virtgpu-context-init,Fail
> +drm_virtgpu@drm-virtgpu-execbuffer,Fail
> +drm_virtgpu@drm-virtgpu-get-caps,Fail
>  kms_cursor_crc@cursor-rapid-movement-256x85,Fail
>  kms_cursor_crc@cursor-rapid-movement-32x10,Fail
>  kms_cursor_crc@cursor-rapid-movement-64x64,Fail

[Severity: Low]
Should these drm_virtgpu tests be skipped via ^drm_virtgpu.* in
vkms-none-skips.txt instead of tracked as expected failures here?

vkms-none-skips.txt already skips other driver-specific IGT suites for the
vkms:none job.  Listing drm_virtgpu in vkms-none-fails.txt keeps running
virtio_gpu tests on vkms and will cause vkms:none to fail if crosvm or IGT
behavior changes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217094916.3260=
449-1-vignesh.raman@collabora.com?part=3D2
