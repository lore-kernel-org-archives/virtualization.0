Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798580338;
	b=m4GCTw3P5FSjmiDUOAjhTxXuZovG0QSjaBYWCWh6KTYldjgZ0vekfc51jf7tGWrALyCz
	 wLcdyA8FII7Ay2/fCsf8J/glaad2w+eHiO6ecAwxtXtxDNQSVCfS2HG7Qg33o43qfMqrD
	 W3yJa6+XqWkxHNB/SLwr6N3kgBh53w13XvfxRyJjkllfD/XKg29OWWJ2TlDMwXeSMe6Pn
	 KULX4rPX++fJT6zOOMlP9ANKW5ImpiyOj7ZgdLv/MKHRfhkpx9CAiW8ZqsKd2JWIt2uKB
	 yLO0FHpAm69bZINM01w7RseX/vNd3hm+0WngYvuG1MKtJTHDFCKp+bvRSMv4bwXzfrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798580338;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iE4gTumKhzREStFp1nQt516Lr1eufUAWqzTcbjm6GxA=;
	b=nAqRvijp4jrP8hIGMKkqZCvZYKzZD70ndHXALDYdSnX7KknH6CKlZEKVWaWzuSyLWFkN
	 dLuCc9NOHmarkD/jpEYUHvOT4pHFoXbOGaWeYIaAMGpzxoO5uD2tq5bWJiGFlO/CKdCEU
	 0d0lvL0eSjOjWjzHVonsqQ70fsmImd/xBsObRKVwT35DQ9YmgibudoQ+BM01RJ70QQgsG
	 6d2RcREsnycfdwupW0nT/F6gFhmIX/DVSvxYS0FhIaSC4AkIrYQxtduGRdHVgjGZ6FEGB
	 oTFK3hIKywlcRxy7lymK4s3zKfrWNbOMgZixJBBY1I8tDSXihTZjI6WFkAaZAQIbXHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMxpUFZe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50785606A31F
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 21:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMxpUFZe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C04D01F000D9;
	Tue, 29 Dec 2026 21:38:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798580337;
	bh=iE4gTumKhzREStFp1nQt516Lr1eufUAWqzTcbjm6GxA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VMxpUFZekQ5PiSkEy4VPC56XtTedOrxmgL3yGT64tC3sKEmQ8Cwqqi2A1lFijyvAD
	 dEKxxQ4soFOUcvPk+x1dsGwkBMjbwh5dZdVm6GU6KtoBWYuacfWV0hGTjgwQHc8rz3
	 w30IcnX2zJg6lgmt4zZMq3IWc50BKBMpHkqTivU4kNSN7BVMb4kFHAUU/MYBSqm6Fw
	 ItTM8RHAcLHLaRx4z3f5gYNx/tWkxSwfy/V1fh9z3fsQuGZjQFcjdwd2L0ut9ztIo8
	 /5zSYIELrr965D930IEiq8/Z4/+wLqP9hyMlK5v74lvr/J6XNRU9BQheD4g7ZPEdqL
	 ygo40ulhzcFEA==
Message-ID: <sashiko-outbox-292107@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: virtio: Keep query and TLV buffers alive until
 completion
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuho Choi" <oss.patchbox@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261229213102.319572-2-oss.patchbox@gmail.com>
References: <20261229213102.319572-2-oss.patchbox@gmail.com>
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
Date: Tue, 29 Dec 2026 21:38:57 +0000

> An interrupted or timed-out control request can remain queued after
> its caller returns. The caller can then free a query or TLV buffer
> while the device can still access it.
>=20
> Keep those buffers with the control message and hold a reference
> through reply copyout.
>=20
> Fixes: 9d45e514da88 ("ALSA: virtio: handling control messages")
> Fixes: d6568e3de42d ("ALSA: virtio: add support for audio controls")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229213102.3195=
72-2-oss.patchbox@gmail.com?part=3D1
