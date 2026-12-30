Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647527;
	b=5RI9qNIiQHI3k5DpxPvK/3lBOFW+LNcQBvyEijH7bgKis8CvsPei+N2ZQ9UO0yeddzcN
	 U1baFI7J8+kppH5btPTM91j4wpFpKt5g62vMDRuuvxxE82iACezRrN7UoVAHE6iILkcfR
	 4G1gNuthuFE5otmd3V56Rw8+Wa4ssuxBGjUPRjR1mR2gdRoBTiBf/WddPsNRll312Wa6I
	 RA/vtRjAP1uUXI/DNsk9rgFJPe28daFuviYfFy1Qo4BGybbet4MIC2e72Sg25mwlmVg6j
	 PiJFnvnzoAUgTJO0iVkOSrRdecusJdkizLLqCpryOgm6JV1va2zJcPQlqlWsLZgq43w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647527;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=t/PS5LE8e2Agl2nFxU/IBDt5M22etapomKDbWS9ukmQ=;
	b=t4pMRX8WKgMsWn3IbXsn/uCMj4TfIyaWNRjiuKsxD8zmDhfkdmU8P4uP/tikZaqkDZf4
	 btBaAAjgU2t8z6iSEqsob8zBPxhVHmZmUMb1Gq2dvZJh87YPjyNsI/Su/HERlIYwIOQyJ
	 PoQwj+LapGbAL277PbeMpYxYUaAE4ZjdrlPoFejv6/S/okd99FXQzCRjO/J1IL79Y2xIC
	 +QqO5UgFSGFnlm9DJ8FOsASsTc4g1TR7XVCrwlc9TDwNthaI7J/c+Mj/gAMOPjBJdlbdY
	 5t9R3RmSD+HjxabKJG03pQyLGbsOsAx8adcqXXKbmjolNvmKeAFtQRBhMwnOIS8/T0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e4OzPkrx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE35D606A685
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 16:18:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e4OzPkrx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F6981F000D9;
	Wed, 30 Dec 2026 16:18:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798647526;
	bh=t/PS5LE8e2Agl2nFxU/IBDt5M22etapomKDbWS9ukmQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e4OzPkrxHcHsW+Xq8gpIIuVfdNAyMhWN+a2DptUmuHZxEVp16qTOHAUan9liPqFg3
	 R9fAXfDw2K0+4Ns3HrCT6KSpOgQ2ITKUVo05K8LKJk1ptXYy98s3oHYnaJNtM16cjr
	 R+bdff7UCIquDXWfQCIH35/h5M7a6HD0g2sFgLa5bu/EVQsuCJ0zsfy6jqGQNWtHJA
	 wh/Hw8Ca1VKKcuQHEltZgqTZcrxOHNBRRZZLrQIljJ7Uv5rwvXdLAQMq+s0q8KUGBe
	 E1tEw5ALURHiScrtp9A1ISSoTcuMgkDNwx+Gty+0lAFhoKZYAcIRT/1+C5DktJjtt9
	 DvIylm+hswvRQ==
Message-ID: <sashiko-outbox-293057@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] virtio_pci: Lock admin virtqueue info across
 driver bind and unbind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shahar Shitrit" <shshitrit@nvidia.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261229161905.37776-1-shshitrit@nvidia.com>
References: <20261229161905.37776-1-shshitrit@nvidia.com>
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
Date: Wed, 30 Dec 2026 16:18:46 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("virtio_pci: Use GFP_ATOMIC under admin virtqueue spi..."): 1
  potential issue (1 High)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229161905.3777=
6-1-shshitrit@nvidia.com
