Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798550318;
	b=qyAOKDUJcCilJDPXgqHfTaWTlTyg4ue0Ok8vFidmvf6jUlKH/1FfPYOIejlhbTki2N5O
	 u3Jwn0+hcKlAWZAm1O/hiW1o9gsuJl2qstMQoW7vT4gABx5TbIFbCKYlYzUahMY2l0pui
	 cQUhAwjBoZWEvhI7k/87CJzyHkhj0j5g+wfXyU9RflYLrcWIQQwTTtluz64vnkQPejPZD
	 unedsKBW066pVZd5BndTHBIwao3lB8BtEPG12MjP2juavOw2HNc/oFMpllZBcQ4iaypHP
	 P1xyn5agl7GA7wh3nmz5E84BMtIFPUTRypyaAv7uE02kNgnheNp/oD/GXOEYALtMz+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550318;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L8SN5sQq+7FMMMNzu1tWhQ8wjlirI9/oJ44rG4r8phs=;
	b=0sg7pasrtDlXwUv4BHVAZCmKxmFFBrue8ymFqD5b9XzWOltsC0RfyAy+2IPr5IBQSSRn
	 8K28Xvmz61vSSMOwtUlrXd/xPFDNMZPUsbanOcKBmJdN7rTjpSLxch/5AHuvvgHWR8UiJ
	 69tDjCAjk8OiCW1dZr+EhMh32CDY3wnzccdsvuHRqq0PDN1QD4qmc1z6F/wVUwIDWzpzm
	 cgiowjvK19hvyC98a4nhun1eaZXvkM4gYarthiChze8kAmGlcFA8GRPK13eiDAsYrfcFo
	 Kb8WvQQ26l2nRjZrbxe5ovldcnNJeV1mUOOGbFBFIaJkIuDOkPcZOaR+09QDr1sOwhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I/eOSVD8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40046606A31F
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 13:18:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I/eOSVD8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A185A1F000D9;
	Tue, 29 Dec 2026 13:18:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798550317;
	bh=L8SN5sQq+7FMMMNzu1tWhQ8wjlirI9/oJ44rG4r8phs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I/eOSVD8an4c++UJsLCQ0/KLG09m4jkU9IiD9GQHYT/8WQOyG8bX+ucvKesqcauWH
	 HTgEBCCv5FEpiL3YH4xTPZCHrMOmHJUqTmIq4snBkQQc1SShPjvpZeJbRBriMvcbXj
	 hB09yWjiXF+AQcx6aLQWGoExYI2V/2yTmgq7pmw29ZCdt3lUN+kG2/uK/brJKpzeuZ
	 CE047W6QBZHyoUlHKZyJt9LpY5XOs7K9lNxAiJcAsXh9nN1Q93FLJJ7CRpTbeuCjRO
	 8fYBlhwmo+Ly2s15ngGQpduYk4uPMJJSvDn58aeOgKyT103LUqHYytBmbD6u/uhOjZ
	 KApirQtwRbcWA==
Message-ID: <sashiko-outbox-291587@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] virtiofs: Do not verify response for no-reply requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Wang" <liwang@kylinos.cn>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261229130918.60906-1-liwang@kylinos.cn>
References: <20261229130918.60906-1-liwang@kylinos.cn>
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
Date: Tue, 29 Dec 2026 13:18:37 +0000

> FUSE requests that do not set FR_ISREPLY never map fuse_out_header or
> reply payload into the virtqueue in virtio_fs_enqueue_req().  For example,
> the FORGET requests sent by fuse_force_forget() complete with a used
> length of 0, and req->out.h.len is initialized to 0.
>=20
> virtio_fs_requests_done_work() currently runs virtio_fs_verify_response()
> on every completed request, so these no-reply FORGET requests trigger
> "virtio-fs: response too short (0)" and are marked -EIO.
>=20
> Skip virtio_fs_verify_response() when FR_ISREPLY is not set.
>=20
> Fixes: 68b69fa0edb2 ("virtiofs: add FUSE protocol validation")
> Signed-off-by: Li Wang <liwang@kylinos.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229130918.6090=
6-1-liwang@kylinos.cn?part=3D1
