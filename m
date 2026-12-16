Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439286;
	b=baQgN6xGsTAAyRwnBYNtj9ara8qqdUd8B5OsG+N4A6eVmlA4kWb6d3yYg0uzWxXT7Mrk
	 ALKCgXARUL3o2F/4Y8ewPdeKqXdc2znx0Nb7dyvgk+r2uMYUdZE7jhO0fCnOjCjIm/zoV
	 0t3YX0YmM6WuOJFtM5upSnhhOPWeKz7Iyo89gc7GZxyfz/uTm1VI/whXdtZcKfKxs2maf
	 vo4Qai2Ljia5YjTEvCQ8j3aDX/fouMRTdosscoZTOYnE1OyRIDoYWONrUUx7fDuTbl8P7
	 3LnifBg7ncSkNyvZXjBpa5aPvkySgyPaH5kPKmWZTnLYQcT7BytnpvI0wCnxD2HrqFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439286;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=88iWYpMNdn/d73RpI6OXo86vCJkh1hOUMs7FxFfpwu4=;
	b=cxp50Apf2HJ+98DpNCmR4zI5xh2ZVey3ZjFvhrfGrZuHwKMbYhv5z6WoaEmc2cbfMjLB
	 QGRfqA39syh/MZ18w6WAa9xWDBolc27WdB+OZ8+4lBASOIcpf6eJ55qxkyxFtL2/SbNw6
	 LU1tRnMqZlmjKVQ9EChlzlI9GHSw8HNtGEI94yHUrn+gEVQDXzb1HZkM5Tx85RmXv8YJ7
	 zGItE2P2sB1p3rAKuobAnDGeUdlNx4Sj9J/7Xa62ABVHsxWJ1AHPTF3NaBwTC/QkituWq
	 vaU9+EUA4v3kM89gtK92Q6EoelY9LFky3U7cpSCvF7kWOs5p2r2JOKeI6mNYHUdHCdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ws9rZBQ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE168606A31D
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 16:41:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ws9rZBQ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 407611F00936;
	Wed, 16 Dec 2026 16:41:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439286;
	bh=88iWYpMNdn/d73RpI6OXo86vCJkh1hOUMs7FxFfpwu4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ws9rZBQ5wrzQyJoLczi9GvicWYJRgUjaiZVohXA5xWaxc0E4M4zL4bd2321VUQajQ
	 p3ALjkVY+Yp9S+1c7iMC0ppsrCchvk70uZVoNrlrD8tX19zMaIU0hspWBjuXfmMVI6
	 wwZTQzzlLXauTN1WrbH3OwuWmNSJv2OeVx8DbCCPLXmu3RuCrXBjIV50CDyT3O6kfh
	 4TkhJv8cqaa9yDSRllazbaJ0x7AkTwjTs5o09cT8/PlchOcFR3IjdNokmH0IfiDcTH
	 8sUeCoHPsVnx+PIh7jiZ1R5QJGp2FcNrYyPy43v/lQjPCx2xOZEtED1zKOb7m4JBS3
	 9wPvDcCyhReeA==
Message-ID: <sashiko-outbox-273501@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/8] drm/damage: Add framebuffer damage iterators
Reply-To: sashiko-reviews@lists.linux.dev
To: "Thomas Zimmermann" <tzimmermann@suse.de>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261216160334.63561-1-tzimmermann@suse.de>
References: <20261216160334.63561-1-tzimmermann@suse.de>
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
Date: Wed, 16 Dec 2026 16:41:25 +0000

Sashiko has finished reviewing this 8-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("drm/damage: Add framebuffer damage iterator"): 3 potential
  issues (1 Medium, 2 Low)
- Patch 4 ("drm/ast: Use framebuffer damage iterator"): 5 potential
  issues (2 Critical, 3 Medium)
- Patch 5 ("drm/bochs: Use framebuffer damage iterator"): 4 potential
  issues (1 Critical, 3 Medium)
- Patch 6 ("drm/cirrus-qemu: Use framebuffer damage iterator"): 2
  potential issues (1 Critical, 1 Medium)
- Patch 7 ("drm/hisilicon/hibmc: Use framebuffer damage iterator"): 4
  potential issues (1 Critical, 3 Medium)
- Patch 8 ("drm/mgag200: Use framebuffer damage iterator"): 4 potential
  issues (1 Critical, 3 Medium)

Detailed reviews have been sent as separate replies to patches 3-8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216160334.6356=
1-1-tzimmermann@suse.de
