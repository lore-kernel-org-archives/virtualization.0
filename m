Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526379;
	b=ka9k2KKWDFYGb2FP2SBxBTlYguoOF5UFnCtSHAMcuDv9DqePcRAeWvloeK2fZtqLSqMc
	 qtrzY1n7PtSLshCMCGC9m7koI3OWmD6fh9OE2Tw2VW40iebfit0QgxbF+fYQXsJtJyACt
	 jthNsF80aBMsDDHbFCCfH2dGbCM8FqEVMcygx0CRb64LKuxVytEpDM6IDRozSxs0iV9BJ
	 4xh/IUK7kRmwIyZwlmtQlZjexlw9syWRvOex/x/4Beu7rLRsrq1XF1IPWIEtrLchKSk+G
	 aexa7iTAsc7GEjA+xt6HR7xOOgAwX9KprkdEQTyUypFakNzU8c/jSQV9nKlzMmqmlUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526379;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vOszsMOqU3carH724WdHi+aVVG7+7FnK3cl6qEaOgX8=;
	b=FqLtu2X2wBhlMiv4TGwllEZ4s6CGnzPQlZpiylbfl7VfB+N5znnotI8WQD7ZZ2pPJMwZ
	 A3zU4/yZ965T4vq//SM4cPcAbLs1jy13vsMGqxmcaBlO5M2jDqsiX4aSE4EAdgZqyT4ls
	 F3To6yV8i0XfK9IpzfTRWFSozsFvJK2I+D4EV7sC83cyYrSaVJeUGG76hnD4VjonoO9cB
	 LQ1n/1UuOqadGPmlbVVqjbf0MH+++jczzuTJiWlX7SVK2hjSahZMmmu9y1qnZOSG84lKj
	 n64ciX1Cw3hj5q60hgm//WJDy3nyszkEXEO9fSZNdjRL/h/R07aWhdPLFa37Ow8FLGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=baUzWpEJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C65CF606A688
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=baUzWpEJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1EC51F000E4;
	Thu, 17 Dec 2026 16:52:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797526379;
	bh=vOszsMOqU3carH724WdHi+aVVG7+7FnK3cl6qEaOgX8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=baUzWpEJLRIRCTuy47jLaUT3/WqMgSmP0AfYg6pM76TRhBhYNK/fXmIMkR6PNB7ui
	 5qPx/7HAli176YcrtE+3LE7KalrHp13URhiBgKisIUDB/FFY3OlhYgKV0Y0iyLiu7X
	 bPFdUZX+I+1ZLngDMn/uc45eL3p57AwAw6xft1fT6OQBidE3Wg2IA9GlXnMA/mSgHe
	 AQZy0uTdpLn6XJXcdAhw+iuMF2WXVdNY4ClOKOEFEPJQiKIZu6AIpZpSAGzF7N9g4P
	 bFfcKt9XIkbs4JmxcDv3fiZUzkhCxTnrVmdYEJQfMXc3Smw3xM1resP1Dc4KEeNEa7
	 8NsEV4jKOtk2A==
Message-ID: <sashiko-outbox-275704@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 00/14] virtio: support devices that own their
 virtqueue memory
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jasper Wise" <jaspwise@amazon.co.uk>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261217161924.1174113-1-jaspwise@amazon.co.uk>
References: <20261217161924.1174113-1-jaspwise@amazon.co.uk>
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
Date: Thu, 17 Dec 2026 16:52:57 +0000

Sashiko has finished reviewing this 14-patch series:

- Patches 2-4, 7, 8, and 11: no issues found.
- Patch 1 ("virtio_pci: report the length actually mapped for a..."): 1
  potential issue (1 Medium)
- Patch 5 ("virtio_ring: return -ENOMEM when a packed ring mappi..."): 1
  potential issue (1 Low)
- Patch 6 ("virtio: add the VIRTIO_F_DMB feature bit"): 1 potential
  issue (1 Low)
- Patch 9 ("virtio: add a device memory buffer region allocator"): 7
  potential issues (2 High, 4 Medium, 1 Low)
- Patch 10 ("virtio: locate the device memory buffer after featur..."):
  4 potential issues (1 High, 3 Medium)
- Patch 12 ("virtio: do not apply the DMA quirk to a VIRTIO_F_DMB..."):
  2 potential issues (1 Critical, 1 Medium)
- Patch 13 ("virtio_pci: support VIRTIO_F_DMB"): 1 potential issue (1
  High)
- Patch 14 ("virtio: expose device memory buffer occupancy over d..."):
  7 potential issues (4 Medium, 3 Low)

Detailed reviews have been sent as separate replies to patches 1, 5, 6,
9, 10, and 12-14.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217161924.1174=
113-1-jaspwise@amazon.co.uk
