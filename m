Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797817138;
	b=eP+z6bWr041fUzn/4/eXVRX1ZfUgx1624g7ZzXcMexFSfoEzI4NC3sZB+sxlOx+R6xBp
	 5xrHnedukIMboDiEeoWtIHlbIhsN5aRlLpX8zuAvDyPWRbagEGBgqdc8yqA7KZfdc/ase
	 Pdq32BhgICmjUwKbiv+syHTV6UhaneS84zT+cna1dJdfsN8ngSQNuzQSw4IeAFDrmo9LF
	 T2A5BHT8cgjwC4j112k3e2jy1t/OwmlNs8MJXnLKBPzmrJzF80RDSt8C8TSiXCjjPQMBL
	 O2J1TK02X656xwmQ4/VpXDqhFAG5lcSm6pjofF2eCB0c80jqEwasQERkLm5X3jBCrZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797817138;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PQS5qHtxyI0DA/nxqa56ZStYB870d2L5qNNaCXbD+oA=;
	b=GETM5balfL8Hm6GnZp4zQVFANmlPfHZFX5lYwyeLhQ3fxRs3oyKIgmYAp2+Jy14/eJYi
	 N9lnmBeQP/xNo7fXZaEc0qkgPWrlPe3K1qDR5+C3VDIAWsMZN3Aj+kV398wsZv4vsDT+w
	 Pulh9o8c7T/o3VJfaeLlTuhB5t0E+dKq+fKSYaYQhk2zHbl8JoyGz3xsj+AoSEthACttq
	 zXFltup9nsrfCbb8nYUANOVUmEquO4QXCMNlIustMfKriabSPVU7jlnMmcgDpK0EtHpir
	 d17TPTP06/i8fotto5nHE6Xk2OL+T+5/7kG6ZTNOILPF49HikL4ASKDgMLufdXS21MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M98nh3jB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37DFE606A31A;
	Mon, 21 Dec 2026 01:38:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M98nh3jB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95B451F000D9;
	Mon, 21 Dec 2026 01:38:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797817137;
	bh=PQS5qHtxyI0DA/nxqa56ZStYB870d2L5qNNaCXbD+oA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M98nh3jBmYOApKdZgfE+fK6Df2aJyXsoi1y7jmPkOJCcamGgxywYmX6P1SDckfUO5
	 glJG8KN/+unqQILWGJyDMC/CYD/YfSOl3QybObInHtXybY1ylIl/Iju0uyJgh5ZRC3
	 qFEX5BGGvYvpabWiYZTUxU1w3tt0Wa4i22OoRCWsiCoB2o0hEAV1T+8H98VM6WPI56
	 +ENmeSQ6FaNazMSThMOkItZgLR877wBWWI+JMBe/Uru5tlY7cOw1VOrpcvtmvFM33m
	 SsnP6FzTegDcd/TIaD2pxq7ZVKXCy15Fwtn0g/rbsHry7vIGUxN6SK1wZRhps/ZUKW
	 MD1SCpKgCyLKg==
Message-ID: <sashiko-outbox-280834@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v36 12/16] ALSA: virtio: retain control payloads until
 completion
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>
Cc: linux-sound@vger.kernel.org, virtualization@lists.linux.dev, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261221-fix-virtio-snd-recovery-final-v36-12-7d78a4654466@gmail.com>
References: <20261221-fix-virtio-snd-recovery-final-v36-0-7d78a4654466@gmail.com>
 <20261221-fix-virtio-snd-recovery-final-v36-12-7d78a4654466@gmail.com>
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
Date: Mon, 21 Dec 2026 01:38:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ALSA: virtio: virtsnd_ctl_msg_alloc() inflates page order for
  large payloads
--

commit dc3fd146616f14cefad0f0a9ba9b304d87294d3a
Author: Joonho Lee <mynameisjune111@gmail.com>

ALSA: virtio: retain control payloads until completion

This commit moves control request and response payload storage into
struct virtio_snd_msg so the buffers remain valid if a waiter times out
before the device completes the descriptor, and updates the mixer and
PCM callers to use the message-owned buffers.

> diff --git a/sound/virtio/virtio_ctl_msg.c b/sound/virtio/virtio_ctl_msg.c
> index 6093298cdf5ac..07df43f923f55 100644
> --- a/sound/virtio/virtio_ctl_msg.c
> +++ b/sound/virtio/virtio_ctl_msg.c

[ ... ]

> @@ -85,20 +161,85 @@ void *virtsnd_ctl_msg_response(struct virtio_snd_msg=
 *msg)
>  struct virtio_snd_msg *virtsnd_ctl_msg_alloc(size_t request_size,
> -					     size_t response_size, gfp_t gfp)
> +					     size_t response_size,
> +					     size_t request_data_size,
> +					     size_t response_data_size,
> +					     gfp_t gfp)
>  {

[ ... ]

> +	/* Reserve prefix alignment slack before the first DMA region. */
> +	dma_buffer_size =3D alignment - 1;
> +	for (i =3D 0; i < ARRAY_SIZE(sizes); ++i) {
> +		if (!sizes[i])
> +			continue;
> +
> +		padding =3D sizes[i] % alignment;
> +		aligned_size =3D sizes[i];
> +		if (padding &&
> +		    check_add_overflow(aligned_size, alignment - padding,
> +				       &aligned_size))
> +			return NULL;
> +
> +		if (check_add_overflow(dma_buffer_size, aligned_size,
> +				       &dma_buffer_size))
> +			return NULL;
> +	}
> =20
> -	msg =3D kzalloc(sizeof(*msg) + request_size + response_size, gfp);
> +	msg =3D kzalloc(sizeof(*msg), gfp);
>  	if (!msg)
>  		return NULL;
> =20
> -	sg_init_one(&msg->sg_request, (u8 *)msg + sizeof(*msg), request_size);
> -	sg_init_one(&msg->sg_response, (u8 *)msg + sizeof(*msg) + request_size,
> -		    response_size);
> +	msg->dma_buffer =3D kzalloc(dma_buffer_size, gfp);

[Severity: Low]
Does packing the alignment slack and headers into the same kzalloc() as
the data payload inflate the page order for power-of-2 payloads?

virtsnd_kctl_tlv_op() previously allocated the TLV buffer on its own
with kzalloc(size, GFP_KERNEL).  With the combined dma_buffer, a 4 KiB
payload jumps from order-0 to order-1 (8 KiB), and a 32 KiB payload
jumps from order-3 to order-4 (64 KiB, above PAGE_ALLOC_COSTLY_ORDER).

This doubles contiguous physical memory usage for power-of-2 payloads
of at least PAGE_SIZE and increases -ENOMEM risk under memory
fragmentation.  Allocating the variable-size data payload separately
from the small request and response headers would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-fix-virtio=
-snd-recovery-final-v36-0-7d78a4654466@gmail.com?part=3D12
