Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441863;
	b=iS1lzQ1JH2+WqFGShlKEovU4HOdX/NAezmhhG++lEDiwClpZAotX1AMIHoR/0kVs7T7W
	 BqPMGEKLmGaNaW7pjMp5sS3dsdMr4/BCn/KBy7G9X4cZYrE8B2i8vxOnGzISwKZV7jPEO
	 WwH6576pjpmlY8MpCyN3wRuzw0Md3ZpwjTyb6rmmgT1hghejY6uporrVkUpwJhnrbVlRD
	 JpA79LB44qdmToyShoQv1P5IT5xUzmduX86zJkKHKDBBm6qxre0apOkSC3eRDzohy8fAd
	 dh0yAiv9dGHZLcUl83PKBejeI4h+/7Sr9dSASByj3HWhF2416AGzmwDNDc6ja1qXQDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441863;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=chc9cQBCV7gWwZ3fn2j0dbBnDKpCmJzI7zAM8Us6yXs=;
	b=KER/Nd9a9pWzebB2yduKBTK8dZiplXG2R2hhyApo8d6QjQJ0fws8dvDI2F3fiMW8e930
	 kgm0U74xIbWiqjgnHTOH5vP+gnhwoKQO39B4CC7kd8D+UcNF6PriaawQyBIyUz2CiiDX3
	 GLwzYD3t32n/x6pvsOWsP0gIexuiOUD8LrYsUhxwrkWfc9pP7AOMnYfUkjhcSxeXlJzD7
	 ZD68c8ls8LsZD7Hw5DCceY328j90vzsH/5B626FgLkC3+asAQvYKb5c/j5c9TVrSrlykX
	 gpMuRnk8xV2BV9ItVN7a7MNWuSQPsyCKwIf65fdepiiUuDY6ZO8awTeWEgQjOxpl2zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PtmGi1kh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10C22606A687
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 07:11:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PtmGi1kh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DC791F000DA;
	Mon, 28 Dec 2026 07:11:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798441862;
	bh=chc9cQBCV7gWwZ3fn2j0dbBnDKpCmJzI7zAM8Us6yXs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PtmGi1khyT/YFOIvjdRkk7rCMFCFz1QGPKlCJ2HwwXsma9/PEfcYRUsJ4yo7GJOxB
	 xJfA1qh30y5iMckoU5qPs5/By3Xb2XeeHZRxm7trVzqPxwWqB/OSQ8oT5pynl8R5TJ
	 CSyteO80WKztQgNjxggQBUb5Zv8YvFxpWrNWGm/drBj78M9sNjNv0OgNIgebW6hCBT
	 HdpmEIjVAKDmg5NZjl+lWgcQ4UYoQuQzZpSK/LMp/MzJx988l1hEznGXNaF93PgyiH
	 3T8EOFuAuymwwFmdvrMmyvzvIBeWMmSKkbXlGNYxbYVIZDWGqZVjPAQiQ6dxGnVaeS
	 4/xBcb+m7wxSA==
Message-ID: <sashiko-outbox-290095@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tools/virtio: Track header dependencies for
 vhost_log_test
Reply-To: sashiko-reviews@lists.linux.dev
To: zengwenzheng <zengwenzheng@ncti-gba.cn>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261228070708.1672455-1-zengwenzheng@ncti-gba.cn>
References: <20261228070708.1672455-1-zengwenzheng@ncti-gba.cn>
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
Date: Mon, 28 Dec 2026 07:11:02 +0000

> vhost_log_test overrides CFLAGS to avoid the virtio kernel shims.
> This also drops -MMD, so make leaves the binary unchanged after
> an update to drivers/vhost/test.h or the installed UAPI headers.
>=20
> Add -MMD to the target-specific flags so the existing dependency
> file handling picks up vhost_log_test.d.
>=20
> OpenAI Codex identified the issue, generated the change and commit
> message, and tested incremental builds with GNU make.
>=20
> Fixes: c74d1bd01a6a ("tools/virtio: add a vhost dirty log test")
> Signed-off-by: zengwenzheng <zengwenzheng@ncti-gba.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228070708.1672=
455-1-zengwenzheng@ncti-gba.cn?part=3D1
