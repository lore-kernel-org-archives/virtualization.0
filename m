Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798707794;
	b=oQfbPz2IlpjrRSoI1RL2uQLW9CoQMrqPziG85w1hXuHvEtzz8trk82MV2r5C6DWaFcj0
	 yUFNXh6sVN0u/EfWzeo9gaD8hGENTEoXAr2YlURsKl7grF1ejXr+xmAKCefF98VgdE1/s
	 mnkurWbsNFCXpPWexCuhkMb7jEiSwtSl07sBLZA6N8YLgyjJ8cwUk0DtDEGYVWnN2DlB2
	 N/QW6TEBfKP8pOi59F6u5M5lt/d07WmToH/wRIG8fBSIbq5hNAxNC1OSEJRSw7TfGxw4u
	 S882ye5Mogedw6P0KwxdyjF4uCeBS3Y4kLhsAkcZqJG4uJmSoQ4gwRfIkcxjvwxsYkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798707794;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pPJLDlnVNRPfp3pUM/BKWqTsF1hLX1VoGlZ+aFLBzXo=;
	b=j6W+k6osTQ5VcCobH8upmKX0tgKVhl6Jqet73Y+yfWSTbAZSkj3cfHmQjrIdYDwgUImB
	 V8sJiFcyzprKbur26Fw4+e3yY5Mjr67TbslHeye/C7hVRMV2TDM6oY+OrvKgHPsSjcWD7
	 GjA5VU6Hx6+7K5qhjscArhuUtiHmyQXm4mpjwoGmGrEdirk6kv1PiR8Prw+biNfQL5k5G
	 Wip5lDpiESbZRltx7r41lPuLtIABkzM32jIFIEb1x4TVe/gsPq8RnzrB/JrkyN9cQy44Z
	 uZQyUGza94npIJzULg3BKyGPIMqgU4c6xZs9CKnjZZfFx61psVdqCTN9t/zxGBGu8Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J753xOU9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35C5F606A683
	for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 09:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J753xOU9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DE951F000DA;
	Thu, 31 Dec 2026 09:03:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798707793;
	bh=pPJLDlnVNRPfp3pUM/BKWqTsF1hLX1VoGlZ+aFLBzXo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J753xOU9E+VDmu9QwqLYWYBjoN0HaWJPUHsPT8ACfdvZvBjLWorZPG2vWB10PK//a
	 6ytvLlE8fRqYsTHsFUoO+JEnJ+LQN6wnKNu81NNnoBs4OnQ0ymVYMKN2f/BbzoBPJB
	 r+UtJT/hCIQexohBdzO5SljE5YnpML9eIB3pJIgbnWKKDcytLENEOwchx3BO1eT+/I
	 BKLqIVf22JY+Z6PlJXmPUaIxbNj0VS1pNQU5F6yGEhCSc2k8zqO7GwR+wT81yr3m2j
	 VmdwEN5JIITf0RMOpCK4mCZm/rjYd5WMxfSywvx9yjCKUIee/lJzrW3OtPM/1IXLP8
	 c7BQWO+fC05sQ==
Message-ID: <sashiko-outbox-293767@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] net: dim: clear dev->irq_moder and free after
 unregister_netdev
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziheng Wei" <zihengw03@163.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261231085408.2924370-1-zihengw03@163.com>
References: <20261231085408.2924370-1-zihengw03@163.com>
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
Date: Thu, 31 Dec 2026 09:03:13 +0000

> net_dim_free_irq_moder() frees dev->irq_moder without clearing it.
> net_dim_init_irq_moder() also leaves the pointer dangling on -ENOMEM.
>=20
> virtnet_remove() calls virtnet_free_irq_moder() before
> unregister_netdev(). After RTNL drops and before virtnet_close() runs,
> an RX DIM worker or ethtool coalesce request can read the freed
> dev->irq_moder or a NULL rx_profile, causing a use-after-free.
>=20
> Clear dev->irq_moder on both paths and document that callers must hold
> RTNL on an unregistered netdev. Move virtnet_free_irq_moder() after
> unregister_netdev() so ethtool access stops and RX DIM workers finish
> before moder is freed.
>=20
> Found by LLM-assisted static analysis; this issue has not been triggered
> as a runtime crash. Tested in QEMU on virtio-net-pci with concurrent
> ethtool coalesce updates and PCI unbind/bind (KASAN and PROVE_LOCKING
> enabled, 0 warnings); not tested on physical hardware.
>=20
> Fixes: f750dfe825b9 ("ethtool: provide customized dim profile management")
> Fixes: dcb67f6a9ead ("virtio-net: support dim profile fine-tuning")
> Signed-off-by: Ziheng Wei <zihengw03@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231085408.2924=
370-1-zihengw03@163.com?part=3D1
