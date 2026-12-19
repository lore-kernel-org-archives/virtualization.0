Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638806;
	b=qEv0B/0APtaaQTqC0TQ5VU/XXvNSNQUznLjRacw8OKB1o9jRUmOfYFMWPoap9+1aEobq
	 NwrXT9uEfjPdAzHbCqryI7JklPX00I8pPeqHiKIGzFJVE8Lg7K2qIwjODHKs/xeNJXO/S
	 T2v23vcnQ3Q/dsX8iOCRwVcQDx97qH6jHtdJzSkar1uJAITr7inSZOHx9FyqJzloHo7zV
	 UC2RBavoTiTj9uN3RhcJiat3ibvG5d/55PnBwfzsPa7mv+vqJuxdcQut3fKFY0YCctyd7
	 dRtnbt1kVxyggjzSBAVfpIgZ5dcUTX6BVDdBwvDvUOyK1KlGev/3+mql1BbcrYFIcYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638806;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dBQAxYZ5FC3l58zMYxmOM1ZclyxnzjovvFxCAwd9BJo=;
	b=vvqUfBvqyp2LaEuAqO7Y0/4rM1KQoL1+kinJVTyvU1tuFhmjvfe+vE2WvLoeiUFsGneL
	 WA3TCzur84Qlh/x3mmsT6TYRjWjQUFJZcnzP6YXRpzG2q3V0uhhxePJazjJtTGGHDFRKS
	 tWX/9P0fd7UXgvENLGAyQN7SyXy6XDpWRpgdxqdbZPcwRFExJNHe6T1QyvllZhBP+LQZB
	 G5KLCqyd6aLcEX78UpDbztTIMSouu+OTH/i8NjSn6dIx9Ag0NThta7NQsS8Jk+wwdTsmP
	 hWq2oGPVMoFP6PzEBU/VqBlrIpn06I77Twh8YlziCduA5BNy0giewYaIsL+urKHDAcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PqL9FB25;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C47ED606A32D
	for <virtualization@lists.linux.dev>; Sat, 19 Dec 2026 00:06:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PqL9FB25
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DE321F000D9;
	Sat, 19 Dec 2026 00:06:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797638806;
	bh=dBQAxYZ5FC3l58zMYxmOM1ZclyxnzjovvFxCAwd9BJo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PqL9FB25YKcIZpcIWSgmBKo4Qg1UffvjAyQPZJ3GDM+LpKv73QvwqZdUjuEhbH63W
	 TuBpZEHVIihaKnLh9bhSzLQbtCU6qWMLCIfLdN+2hN30GhSU5WfJokRmJIQ/6Vo3ja
	 uKf3/SPgb6WMH1Dm5LeO2r/1o30aNHkr8RWsxgk84FJ7MKZmZhm/wzBluwtHE+XDON
	 4gCO5P03p7PAVVb4Pvx4SuehZmp4MNBKYiCjiX+FthGQgHhRQ3X8iLQD2dta/SMWUj
	 M5s/OV7KVzTMhDiACqzHFM6bZjhSw8u/H24UUg1QSFdlVLWwfaGMWjXaFSZkPJb3yO
	 MiD0eD1dXiigA==
Message-ID: <sashiko-outbox-278845@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] virtio_console: Put device on failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michail Tatas" <michail.tatas@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261218235850.598921-1-michail.tatas@gmail.com>
References: <20261218235850.598921-1-michail.tatas@gmail.com>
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
Date: Sat, 19 Dec 2026 00:06:45 +0000

> If dma_alloc_coherent() fails, the buffer is freed but not the
> reference which is acquired before calling dma_alloc_coherent().
> Fix by calling put_device in the error path.
>=20
> Fixes: 1b6370463e88 ("virtio_console: Add support for remoteproc serial")
> Signed-off-by: Michail Tatas <michail.tatas@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218235850.5989=
21-1-michail.tatas@gmail.com?part=3D1
