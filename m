Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798684302;
	b=EnARwpEMT4s8PZEaDf2+9FIFRGCOL4DosMkD7w0M/HzJv1c2UMocZPkeaDQUqQhpEIBx
	 BoZtFrjW4AruSLAl9RQfPTZt318UF7MI50hAv2fS+4vgbuOLragz3N/76KikM5suhywQ+
	 oD85rpdG23OYQ0Dep6VhbZDYxaVhk6TyeTEyl8jMUtpj9+uwgnbkLaqrgLFIFOEZQsYVK
	 vSkjDp0+WK8R/ti6E6IUy3E8iEAnlXU0jiDkOMPuI7/lbkoPL5et8MlJXwZf2Pc+Go+OV
	 Lzh55+21CEPpwkxnIJ4K7Y+EPJ6hBeoIqGVgckxRqjAh4VY1i3KyrSlbSWyjqiI3jBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798684302;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eQddO8bDitwLYARy8drv/vuyvtfYPQLG/OyhLw5++kE=;
	b=Ez7pffytbTolVpzgZ2Hg3m28ZJJtjHqCml8MznN4nIu0JIq/AnlTgB4QxTzgoLtt+J/F
	 HDN1r7EyU8xP0cIO9J+Af/+mjgnIg8sDHdLWwSY5vzszcdnwucKHAAZWENHQcn/b81h+n
	 zj/H4EYh4QidLkEGKMCKtjA5bW6WLvfVGWsmOavF4Mt1FRR3DxFoS772wf7DXx21qprMW
	 p32Z7VpQNOCnpw2fARvRssvt3V8F3Z0UIdanbisLS+1MN5SMikRhqJVzK/5jDBQfdR2U+
	 TH1zhuOOkAebHAOySS9TdO+NZHKK+eEL5svm4CFH64YVi0r6hRwjV114MuYSdUh5/RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DUsYkF/u";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F368F606A31F
	for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 02:31:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUsYkF/u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D81A1F000DA;
	Thu, 31 Dec 2026 02:31:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798684301;
	bh=eQddO8bDitwLYARy8drv/vuyvtfYPQLG/OyhLw5++kE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DUsYkF/uB/n4yANjBccqScx2N6puupJnWMzX8QzH5E9VC0xooocISGYYaVAPEX9q3
	 bnQooi7/vWBjU+2O9HeGZCprvWqzftz8FSYFcpipErofzWERPjFMO5rGjPuC8Wnb2f
	 LRnimDfvNtHIwiXq5OC7/w9yANb72XLwEBTxbkoBz8oBFHESLBLnDfgquCo2oaegHQ
	 vF6lgiGXHGMeMIuq7LEvWKGxkQ0FG29IiXajQJe0QjzRdZUayNluCMMMnrZ1zGY9zo
	 j8RvvM1alUswV96PB54x1TaFw683Xv+0GKLpqV09K8x82dy2YNfbucyMLfQYt8JwEH
	 fCY5cjRokYCLw==
Message-ID: <sashiko-outbox-293498@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] virtio_net: reject unsupported adaptive RX
 coalescing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xiong Weimin" <xiongweimin@kylinos.cn>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261231022335.1439685-1-xiongweimin@kylinos.cn>
References: <20261231022335.1439685-1-xiongweimin@kylinos.cn>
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
Date: Thu, 31 Dec 2026 02:31:41 +0000

> On a vdpasim_net device, ethtool -C eth0 adaptive-rx on succeeds
> but ethtool -c eth0 still reports Adaptive RX as off. The same
> happens when setting adaptive RX on an individual queue.
>=20
> Both setters use virtnet_coal_params_supported() when the
> corresponding notification coalescing feature was not negotiated.
> Reject adaptive RX in that fallback with -EOPNOTSUPP.
>=20
> In a QEMU guest with vdpasim_net, both requests now report
> "Operation not supported", and adaptive-rx off still succeeds.
>=20
> Fixes: 6208799553a8 ("virtio-net: support rx netdim")
>=20
> Signed-off-by: Xiong Weimin <xiongweimin@kylinos.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231022335.1439=
685-1-xiongweimin@kylinos.cn?part=3D1
