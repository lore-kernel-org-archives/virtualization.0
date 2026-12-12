Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797038966;
	b=iu2biy8oV8dYXuhkftHVMWPz09k1/OaqJ+9Dx2rVR9Z/rnK1Rc8UTvBxkScF6Hrmj6/v
	 XbiIwbJdNmIBVlhTFBv2rAS+DeE/yKPF/d4qcP8RVMrJYr+YGr3AByvXUWXok5oWzCAHQ
	 4r3ENm4z3Nfp6VXgmuB1HT7stkp3g2DsXscMiMJFjq0/zxefSyU+kClZYnoHGOfrK4dWy
	 q2TRGb6NULlyQz17+gADy3XesO7qi5jTraHyWHuQgMs4CUe/Mfinm/xCUoGPJITkzpfUB
	 X/8achMh5IFOY67QkOACLz20yJBG93btXCwbchyxCIbDNPqrXZKdg2Ld4CbPz7Qyh4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797038966;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OjB6nJqLvRG2Ru7r7FpInQpXcL5kbCd6gsrA1yvkTlw=;
	b=wz9VpxEboxcplFC4qDMFd2AkEGE2bDG/ZNlk40cvl+XumA5E1Qt7OMsJKvMTr3TJOmu5
	 Jtsc0EAUYBj0aUNLSvmmR+RprAz0Uz4WHmsdeI990nfYNBorFGb+SNfY7BPVeLWszwX9P
	 c+JcVEPBEr9XfvEMim2zuyzwDyctTrV0ezjwm4MCpfjxqNy/AhOY+ZlB6Pxo+wYgHryMz
	 iX2GhExwqDSnzVSVsiaPALR1wySTHHtLultnsM+xvUW/KNCFlK/G0LT/6xitkK/hz30EF
	 njXoBQdQXQSJJutC0QvPZYoAllSicG3jR2WTkJ4HwIqc/h60WcuKoiuX3CKo8xKjOGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GbtOWMkv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D74B606A32D
	for <virtualization@lists.linux.dev>; Sat, 12 Dec 2026 01:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GbtOWMkv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E36A91F01562;
	Sat, 12 Dec 2026 01:29:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797038966;
	bh=OjB6nJqLvRG2Ru7r7FpInQpXcL5kbCd6gsrA1yvkTlw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GbtOWMkvG9fM1nGIOKIp5aIVJkx/rDZTkGY8yVvPc5U/cEFMZ0CPcKl3nEZaX3wHE
	 K/2txjAYqz/1pAQCtKwD3WTz2AhVqaRT9Ydo/zR67LrAVrDtnHPD1arySy023ycFIH
	 DqSi5WU7hZLtYUYTbwB6GCW3psFWXfHTl27Wa3xEYfIs+QJsn0+lqfRLdqKBgsefJe
	 8qn7AMQ4ZDQj5Nvgj82OUW42YUCCxr5pCqWEStGA8lwAvM9FHKpoc9Bxvu4sj70h7o
	 3FSnxQztx+EBOMRwm3uqVXiLLTy1wyJeVvhlkacVhverxW5+/1dYGLJsrZwMeD63Xc
	 N3rkqi9AAXE3Q==
Message-ID: <sashiko-outbox-264863@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: virtio: cancel control messages after resetting
 the device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuho Choi" <oss.patchbox@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261212011154.759806-2-oss.patchbox@gmail.com>
References: <20261212011154.759806-2-oss.patchbox@gmail.com>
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
Date: Sat, 12 Dec 2026 01:29:25 +0000

> virtsnd_remove() and virtsnd_freeze() cancel the pending control
> messages before resetting the device. Canceling drops the queue's
> reference, so a waiter can free a message the device still owns. When
> the device completes it before the reset, virtsnd_ctl_notify_cb() uses
> the freed message. Cancel the messages after the reset, when the device
> can no longer complete them.
>=20
> Fixes: 9d45e514da88 ("ALSA: virtio: handling control messages")
> Fixes: 575483e90a32 ("ALSA: virtio: introduce device suspend/resume suppo=
rt")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212011154.7598=
06-2-oss.patchbox@gmail.com?part=3D1
