Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796403510;
	b=tjIt9iCSq+5uYjB1a+fjxvraT+hpF8xaIqFAgyJ4cKfgoJo0wCAnGFLqe9SoyY2MoQ2d
	 ljMAHseDHsDgqNuHSppb2BECexiIQAOPo61f/IycdFwK58vEAZt3wbzIw6Xy9W0U+yGPz
	 49JvhsvYYrM8+zb2kSRpERMhGM7nBgngaAE5oIrM4Uff5CX5Vf+V6/aYMrSoOg+k+2+s0
	 KmUdgerA2zAw8wCdI6nfZNh8YFAqcxI9yvTntvnmRdJbzGrQwD23R+4n2k2VlyqeLrJL7
	 VO2bM3hMlroLwxJM1UwCcrJSMSjBa/oZR/oH9Ts2CHq1tJXzvHMilsQiQsqA03TPa6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403510;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=RbBldw3o8i6bkbsP0lKMQzEIkV7QKcor0YW1X5GFXuw=;
	b=ul/lUF6KzLNNza+8+HBJZst/765+aDI0lzJbMJhpS01cka+z486RCiuc/9Hg9FGwZ0Zp
	 q2KsYFVT/JVHNxFhtzYQoAZwD6tF5ofGWL+gxdMUMkczjz4detYUWqOulFItjSvIU9pf3
	 rPsD2MPLg6lFmPfWzeQuOhi+8Zzgr6MARlvQfGXPxQ2rY+2jYi81AIzz5E5z2idUhXxUV
	 CK3Tl3elAjccsEHoEDLhVCpd+8jGSj9FSjcw/7lfITC9bX+6/RicbAM6T0i87ESageqT/
	 oeJq2hZWy1XSl/0bCSltm+3KATSu6mwYKrYPCScjAnzahkpvMjlRMcz0IYfK5ssuEGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LIq3T+lb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CB53606A6A4
	for <virtualization@lists.linux.dev>; Fri,  4 Dec 2026 16:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LIq3T+lb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0E821F00A10;
	Fri,  4 Dec 2026 16:58:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796403509;
	bh=RbBldw3o8i6bkbsP0lKMQzEIkV7QKcor0YW1X5GFXuw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LIq3T+lbXtLzkdAK97HWwTxNSFTFc16Mhf583sR/4GcXOyUbW6LgtMOFARWGkicvC
	 09N7cuzc74MomlAFfVnFiQzp3kLBDDEkhab/8bbtdXzB9A/nS3MyLQT22gtlj2PnhB
	 nyl06td2t/Bs7tbkuCvhhXRBkBNwkahkRZ0vVP/GfWl/Xqitc/0ULdzVqLr4RZTiEj
	 meNY9xR2gbwPvOASNLEutDQKmlfZ1odUdsYIOG58C7mdza95JgSqi7afkhESu4XWB2
	 kOFf2i94jijSL59BOfugF2Nm+So/iBPYO5iHzgJaSPXdGI8URU3oJ/f5aSyjBoTcGh
	 qBAhFQePGb9eg==
Message-ID: <sashiko-outbox-250250@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] vsock: avoid narrowing the receive queue length to
 int
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ryosuke Iwahashi" <ryosuke@ikotaslabs.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <CAN2NGG68dKx9L5sezmDhBNizJVAMGUPEnY0S78---NLRa-frUA@mail.gmail.com>
References: <CAN2NGG68dKx9L5sezmDhBNizJVAMGUPEnY0S78---NLRa-frUA@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 16:58:29 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

> For virtio stream sockets, vsock_connectible_has_data() returns the
> number of queued bytes as an s64. If the receive queue grows beyond
> INT_MAX, vsock_connectible_wait_data() can narrow that count to a
> negative int. Its callers then report an error even though data is
> available.
>=20
> Both callers only test whether the return value is positive. Return
> one when data is available, preserving the zero and error cases.
>=20
> Fixes: b3f7fd54881b ("af_vsock: separate wait data loop")
> Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CAN2NGG68dKx9L5sezm=
DhBNizJVAMGUPEnY0S78---NLRa-frUA@mail.gmail.com?part=3D1
