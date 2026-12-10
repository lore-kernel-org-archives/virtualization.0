Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927776;
	b=BpZPuqQVAk86liYNpTGa0OV5re1XJRegYPQJQgHPkY0woRDMxOW9wbAvsGNANraM82Hl
	 LqKyrsUgm6TE0u6NcUBiughxZ+NVnysK+QY+sAP6+4YW658I0tQjSLUKkt0/RpeeP2uiL
	 bUnQjUatSJKN2Rj5brSFJtefr1XOOG87cuHTN8dCBug2Sn1eDZ5eOlkHjYHw+FHoE4Idl
	 rL7bqmXQajmTHjY2TqC0iykve52BnaHL8B6w2UJevIK1y2/+9B940paWM9iALd99lzNkR
	 cRe1Aw15I/IkhCYGJ1+FJTkUibmwuKKuG2P97eAKSYsoyiN+/cIn8BykuJv+0j91z2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927776;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XyDf/z24kJmbee3aT6tb2eIjUJ3GKOUs7A6Zrurw2zw=;
	b=Jhwltt3a1bt5ftXDXuDh3LpQ+3qBrHVO31z8X6qXGVzZD5jfh9IqyfRbmIauwrLPriwg
	 rgYrqXh/UiawGeQOJhCCJk1mWlYkbYM0s3xMPySHqbn4EI6v4GZN813qhXnW1RWDKyL2U
	 k/kLq2T+1CX2Fyig6QtIlphTC7AS2jQLyvhsNELEiP9MbVXu3zoJ5HKWXCNzUXIWjuxrc
	 B9cGv6wTpnnJrd7XnkseODLLkqMnAJUMsQk8kOeGKbvVz2k9jGgTUrQyTSRGkV1CSPxXH
	 +kpHGRxgPGkoZRD+qJ/0huccuuRliBalai8f7JeB3xKHFvM6Q8ca2Z4xGqurQXKN4uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ftvM/QTn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A6DD606A33B
	for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 18:36:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ftvM/QTn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A878E1F0092B;
	Thu, 10 Dec 2026 18:36:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927775;
	bh=XyDf/z24kJmbee3aT6tb2eIjUJ3GKOUs7A6Zrurw2zw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ftvM/QTnnuEqDK+EE3FbmGZBR//Dl9J0AfQoHtEMdxvo8NLkj4Iy+up84Hg+FIuem
	 bhtYnXIRT+5wix2jEerQ38LIyho7Se6u5yj2i8jSMQ/LumXVNsPhnRbUK3VkRjggyl
	 6l7sn27fSYt7VbJ9gsLOkqN2ufJ5l/KaTbpMLssTohcJuzPtlpaFBb7G9s105OGuGv
	 kI2LNOtLmZNuCHp2VuvRHWQzWzA3/CFSd0hDWxEEUSpQ8NHUPaH+iIDpCVxkQSr0Y/
	 de0NwTw5G+bg6cgm3K9aMUd1P3Na/nlb0o3oH8WGxIfX8+o2RAETSasSjMbjk7OYmi
	 lSTf1qqxJSY/Q==
Message-ID: <sashiko-outbox-261862@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/5] vhost, vduse: honor IOCB_NOWAIT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
References: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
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
Date: Thu, 10 Dec 2026 18:36:15 +0000

Sashiko has finished reviewing this 5-patch series:

- Patch 5: no issues found.
- Patch 1 ("vhost: report the IOTLB file as writable in poll"): 1
  potential issue (1 Low)
- Patch 2 ("vhost: let an IOTLB message write be done without wa..."): 1
  potential issue (1 Medium)
- Patch 3 ("vhost-net: honor IOCB_NOWAIT for IOTLB messages"): 1
  potential issue (1 Medium)
- Patch 4 ("vhost/vsock: honor IOCB_NOWAIT for IOTLB messages"): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1-4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-nowait-vho=
st-v2-0-4fdb58124b3c@kernel.dk
