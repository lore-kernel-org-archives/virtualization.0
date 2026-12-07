Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645642;
	b=YuTiwWqzoFTXod0rOHMeA0J7NZz1sO2FhU/7iHQOauUG/3Si4Xgr7XNEx1Je0DTfc+0H
	 +meb24BBoZ89Gk/K8KG6ZpQaDRWK2KXVOAwvcq+N4RI4liumKleM9WSMtkrzml47L2GGZ
	 xRqEg63j1qUeITsyKB5AbI4YvA9l3wHxZqIBXHFMYDJjiIDFjZQkodO7ER5K7ev8uJPkX
	 FTzFS0kejxCFBZFW+c4oOzlwHCG4i67EsDEsMtVRZckqKyxzqpx05W19P+EkMyldYfgsI
	 CguyrDeRjTcv2sxoIs55sCpTYi7uh/tXBbGAjQ6nB8vQJX2AskFND00MTljDEEqoN8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645642;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ojab+ywHl8bYtepmVV2MMDgO5WdfBkvx6x8lHn1uY7I=;
	b=IBnqDv29LooIz728A87bDotiMwedu1cSL3v0rL2fr3qC8ls+JAoevtXVpGiePIaNDSRM
	 ra7TRJaGACitbVw6etP9zOxUnXkxnDfbEfgrT75Any0TCDkLzMghusr1bMr1abto06jAN
	 DBU6nOp/VCXwFACNKZMHKZo8iDY5sxQ+NaYFB9j/YoFrZbgFMkjAw1+tooDkqx2k7vuNL
	 HT5CPepdS8DYYhJeFGZ29RCX07oM00Pk6UDeR/FNeM/azxa1EDqHBNjsQDNwxPRMFjRK6
	 l+t2A+FcyMAXrDD+c9tGi9Er/QaLsRQI45fKebS5Mci04hgt8GFbVfV61X9p0MENIAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3db9xWS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77085606A31D
	for <virtualization@lists.linux.dev>; Mon,  7 Dec 2026 12:14:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3db9xWS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E70BD1F0093B;
	Mon,  7 Dec 2026 12:14:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796645642;
	bh=ojab+ywHl8bYtepmVV2MMDgO5WdfBkvx6x8lHn1uY7I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K3db9xWSVtThU9GCBNNzReIKblftbSe741XmxBdJbHVwWGr+l7vwEk6+qyk58YIUF
	 ch3L5CAcDBZnjIyQ/tYsYEkegkY4ChLeol1oiOdkSfLW4al72gjrCtg+fNd6CJQ0UK
	 zg3AnE0u+vcgq9W3MSBihaIzk+bMXkdXoqkNnFd9qgyVD82w0P7xRrUE//hfqps/SX
	 /qY5VEK5RK+2FcnbiqmK3lDw4jm3iuke3f89RRJ6s8aof7B+N/UUlF0yYvIQrHFCYz
	 5aWSAxDn3ZK9N86rtBww5l1wSTGieJglNyxWTxur59jPJFEdqmI00DE/IVvrKQ7r8e
	 cNIBDm/q33VgQ==
Message-ID: <sashiko-outbox-253995@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] vduse: Roll back partial bounce mappings on allocation
 failure
Reply-To: sashiko-reviews@lists.linux.dev
To: lixianming <lixianming.19951001@bytedance.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261207-vduse-bounce-rollback-v1-1-df63be90b05a@bytedance.com>
References: <20261207-vduse-bounce-rollback-v1-1-df63be90b05a@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:14:01 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

> From: lixianming <lixianming.19951001@bytedance.com>
>=20
> vduse_domain_map_bounce_page() registers each bounce slot as it goes.
> If a later bounce page allocation fails, the caller frees the IOVA
> while the previously registered slots retain their orig_phys values.
> If these entries are still present at domain release, cleanup warns
> and skips their reclamation.
>=20
> Unmap the registered prefix before returning -ENOMEM. Compute its
> length from the starting IOVA and the slot where allocation failed.
> Leave the bounce pages cached and let the caller free the IOVA.
>=20
> Codex assisted with comparing the upstream error path and drafting the
> rollback and commit message.
>=20
> Fixes: 8c773d53fb7b ("vduse: Implement an MMU-based software IOTLB")
> Signed-off-by: lixianming <lixianming.19951001@bytedance.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-vduse-boun=
ce-rollback-v1-1-df63be90b05a@bytedance.com?part=3D1
