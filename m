Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029538;
	b=aufuBlZEncM7U2hOMu27W2G7dqCsGCalEQAaB7ejodOqUUhqKcaAxx8EBMrfNW5LcCpM
	 kn6WsMGdW4tQWo8KvpjfCrfClAeqQArydEKVCaU7m4xZAAalqEczqetwOnqO9fRSAuzab
	 BZkYXcD4co+jihPdK5AJhxMHyA4AXVqh96MhLBLw9/yasvs3qWJNMu2ErvVmnZNUWPaAl
	 1c/4hzsdrCRxCGCTEl2lfNDjEYNuWtcNVAg9Mh2iokVS7WWZHbjtyZDKuARBnuimxmMHz
	 8973mwmLs5zbcN0KK1fw13m/39+M1k8/eo6D2c2Mn7RbkfeVG66zCqXs8K94WPRXH1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029538;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=euqe9nDlXMuFyfI1DvxLRyXqr8cTaTKzMgo9bC4ecLE=;
	b=Aa4lkT4CTiT3b7vP91FNhoSsM34mxVCLPRTAN5fTNmw8b5yqrn1j+Q/v+ZBJ2Bp3Lx/q
	 UdmX4kJAaCj7MinnhKzjesg5+UuF8/vwZm/O2VVHJRVEccqgq1Xyiql4dpIo74TVnDfCy
	 MOGXngxK82+Oc49MRiaLCdpINMnyawEqZTqvMHitvlPFC3uqgJ5LKpHTppyLhn2oxd10s
	 gpJ0ipGFQIdT+Ni7CeW4rWAYmL/fRlEG2LKFmZx2JfkAIOuUirIT7c3k3lRBsLscJd81S
	 PpmCf4R0+lj+UPDfFCoMxyiaBb0e2XgzO7atUxelMFbCXfWlxaFBavUGox14GYjKz8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KvMwUyV1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 130E8606A329;
	Fri, 11 Dec 2026 22:52:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KvMwUyV1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 743A01F01563;
	Fri, 11 Dec 2026 22:52:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797029537;
	bh=euqe9nDlXMuFyfI1DvxLRyXqr8cTaTKzMgo9bC4ecLE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=KvMwUyV1NeyZ+5BYNd3C9PQvLVrdqxYp7T3MJj9Kw5dH1DUNV/uUmYZR4RgA0W0Sa
	 3HU4UX//Oo3qIN0URXg56y5GiY2EWcHTyAch9pWnMm7HFijGcwLbs+BZclmk7/F0VM
	 886pYqGCNwi73umljNEpADazNHSWHgSDkU1ijrfxcdPsVRNcNHTgJtWqCIcxYevSxZ
	 h2Yj7UZjlz4gk8xTDNSoh9q0pG+JMsga1NeDSzdnKrZ6hH7yUZeHDM7RCeKBG3nncG
	 2RlcxZN+4Z3KAGiW0APBkBU6qu/Nfgm00QpUBxRakb7OsKmzOLgybUAAscuXK3oiTa
	 dhlgwQvOUfofg==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id AFF3A369EBEF;
	Fri, 11 Dec 2026 22:52:12 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Haixu Cui <quic_haixcui@quicinc.com>, 
 Francesco Valla <francesco@valla.it>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org
In-Reply-To: <20261211-spi-virtio-dma-fix-v1-1-37aa264e6a1c@valla.it>
References: <20261211-spi-virtio-dma-fix-v1-1-37aa264e6a1c@valla.it>
Subject: Re: [PATCH] spi: virtio: fix DMA alignment
Message-Id: <179701171500.1909172.815639459519456900.b4-ty@b4>
Date: Fri, 11 Dec 2026 17:55:15 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1077; i=broonie@kernel.org;
 h=from:subject:message-id; bh=1CC0DZfbAfCQ1MZ5UX3s/b9VJp5p5kurzMVvpp/hxSU=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJl6uaouc16V57+3XyLY4pWFevtDiEel3nezRNfeiww5
 ZBsNV7aUcrCIMbFICumyBKXxf2yvuT1Gr6DC9tg5rAygQxh4OIUgImkf2X4Kzr/trXMhU9Rzy9P
 uFzWtK/ySYuyQnvmz7rr9Rev/oy3eszIsHLNrx3M7rWP1/Wa7T8m2yrOxL+8osJDuMIkwjVX9+Q
 cFgA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 11 Dec 2026 13:23:37 +0100, Francesco Valla wrote:
> spi: virtio: fix DMA alignment

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.4

Thanks!

[1/1] spi: virtio: fix DMA alignment
      https://git.kernel.org/broonie/spi/c/d59338d3f934

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

