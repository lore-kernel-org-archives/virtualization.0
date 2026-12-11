Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992710;
	b=HOZVM29LJQcQ3Cw0yx3Difql/oaFAq7YfMCmddze0TTbOv9avYwicD1TbtU+vmXhfTgJ
	 ozENEpgQ1wIJ4ydo2iCAjwihc5bd5HaUm3ZMwGywiM0E1cu3kEq9v76s0aqSjuLireU0z
	 yZGX3eaAAVUSpK2O4C39ErHIiNG600BK25t0cd9A92eB3NxF7uaMX65SsxHd9A8tTPTCG
	 aZ8qp3P1m8Qbd/UBJ0AgqDnWx/8HnWTrahNhK8rfVtd5pfQmp04ImNAxGzLV+1wAUcFjP
	 B7R8XiY0nmraglx9fyKuI6VwDMP+38Il1TKqiEW8SFSYwKTFj8aMfYeMIEBH15aYV9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992710;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=17CuAknIn4ZwdL/h1FuQ2J00prJuAzY6BvWPDd8wAAY=;
	b=1Sko6fPQIhjL6SbdgNzco8xAQ84dUwC+PyNY3ODpTRJtPR2bYKmAkbgUBmzV1r+nNqdc
	 PEGS8ktJC9C4PjemDqxguAoa751tSLWa9PePeDCq88vLamfbAqCcwMcqMnp4jvh+2/zNn
	 v6Ab40aBDsBXCwKZIzPLav1q51jWBJjI0gTM8NSPb40vQA3K8sZhGV2eTIRCtX8uSLqgE
	 MninjqN3HbrhIWnX+PjeMKPvjcahh9wdzygWlUTHfYq7tkho1vqvAsImE8F2PACD86kaS
	 +piiTJpX6afXEB0DnWnl8agQMUFV2NAVAgPrSBPL0PSKxnB0XGWKgRm1MMzmYHsrfLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GALPpBQv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02D93606A339
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 12:38:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GALPpBQv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8CB11F0092B;
	Fri, 11 Dec 2026 12:38:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796992709;
	bh=17CuAknIn4ZwdL/h1FuQ2J00prJuAzY6BvWPDd8wAAY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GALPpBQvGNRcJUsPuivwKcb5U6tS4tvba1WMQLcwZ8YWDC/Rfyk7KwuvPnjm94HP5
	 6KfGEzTDUL+2YtVTz9gKm/ERlXmiBSNJoBc2On5NUjsqFmALa1i4HUQKWQslMHbYKh
	 JfPOqZe2j2fdwYyasGS/cGz57QEZCvqT0fvQLKb206nJHsCvVqQPt8WsiP5UyC6Yyb
	 2eLuRpZFIXyfCIDRUqORL8XjUkQ2R7GhTyT566dYmAZbFlWfQbT1g1gf5fZTwvKkbQ
	 UV3NeoE8tCPDHBm/TrOVvk4MyiQsHTDOYXWC5fkdZcBa9MTF4K+2UovbuSeypJCgNd
	 5gssjw+uJPE/w==
Message-ID: <sashiko-outbox-263405@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] spi: virtio: fix DMA alignment
Reply-To: sashiko-reviews@lists.linux.dev
To: "Francesco Valla" <francesco@valla.it>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261211-spi-virtio-dma-fix-v1-1-37aa264e6a1c@valla.it>
References: <20261211-spi-virtio-dma-fix-v1-1-37aa264e6a1c@valla.it>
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
Date: Fri, 11 Dec 2026 12:38:29 +0000

> The 'result' field is used for DMA_FROM_DEVICE operations but can share
> a cacheline with its neighbors, which are instead written by the CPU.
> On non-cache-coherent platforms where ARCH_DMA_MINALIGN is larger than
> L1_CACHE_BYTES (e.g.: arm64, where they respectively are 128 and 64),
> this can lead to data corruption on 'completion'.
>=20
> Ensure 'result' is placed in his own cacheline. The ____cacheline_aligned
> marker on 'transfer_head', which is only used for DMA_TO_DEVICE
> operations, can now safely be dropped.
>=20
> Fixes: f98cabe3f6cf ("SPI: Add virtio SPI driver")
> Signed-off-by: Francesco Valla <francesco@valla.it>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-spi-virtio=
-dma-fix-v1-1-37aa264e6a1c@valla.it?part=3D1
