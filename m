Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092589;
	b=a7ialwt7221+t2nI3HwVetYWRbEUdhrg+33eU+XWIdyaks/Nf/3W6h0DN/rvk/GGr8mB
	 XWf82Ob+F4K81j7oFeqcvgL8rBc5NZMB91dJviGqCWaGJShNj4UpnebM0zakHrAycqH1v
	 OM5VpJyRb40bZdYb4DEchpB7KxEe4nEF5XVcYUY4KAgy/x0bmoe4mQfcEE+pLKaLoeFe5
	 gMUSKAfMLiMN90eIcz4PS9YjJTMvWVTe1vMTWJnQiQ79CH83dJwPNbIlmPzG5vAOsM1bg
	 /QiSltlvePgsAxS37PuXq8SqsXmLL4HPCEsR3+qbkTioJfwlGIIdGUJHWbMN/yCVb9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092589;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jiaW09a8QdK3YZG6TjAVC88znkbyq0qDUYaVL5VhOa0=;
	b=tp2FOSx3svW2uS6mRBZr2ZDMIlwr6QVYRS1V2b2wfWCplNrtEwVlXyQWIdrNp5N2XJ+h
	 ySl91A03VbeKjmwy0MXIGHL/4o3IlBb3Oc9Hc9WkMqURJzxbawHIvUTFqIpkfVXGDLuzT
	 wojyrrQMkCvqSKpKwkLKCMhc131mEYIG3FDkS8zfbT6d1yEJ8dZkC+C5gEsXSCKPydZTv
	 m+wTMkzAMh3jahhJtE/nZwJ4WTH6nUYwRWT0l+76B9Cn+fDgAPMt4UXZEaurhd9HGdVPp
	 XzRi66eGM1rnDbOFHsiI96G0v4fNSLxhj6zR7pnuWDckRp0q4ITx4aXR/X9/JyCV2Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dVqxeAwg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64D05606A31A;
	Thu, 24 Dec 2026 06:09:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dVqxeAwg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D35561F000D9;
	Thu, 24 Dec 2026 06:09:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798092589;
	bh=jiaW09a8QdK3YZG6TjAVC88znkbyq0qDUYaVL5VhOa0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dVqxeAwgbsbL66Sb/EzN5GoNnc8fTW2rbf7v1f9j1i0fN48WXQQfHUl3x0m4ffII8
	 lgQJH4df1Sc6RtbJvJ7hSq/9cAX5NC1gZjwZUc7KIlB8bAfI0JJU3DqtC47K+g+ynL
	 kgbybAYqg9ZNRGr7pA4gUqUWICcbTnriQ+gNJudoe5UNdqoqTZnrPL9vdEHm0c4Mc/
	 1AIa/2zbUf3AxkgnPGGh0j6B1l41krV1Wf5G+xpOM6xXqnD75n3htzolEIbhZYSGm/
	 YWrvxEuH9CIpgbiq13k5lgo0pI5Qz7ocW4xsia/zrSlCqZgU5qy+g7L2dno6LKcBhR
	 fmz063C6wK/Gg==
Message-ID: <sashiko-outbox-286915@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 05/25] drm/msm/dcp: Add HFI device definitions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-5-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-5-cc623f1deaa0@oss.qualcomm.com>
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
Date: Thu, 24 Dec 2026 06:09:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/msm/dcp: Use fixed-width u32 instead of C enums in HFI wire
  structs
--

commit e9c9c061b4bbbcbab851c965188add6f94c98ea6
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Add HFI device definitions

This commit adds the HFI device-level command IDs, property IDs, and
payload structures used to query DCP firmware capabilities and manage
display resources.

> diff --git a/drivers/gpu/drm/msm/dcp/hfi/hfi_defs_device.h b/drivers/gpu/=
drm/msm/dcp/hfi/hfi_defs_device.h
> new file mode 100644
> index 0000000000000..c6c8fb556c3ea
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/hfi/hfi_defs_device.h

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
and ssr_event in struct hfi_device_ssr_info, use fixed-width u32 instead
of bare C enum types?

The width and signedness of a C enum are implementation-defined.  Under
-fshort-enums, these small enums shrink to 1 byte, changing padding and
shifting subsequent fields in the firmware wire layout.

Other HFI wire structs, including the adjacent resource_type field and
struct hfi_plane_buff.format in hfi_defs_common.h, use u32 for
enum-backed fields.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-jshekhar-d=
cp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com?part=3D5
