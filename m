Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851933;
	b=B65Epr/SbNJLlEb386C4DUf3dMzPNAabHZTITZQDE9VngoK9epxXKfxaYizMqRJqvaFq
	 otI0jBx9t6uKp+l4zqYa+Yh4Mwdvn4rdTQxjtNoxbcnOhe2Pe3ujPxq2CYhZCaOITkowV
	 Xhwcg9CZqHpppMyjV1Dbv5Z/URIz5ew5B0l1GdupEPi2hcUax/8rZI1/4cTf7zl+gw/ya
	 1w5p1PYRhIGkx/p9TdAgqg+rjaoDKfUgDPHpm+WGAZHtHsyZbFJwYnp9kqClZMOWzAcnW
	 vvwI49M60qjcgOX4npr1u665kzwllOcF5cg7c/gBPFtv39CdA1dNknCmargXiiRhvAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851933;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8AJwqDIxPf2SR0irLX7a88uX+uR26uVNEitfK/IC5R8=;
	b=2mEF7zASgjyeo3wLfdl81vkW+4U1wRbjh6r5iLHywIhHhpp8Zypgg575uUKH05ihFqiu
	 2KAY7Xs3WLuGravh5yDIVgZNAYBZe/GfvPipStsuYqvqS+eEanuLvwpBQk34/ADkPr03K
	 clvD6YnQ5IHA690nsk/d4eBGvNfCg5/mmal2O8kxr4/Ypc7pXARanY+GSJcTLtFNlDwsp
	 e+NQO6Mg5YUVnTRDAi+ngDORoS6MQxItbd2wtbiXVD2kXg7Gng13YK3s9OVeEosxh1OA/
	 xWYQTr6lMzru3l/+eAKPytfdmdimCway4GD948+f1PfYQnt49GchRZxr4J2TjFRHf6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=axJDF4+E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEADE606A329
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 21:32:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=axJDF4+E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5735D1F00A04;
	Wed,  9 Dec 2026 21:32:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851933;
	bh=8AJwqDIxPf2SR0irLX7a88uX+uR26uVNEitfK/IC5R8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=axJDF4+EloHakaRYg2OH4wJiHe6FrQou22GS0wULPecRHV3gOCYKsa1wcFiGXtnF5
	 8nH1pnTrbag5MCb0LJ9J3ZnF6yHKtX2ri8qbzODof703AtN3YMndv2nvRmOF49TrTW
	 /SEnL9QgSrM6tgQ7sfUyv4S6jfD2eeUDsRc78/O6J0iQ+lSVNxQopK7XLm+JYgQ+NW
	 W41o3vON81JL5SfXZSjCcOt6QkyXltz8+hh4iFcEjPJnvX0L1LVQQA4EgJmLAi8aha
	 QpM9nIH12ZVMIlO6A2wDBcP3B4zoYnwuuZVIdbgPECH7kNRB/UZIuWUI19S+18wE58
	 /VY4dxWwgEuqg==
Message-ID: <sashiko-outbox-259755@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 0/2] vsock: clamp SIOCINQ count to INT_MAX and add
 regression test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ryosuke Iwahashi" <ryosuke@ikotaslabs.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <cover.1796693971.git.ryosuke@ikotaslabs.com>
References: <cover.1796693971.git.ryosuke@ikotaslabs.com>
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
Date: Wed, 09 Dec 2026 21:32:13 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("vsock/test: add test for SOCK_STREAM queues over INT..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796693971.gi=
t.ryosuke@ikotaslabs.com
