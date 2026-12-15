Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359538;
	b=U6qTO+nudgNVMtEeGnBga6ihJi1D2XzAA4uiVmoH9o7VzRo6mZYDLjqjLm74/tTvHkka
	 Vp/ccoKxKP7qHWyvV6ILYQcKlcF43fBaNtxger7RZzURMjZJl+HqX1fWTtU51+C8cqjjG
	 NdW2vijeCQpGZgmb0fgcbyi+2VCX1LosXu7QFDWa/mvHQckPrmk7/nzHUeKsz4Yyeh+uz
	 XZsv4oOKnQg1d0s6n+px1jjBzZk125l+V9zZoRVtqOYIIMObz6bZOE8Z3EmSN0xnvTYJj
	 UVWansECrHKT3Y0Funv7vS0M0WYxgttRDUQvA1P/7Ox3NSyTNXTXFfY1dkebSIEBX5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359538;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LeQKe6QZdevqA2wkvfkZWouo0N9HDQNwh4+Rkr4pLFg=;
	b=Oh7F/gyg/2YMYX326INj0IbdedKTsksO5u6MTBos6GGGbEt3CApILO1wWw/buG+gqsR7
	 NHbiK/Azn+rQvsfRimMdC1GtmsGWVruErVF4HHGzd2vQff1siKa9O27OY5r75731Pc6vy
	 n2phIm9gFu5LEXYujQ4EqnpDXkg9PoVqD7eE+/A2b4XawaHkZ4kcNfgJ0NL/mMiUwD0B2
	 zZLzgNlyABwXBLhas4vne0rrIObGnQHGppSTEnNf6YOacENIchuHywSwl4rjdxtfnviAL
	 1HpfeYGDEaar8gAPXwpCVTtnqIl+jvasxZLbfXDbqCqYeoLUgA7x/2cYAkkLLpRN4Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZRgAY+X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F6D1606A31D;
	Tue, 15 Dec 2026 18:32:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZRgAY+X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E85461F01564;
	Tue, 15 Dec 2026 18:32:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797359538;
	bh=LeQKe6QZdevqA2wkvfkZWouo0N9HDQNwh4+Rkr4pLFg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hZRgAY+XOu9UA7UVDEMq0fuYZyKo8N+s6VAt28qIwdkh+Q2A+BL9F6RBJdhj0Acw2
	 4vuVFbzDENdFslfXl8NQu6KpfRTRnb6Ry5noKADQduBt9Z6Oz0vSbTwbuutbMnC0Or
	 rzDeaK9idgjqPjWlqCicbpb3RKkCeVllG4BqHH5A2JNu3IOpST/FvIuGRyieDs6GHo
	 P9RBCBkesjdGNd7Hrh5RKMdgMsZKLFbVv+n6y6Ffjd4Yo8dRYntxnNqsAgTL+YRlIU
	 3X636MCQYMTvtXqYHfqtrtp2TQU2aIsHMKmFLcfUyawJ6aFaJpDdbIU+PyS0A0UFlS
	 btmX3kEkzTvhg==
Message-ID: <sashiko-outbox-271242@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] 9p/trans_virtio: set up the channel before finding the
 virtqueue
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuho Choi" <oss.patchbox@gmail.com>
Cc: v9fs@lists.linux.dev, virtualization@lists.linux.dev, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261215182251.3099912-1-oss.patchbox@gmail.com>
References: <20261215182251.3099912-1-oss.patchbox@gmail.com>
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
Date: Tue, 15 Dec 2026 18:32:17 +0000

> p9_virtio_probe() sets vdev->priv and initializes chan->lock only after
> virtio_find_single_vq() returns, but the virtqueue is live as soon as it
> is found.  A device that sends a used notification that early (the spec
> forbids it before DRIVER_OK) makes req_done() take a NULL channel from
> vdev->priv, or take a lock that was never initialized.
>=20
> Set both up before finding the virtqueue, and let req_done() use the
> virtqueue it is given, since chan->vq is not set yet at that point.
>=20
> Fixes: e2735b772032 ("9p: block-based virtio client")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215182251.3099=
912-1-oss.patchbox@gmail.com?part=3D1
