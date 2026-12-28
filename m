Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454075;
	b=Gd/RjYsQEnFauuPVt4MM22mWdl0NgFoZ6wfVWg4SeGRpr3qbMaTi9PwqsMRDieTTa3Ox
	 l/CGEERI44kYWs50YBtPXYIySosxgITpxDk7AUbYn8vRupyVngJ7Y0ywTW2P8nnlmAWPy
	 VqWMG9k5I1/m3KZf1YCa07x+F6/23iifohj+//2Zfmsn1Pu2Dqmo3BtrRjpZDxi4vEJy8
	 /2eY6VfyBSZSjZpU+MVBX9Xwz0lT8B61pIm05hm27wr0X1AgyQ1qSHVFA42B7KbbM38x9
	 rka9CURae28VUD4Dv4xCSiKhsNXmrmtk+udZOlXu+YCD+IcYhLja4w5cTIg2166c9ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454075;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OAo/WuA6YS4Wjv+BpVbc0DbSbnVdX1tV9EPp19knUH0=;
	b=S480Dhc7DwjgZQ16x+nWQ61AQ3hdOzQLrVO5pYuM0sVVEJOVhAHCG+eeUc7zD/9B8gJw
	 K78q7Tx0jE8U2e1Hjuelco7KmXploz0a7Ng8+UyNIwtFHT0ZZFSumTsSbygPIpzuskeBs
	 LHLkDgzHHgxeKKj/sMCWCGUVdelONEVpmzmRRGCjezB9aduEMhTsy7/Skpt3f8sf9zRcL
	 qSkvbA8LXdgZEtYWX2kIHPqZFLOoki4T8Jc1s25hp5mUbBH2QGd8RTgHEeJCJo5Sh+BW9
	 1Yfo1KpNOKJKRJsYafhzzgGACg32xguAP8KYf30G+Qki/01a/5kTZByctRJjw1UM7mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBtangbu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8127606A31F
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 10:34:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBtangbu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A5881F000D9;
	Mon, 28 Dec 2026 10:34:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798454075;
	bh=OAo/WuA6YS4Wjv+BpVbc0DbSbnVdX1tV9EPp19knUH0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oBtangbuIuSiXvyhWEHHOZ1vObFZG816uFnNK8EHkEGq83aJ9nYNhELMG8o8CKz72
	 8Tvtzd2KjhCFPAGspJaBGOXFj3/H+Z4JXb0Eh63oDglQmWCbaVHYtnOYZP/p+yG2QC
	 ic/WgJc6RfC6O4eNHDrrBo/nQPqfAvXi3an2RazAxsKdPqTdqzLGoXfHRDtGrOtciO
	 9oN/ySg5rVnA9h5ozdrJQ9TAg6Gam969TXi3u/p+r9D1lsDlLBMU2g5CTZUVwydh87
	 Dj1l3VwfFDi4IYHNfDEV19e9PDz6twHzBt5AJAQHZ7U4UP1KYxKuWiKvvtGpOSPIXz
	 n9ZODrUwFZoVw==
Message-ID: <sashiko-outbox-290233@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tools/virtio: Kick pending buffers before sleeping in
 ringtest
Reply-To: sashiko-reviews@lists.linux.dev
To: zengwenzheng <zengwenzheng@ncti-gba.cn>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261228102636.1685876-1-zengwenzheng@ncti-gba.cn>
References: <20261228102636.1685876-1-zengwenzheng@ncti-gba.cn>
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
Date: Mon, 28 Dec 2026 10:34:34 +0000

> In sleep mode the guest only checks whether to kick the host after
> submitting a full batch. If the ring fills up before then, the guest
> can wait for a completion while the host is asleep waiting for a kick.
> The same can happen with a partial batch at the end of a run.
>=20
> For example, the following command can hang with both threads asleep:
>=20
>   ./ring --sleep --ring-size 4 --batch 8 --run-cycles 16
>=20
> Check for a pending batch before enabling completion notifications and
> use kick_available() to honor the host's event suppression. Reset the
> batch counter so the next batch starts fresh. Leave polling unchanged.
>=20
> Tested ring, virtio_ring_0_9, virtio_ring_inorder and virtio_ring_poll
> with short and full batches, a ring smaller than the batch, index
> wraparound and polling.
>=20
> OpenAI Codex identified the issue, wrote the fix and commit message,
> and ran the tests.
>=20
> Fixes: 481eaec37e91 ("tools/virtio: add ringtest utilities")
> Signed-off-by: zengwenzheng <zengwenzheng@ncti-gba.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228102636.1685=
876-1-zengwenzheng@ncti-gba.cn?part=3D1
