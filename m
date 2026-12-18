Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797562327;
	b=VvWxeG2/FRBBK+5jeHxHQ5zG1yMcXBaCGGy1j0XkGHuOxaSLnUmLsKZ5lQx4QZV7tsnK
	 1vrsS2fmYCsgbM6B8f+XGLNZxrVwVQDlQZJIaLpeesCSyxoVw6Mxqojmqs3mk7VHp5jsU
	 HQYlD9s9X1crn/gnPL5YK5yM5mbApBPBy4Vae6MlQTstagG6EJe2YzO0s8D4EMzpwugWX
	 nvLYCnTVtx+tnqTV0kW6gru78vtLAMi05Uuwvc7u/H+dR1C/yrzEX+ixGm+JfzNuazqFv
	 AHQhFxXuWyApwPe8WEpONyqGYPS4VjC81UntxBsp3l69HdT3xRlFNwplC0vmeAKKXaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562327;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mbs77caiDaQ8Ar2fQEtRw6+fV2v5KlHjiAHjQToyqr0=;
	b=tiLxvqjcIwaWO8aNfLEZqAp0YFeuzFU+VfJbqftJKQiL3zvPNtMC8mAdph8sp6Na4zw3
	 cNqG0sXHuekVa4puCMdB/+pHSIBlI9ZuuzluGa6rOcUTFOgoHlmxgczI50rkZj4qQBJji
	 mNQxp28w+fAsc1VYolsrIoU4r+HGo8H3lhNLj9YkNXYbPmrWn3f6/vMr8jNVGckUU/dBk
	 LnaeZoQBZTPVYPY6sbMP4OINSjJG37SuJO3sYwDIL/vjGsMkFOl3u6VAyrnhREolbWNsy
	 CgMcN3hdRCA6qrtLkYyGhVEPrnSVZWes1Rp3DVdXxJdFhr6Ny7LFzZC7po0Z3bSFtNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dycm3mkR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A3F3606A31D
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 02:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dycm3mkR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97FD01F000D9;
	Fri, 18 Dec 2026 02:52:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797562326;
	bh=mbs77caiDaQ8Ar2fQEtRw6+fV2v5KlHjiAHjQToyqr0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Dycm3mkR6pRoikrQAouPJMGo0LYOO5KOro5AgZ//k8GNTTN0Q4f0JE9V8ZFP9fTrf
	 45WuKbpztFekrAkA1D5nTjZU0Y7QwJgomyVIq1Cx62MRNnHW+xAankJbktJ+KYRakc
	 /YGC8dDSn0uflp7EfPI2L32OYq7pc6py+ga3fvc5N32Bxz3IHhKpIPBvnGPKqjdcJq
	 k6wnv1VKkrPSYw9CBTPnwMnvtUoL/q8b7GtXo4XbfgGVMkgrL+swSXVVQfAgvwurB/
	 m7i2GUGq4QEYzf56NMEGHG5SlBnwZ7FEkVlUwYC8zWr7Phcvmf9XC45djNe/vvZn/1
	 QVJhkX+3j87YQ==
Message-ID: <sashiko-outbox-276594@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3] vhost_net: make the XDP batch path drop bad
 TX packets like sendmsg()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261218023952.23072-1-yanhaishuang@cmss.chinamobile.com>
References: <20261218023952.23072-1-yanhaishuang@cmss.chinamobile.com>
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
Date: Fri, 18 Dec 2026 02:52:06 +0000

> Commit dc9c9e72ff3b ("vhost_net: avoid tx queue stuck when sendmsg
> fails") made handle_tx_copy() drop a packet that tun rejects instead of
> retrying it forever, but not on the XDP batch path used with unlimited
> sndbuf. A packet that vhost_net_build_xdp() rejects with -EINVAL or
> -EFAULT, e.g. one with a bad virtio-net header, is still retried forever
> there and the TX queue stalls.
>=20
> Drop it there too. -ENOMEM is still retried later and -ENOSPC still
> takes the single packet path, as before.
>=20
> Found by code review. Tested with a bad packet followed by a good one on
> /dev/vhost-net: the queue stalled before, both packets complete after.
>=20
> Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218023952.2307=
2-1-yanhaishuang@cmss.chinamobile.com?part=3D1
