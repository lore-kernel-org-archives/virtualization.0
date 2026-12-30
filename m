Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611833;
	b=esx0HBeW4xB1mQDC0GOPW3P3/5eENb6XMkSRuoHbWrDBx/+QZSjvAeBTTFPARXwZ1dIo
	 FRt5Sb/Id9hxOScOQ9kghiGSurNavT1/bP6O8aC1CLgq9DiMGxWy6NuyEpPAJ5MxxkgD6
	 Kablry4fHfFglFMspEKwcWrCfHoANzsTGDI0RWNJwAurxem4+WMhcQ9Z6XkP4p3y8T6S5
	 nUxR/lILtMUXs1wrKxl03LN1dnMsBrPkmG8huTwHDxq1HoLVbkK44o88BZBuhk2na5K40
	 LuSyHnx0h1cC0QwZAJQEcDQZJFSfEblvlV3VVB0bTPtLoO9/kaK9XkqnvFekI8UX4mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611833;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aejd6b0Qr5Q5Wsn23WjtAGLWleE2aS3+9ZBOUQsHows=;
	b=QVW6OJ7k1ZuFpcPqCYCz9fbFhOVRM+bePVq/yy5LxVyJFl4mkUZ0SgqS3ka/hzFKyOe6
	 Hgh1Hz6QRT7G8UGeDok3Eus7AHdSQtJl9Hqd2S3HsiBYF90jsqtBsaPYc3SuRspS50+rm
	 kOuJIVo45AuIHlH3g2rE+eKl1eIoIJu8ikctJY3X4VntZMwtUU2tNs899iy5QzHboM2Lu
	 1wfeamKu2+R4LaCFlnQ3rQVTY+Do8rNKpIslXpS7MpIb+HtFd+xBT1Fsf5vwdu2mGqokX
	 Iiscvx3/4BCCxbowm6vz/q8hu8blk7Rc85vMOv/DkT6EUDI+S+6eVcoyNDCe2Wxhzvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=czw9LQqe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0069606A683;
	Wed, 30 Dec 2026 06:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=czw9LQqe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1B801F000D9;
	Wed, 30 Dec 2026 06:23:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798611833;
	bh=aejd6b0Qr5Q5Wsn23WjtAGLWleE2aS3+9ZBOUQsHows=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=czw9LQqeWFyTYjz+yaJYts3tIq2IMd6b4XkFXoUn3uhwttpkyjXkWx6JuhzcMU7F0
	 SnJCibF4cyKC2kOalhP1ICaCutpLKGWmbu3yCEyWeafuWRKHOS5MG6ovEDXkye7VDq
	 DDPzcP8YM6Rlhz6J3Cn0pZBqB8OhRTGsfVZgcF3c10AUyANMsBRQE5yfZ5Vdw4m3sl
	 6WsABZMHZ+YaEuA4nXURXNGtYZmoMxIdTa896HY+5YVm3FtIRDs9qC/nbgqkiBUY+L
	 O2ed3a+CDzAdX0HsdJB+/aa/lmNeZtPQyQ/k+uIzPgkf09WSJGOaugdVfolopUghoC
	 za1Eogcjgw1kw==
Message-ID: <sashiko-outbox-292343@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 05/25] drm/msm/dcp: Add HFI device definitions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-5-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
 <20261230-jshekhar-dcp-v4-v5-5-a036104d5bbf@oss.qualcomm.com>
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
Date: Wed, 30 Dec 2026 06:23:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/msm/dcp: Use fixed-width u32 instead of C enums in HFI wire
  structs
--

commit 5f5b981622be21e08173308c6575df2698d41009
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Add HFI device definitions

This commit adds the HFI device-level command IDs, property IDs, and
payload structure definitions for the Qualcomm DCP driver.

> diff --git a/drivers/gpu/drm/msm/dcp/hfi/hfi_defs_device.h b/drivers/gpu/=
drm/msm/dcp/hfi/hfi_defs_device.h
> new file mode 100644
> index 0000000000000..c6c8fb556c3ea
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/hfi/hfi_defs_device.h
> @@ -0,0 +1,61 @@

[ ... ]

> +/* Virtualized display-resource configuration. */
> +struct hfi_device_resource_config {
> +	u32 disp_mask;
> +	enum hfi_device_res_state vm_state;
> +	u32 resource_type;
> +	u32 reserved[2];
> +};
> +
> +/* Subsystem-restart event. */
> +enum hfi_device_ssr_event {
> +	HFI_DEVICE_SSR_EVENT_START  =3D 0,
> +	HFI_DEVICE_SSR_EVENT_END  =3D 1,
> +};
> +
> +/* Subsystem-restart information. */
> +struct hfi_device_ssr_info {
> +	enum hfi_subsystem_type subsystem_type;
> +	enum hfi_device_ssr_event ssr_event;
> +	u32 reserved1;
> +	u32 reserved2;
> +};

[Severity: Low]
Should vm_state in struct hfi_device_resource_config, and subsystem_type
and ssr_event in struct hfi_device_ssr_info, use u32 instead of bare enum
types?

HFI payload structs are copied verbatim into firmware command buffers,
where C enum width and signedness are implementation-defined.  Under a
short-enum ABI, these fields shrink to 1 byte, shifting reserved1 and
reserved2 in struct hfi_device_ssr_info and breaking the wire layout.

Using u32 keeps the binary ABI explicit and matches resource_type and the
other HFI wire structs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-jshekhar-d=
cp-v4-v5-0-a036104d5bbf@oss.qualcomm.com?part=3D5
