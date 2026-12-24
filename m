Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092547;
	b=Y85LexI451eh94TqXZINVmFkmfMsJKl5Uo4PBFcrB7HLGdPBRvNo6cnyobpILiEjqeji
	 ZDcUHXUKl91o2xFReep9uEX8FbEhiZMfzgihvKYkyIfWaVd3Utvs2k6aImGJ0wqmXvLF9
	 g+jXQCBsgn8KGR8RlEIIBw/JL8Pdk8V+tP9qK6M89ORSgIgcEm2WQoSoKEQYmQ6UNHJFN
	 trWA5vRg/D9QJW3IMBJAr3TfEshenMVsdqPGjdpXP0SJ/YAd4GbnnadTF4K6v4losoFmx
	 QwUjjS7enfk8ZP4BjAMwfZbUc8MFwc6/zy7ItPoix1IV1vzuL0yhSHOi8j/RVIibP+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092547;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0o2iH7Yln0teLBd75UQpIk1EAA1eA+wTVYN3ZjiXhew=;
	b=OM2aNhqsTD1zFRqQfHqBd4S55+eP6e6f60SPBsf2uhfJ+nRzh0L1DmXTIJGiVexW9iNo
	 Ytcd7HLX6i9E/tNi+sGFU3biW9HPmPAL3C1kXDJmHw8v1/igMUALXRIim8NMWcI092KXh
	 9809iL0BlTzHr76Bep2jdC1DY3m9b6n7meWDXJfl6/p6mTDsRD8y6zRsfKehRPMMB27Pc
	 B7IqcGt7ymEVCD2HPI4sOKL3p1iKlxUJFT6PRQGuiu8TiS6T2W4Z+W1oTCLKwhyBmrCFL
	 GShnKu3aHNMUveT47rDpaCAmP/IpSrFPRHRwBYzjUZCN3kVTTbL50b0TRMkXk7E1CoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=La58EgDP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF4AC606A31A;
	Thu, 24 Dec 2026 06:09:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=La58EgDP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3DD81F000D9;
	Thu, 24 Dec 2026 06:09:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798092547;
	bh=0o2iH7Yln0teLBd75UQpIk1EAA1eA+wTVYN3ZjiXhew=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=La58EgDPQl/Osmaw3R2G3SjmKjFycusby2wbDgEe17uQAolRtQAIBe++sYQApX9+0
	 Phlvckyj7j6ZNy2amkbQDWVvHRdGC6CfbMg3T07jazYwDWHBxG8lwOHDPxqKK25BHd
	 OkLM05VKM2CzZWbeRilXyj/y7JIEKnhJ05K9K2tXbq1hF7ze6nKcHzFQ+86XAFwMHa
	 RMp3jzwUbEjlImbfE2Knnnp+0dCliWGLhNFwgM+TcVYGOux51caOJvKrcuk+CviO8s
	 Eguc6H84f1z5nn8SWb6A3Gqer/31XqrB1FnBoc5hzKWVI0ikfhxJuc8I3CpmshH9l6
	 mNyfvawQqLoDQ==
Message-ID: <sashiko-outbox-286912@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 15/25] drm/msm/dcp: Add DCP encoder
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-15-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-15-cc623f1deaa0@oss.qualcomm.com>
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
Date: Thu, 24 Dec 2026 06:09:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/msm/dcp: dcp_encoder_init() duplicates
  drmm_plain_encoder_alloc()
--

commit 36a276ba0cc23f658b23122d70e71cab3c993a3f
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Add DCP encoder

This commit adds dcp_encoder_init() to allocate and initialize a managed
struct drm_encoder for connecting a DCP CRTC to its output bridge.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_encoder.c b/drivers/gpu/drm/msm/=
dcp/dcp_encoder.c
> new file mode 100644
> index 0000000000000..e7a64c960bdc9
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/dcp_encoder.c

[ ... ]

> +struct drm_encoder *dcp_encoder_init(struct drm_device *dev, int enc_typ=
e)
> +{
> +	struct drm_encoder *encoder;
> +	int ret;
> +
> +	encoder =3D drmm_kzalloc(dev, sizeof(*encoder), GFP_KERNEL);
> +	if (!encoder)
> +		return ERR_PTR(-ENOMEM);
> +
> +	ret =3D drmm_encoder_init(dev, encoder, NULL, enc_type, "encoder%d",
> +				dev->mode_config.num_encoder);
> +	if (ret)
> +		return ERR_PTR(ret);
> +
> +	return encoder;
> +}

[Severity: Low]
Can callers use drmm_plain_encoder_alloc() directly instead of adding
dcp_encoder_init()?

drmm_plain_encoder_alloc() in include/drm/drm_encoder.h already allocates
a plain struct drm_encoder with drmm_kzalloc() and initializes it via
__drmm_encoder_init(), returning an ERR_PTR() on failure.

Passing NULL for the name also lets __drm_encoder_init() generate the
standard default name instead of formatting "encoder%d" from
dev->mode_config.num_encoder.  With no driver-private state or ops,
callers can use drmm_plain_encoder_alloc(dev, NULL, enc_type, NULL).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-jshekhar-d=
cp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com?part=3D15
