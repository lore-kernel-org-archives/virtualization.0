Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796443315;
	b=h+jz+DRMW++hTA39M4OrcFpGTjWVRIyVAKHS4pU/Y0zS4tR3cWPVr4wdZ13Vw4VVZpTl
	 J0MEete7IxDSYrvoy40mxHStACH4E1bSWWwpT4S4H5I3Fb0tz2PUj0eYG1yRMtjcC2Mgc
	 j1mVEhw2b2BCzJgrbrcNxYpttJNvO1sO7MO/pWvM+6NkKQ7CcZAqH+EMnyMmAlAL2l7b4
	 ct3BOz6KudOechSOmwBUadAhcnlsBwqGoR4HMLDVwFcOuDknK1Q0LyVW2AR4WCKAo1pSO
	 X7i7I909jS6XAiMOgn3QGWXYMXcpwwlOz8cacemIx+AmPIj1bgoB7HQ+8IY0az7qnQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796443315;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=jnLpeVJaMFeg8wtPclOFUD7VP+k9JkJ/NHBJFVeert0=;
	b=F5rxXhrq4yvtzjhjGI0CuXrtXePhHp6aeuqy8jSwZdwjG/wuEjnxeaJPetzSNbJkLZqf
	 ndB5MOPpqXoffAXqzCHgVAbOE+KZMwIqtyw+4s+jDcdg86dhnW2pCk3HUaqwpk6OSYAoP
	 ei5zi4rXCGNDSdpiETS0OCmucYWrxAr6lAOhO4/EZnmF9ehsg8h6hwTZIJTVEFDwxpANj
	 m8ZkPjO6mP4FDyZNaG8C6nPSHM2aW4+RobHK6UuHQQ1LW+q0zg3V/ZmQJK1UNkur9/YG4
	 ZtrcEm2KulykrWT7xLRXrLbHln+xqRt4WCljcclB6oYIKJM/bNxRNRe6qBsLbAVkRMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XBYqLkiK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F2B1606A33B
	for <virtualization@lists.linux.dev>; Sat,  5 Dec 2026 04:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XBYqLkiK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9BB21F0092B;
	Sat,  5 Dec 2026 04:01:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796443315;
	bh=jnLpeVJaMFeg8wtPclOFUD7VP+k9JkJ/NHBJFVeert0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XBYqLkiKWb6935g5F0L9fLWP1i1OT+rligxnflPlyZLXZsiO6mskWuy2f5bN/g+tc
	 UZKlLr3OZ3mOv843p/UuIdHQEYGu5YWRkAIkib/Ikc9wpXb3eucc27zdg3HX/9aN83
	 4H496+lUdYj/lAKK2g0rn0YrKVgvECW1T6dPaqF08QPRwAnc0qFB15OWkQLaUE0Ac1
	 F1O/FXvxuGNSPYjr3bFlvqSrDJSfjfyVL0zwXMcZibnHYIubb2L/LQ+SyzcbdhXXtD
	 RkjVUz958X+6sjluedUUgvXKADEY6cjJKmq9ahiZ8LoGDlAydSmeZJJoydOUEFp3m0
	 hrVVqqP45hOSg==
Message-ID: <sashiko-outbox-251044@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v11 0/6] more virtio-net csum hardening
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261204.rfcv11.99731.0.zakinko@snowrabbit.org>
References: <20261204.rfcv11.99731.0.zakinko@snowrabbit.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 04:01:54 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 6-patch series:

- Patch 3: no issues found.
- Patch 1 ("net: account for ingress-resolved virtio net hdr state"): 1
  potential issue (1 Medium)
- Patch 2 ("um: vector: trim skbs before verifying the header"): 1
  potential issue (1 High)
- Patch 4 ("net: resolve uncommon partial checksums at ingress"): 8
  potential issues (2 High, 6 Medium)
- Patch 5 ("net: virtio: compute the outer checksum of non-GSO t..."): 4
  potential issues (1 Medium, 3 Low)
- Patch 6 ("net: add a sysctl to opt out of virtio net hdr check..."): 1
  potential issue (1 High)

Detailed reviews have been sent as separate replies to patches 1, 2, and
4-6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204.rfcv11.997=
31.0.zakinko@snowrabbit.org
