Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358806;
	b=eXfE4caumxtkiwx9E5bM9woXK+JFRfKx5TTs9NNkbF1ExHcA7cbr7wp9x3A0V2y5Zn+E
	 F5PY4ft2jSYMHdLCdASJ942dKc1IbTMEr497cl2e4QigaPcpVqScB3nEO2Obpmtls8yce
	 q2sSLdNydEgRuvlZ2uVl+8ROKwAApiC/x611ThTssCEEO+f1aIKWqxsgFHnTA71xKNrAF
	 1ngd7wEQLkoa0qCrZiNzi92LuNzcnzYgpdgJJ0obhX74YKPdkqUWwu/jIrM8Kja+z15U7
	 CaBNZ7lho3nW6IV/mp2cZCMpewDj1B1RNOtepyb2TsXr6WxG5M5SJn/gciYuh99027g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358806;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SpBoV5X4D/8cdD4XUmHmOtpYRKZtlB1ekyd7tg7z/xo=;
	b=sZUDpj/J6LQ+D/C40tfvNLSUwVmS8e4hWK0kX6v0dyj/b9mOhvirJJneeZ6q10QtFRbn
	 4HLjnuXkBIRGrJcNRF/KqXgLMaODJYts02ZGQ1DxcZS9AQYaQGHMrXUsHDdlYp5cxWQPT
	 llhu0NLr9fbOXhGDw+/7LDtkSxFB7dXHlK4DZ2qZSnaiYj55qLZDu89wF6hrSR581rZUj
	 /Fs9y6wXCwApxz47lYpW7GMJ68mErVGH4xFws0Vk9MHeYvybrb0eZQKN1I3jXVm3BtXso
	 Xta8ShjbDCoO12xmtt6PvfcAaquwGDYU7/lTVsWLBdtinQxus58CFiOGGPcCAeM8Scg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=njQWXnpf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D19D6606A31D
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 18:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=njQWXnpf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B4061F01564;
	Tue, 15 Dec 2026 18:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797358806;
	bh=SpBoV5X4D/8cdD4XUmHmOtpYRKZtlB1ekyd7tg7z/xo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=njQWXnpffj8BoYaDxybirH2s8n/eorKTnlTsid7FwFinlIVbYx0dVmn5wwOQP52TW
	 tt7OZZMhevHVhibp1mIA+t2lYue2E7gv8t9SuVIg+O/1EBpj5t3hwd7OdHBUEKTpBo
	 w4G6lO641cGVsdkSffyDDAO29/ulUwCBohhHl/CTFk8mb5GnWEXu+QLlgqlnkEuvgV
	 GYVSA5ioD7oRZskYu0CE3vmaC3ny2MXprL2q4C8IhPRjV2gmemsBPF2w9dJAci7j79
	 9+UMOXLfHllKn5agTZWXJYmXq8UwcCiSeeLrl3dlc+YpotaESustZT6XZpweL+0YEl
	 r7W85aVqavGeA==
Message-ID: <sashiko-outbox-271222@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] virtio_blk: set up the queue locks before finding the
 virtqueues
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuho Choi" <oss.patchbox@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261215180458.3089298-1-oss.patchbox@gmail.com>
References: <20261215180458.3089298-1-oss.patchbox@gmail.com>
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
Date: Tue, 15 Dec 2026 18:20:05 +0000

> init_vq() initializes each queue's lock and records its virtqueue only
> after virtio_find_vqs() returns, but the virtqueues are live inside it,
> and vblk->vqs comes from kmalloc. A device that sends a used
> notification that early (the spec forbids it before DRIVER_OK) makes
> virtblk_done() take an uninitialized spinlock and pass a garbage
> pointer to virtqueue_get_buf().
>=20
> Initialize the locks before finding the virtqueues, and let
> virtblk_done() use the virtqueue it is given.
>=20
> Fixes: 6a27b656fc02 ("block: virtio-blk: support multi virt queues per vi=
rtio-blk device")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215180458.3089=
298-1-oss.patchbox@gmail.com?part=3D1
