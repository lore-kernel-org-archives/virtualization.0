Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798529219;
	b=AfeVdKH1RQOKk5iQqXydAHH8sIa699LIq+ssWRYmwtpf9Z2PxFWFe3xtX8RQpwYcti+g
	 7KrGE2tsq8T6QnMfEo3tuBMnxolRCEWtlXSaayzLW0OxUOfLZPAwEEw27pkZFeREYCJ4Y
	 y+wnXosN9ri7FzG6+xuBghP9GnY8hkmKTSEZ6b08VHpYSe7IGcZTqf3mkFXvzXkY6k7hG
	 Fi/tbdXXJ/Mq6xFzMTKlXjwAkmqTstejBcXfpfTAPpn+k7hpLW6r7TUmUaBOZtJJzqLoV
	 fvSicJRU+QQFryX6koNTs6x6nahL84cXdGfZ+UZ2NG4/lhXDr1sh63iuqz2Dj5F/qYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798529219;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mcHZoKyMFTzk8tN0CVFlby7S+quBwWU0ZRR9eePl/gs=;
	b=G1UMWtndO/YM6aCr6YQXi2mTuOQulLoQXpqaWrU9rvxYXzuwrol8ZX5N+GaS3wgEPgQc
	 pAXjYoJ3aJQXvrZy9k/DpQI1L/3t9Y2Xgs4dGwzx8jC+v/rkY4x5loo5xGZ0Q1RE+JDWD
	 fd2ynEjHv7SCVkGy/qRp+KfYA+CDh3ZQ3H6dp5rap0kxgUlsNxPGt9hR1J4pKi/mGV2TR
	 kCKLS5U0yDGF1Sg6k4ZVt+qGX3oXlA1KQuAOvZ/O4Llgq3jUDNYWiRrbl79/uvw7uPRLW
	 7+5xGjWW5qR3DyS75hp3KKDeosIhLAqzE9mtq9/NvCKt7w/GSHYyg15hAW7nhQlEioA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e/Wqpz32";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB65E606A31F
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 07:26:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e/Wqpz32
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72E181F000D9;
	Tue, 29 Dec 2026 07:26:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798529219;
	bh=mcHZoKyMFTzk8tN0CVFlby7S+quBwWU0ZRR9eePl/gs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e/Wqpz32gMB4HgsF7jt3jY6/eWIg19quj/Wh2StUH+tmM8gpN48NjVZzW+Q0VeKY/
	 BNiDO90jFNFpRe19IyH+mJ5nS9HXnHS15wwW6ouxwHpvjeccIF01wKUh4VDDdCIyWZ
	 iFuErf1nKgPf0Y8b4940e9BwgLlp1R3LhUN4kEoAqkXY+s+voEde1bGS6iK6l/EM8T
	 TNLtw7FgQV+3aY+OcnkkdINYk3vrWw+gCwaT64J8ACElHSF1Uz71NicZkpaRWs1c6c
	 VM691g41PTWBl6YjdnWn8W+faDnsL2dxS7oxj279Q5eR5qSO4lPZloSfIBVqSpC6sh
	 328XXzRwpV1KQ==
Message-ID: <sashiko-outbox-291248@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] virtio_balloon: keep stats work stopped until the stats
 queue is set
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuho Choi" <oss.patchbox@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261229070935.3992593-2-oss.patchbox@gmail.com>
References: <20261229070935.3992593-2-oss.patchbox@gmail.com>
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
Date: Tue, 29 Dec 2026 07:26:59 +0000

> The stats callback can run as soon as virtio_find_vqs() enables the
> queues. If a device sends a used notification that early, before
> DRIVER_OK, stats_request() queues the stats work, and if the work runs
> before init_vqs() sets vb->stats_vq, stats_handle_request() calls
> virtqueue_get_buf() on a NULL pointer.
>=20
> Ignore the callback until vb->stats_vq is set. The pointer is set
> before the stats buffer is posted, so no real request is missed. On
> restore it still points to the old queue, so clear it first.
>=20
> Fixes: fad7b7b27b6a ("virtio_balloon: Use a workqueue instead of "vballoo=
n" kthread")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229070935.3992=
593-2-oss.patchbox@gmail.com?part=3D1
