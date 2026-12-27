Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798395204;
	b=G/GwQ1tMQwJVx/0cvImanLpDO3KjiOms+7nPJr21VjK2KmM3ZUghe1vWK/QeUvMJ1eo2
	 UD50uQZQwgQ/GYhAMgYv4zH24LfIcmJY0TK9AYbMLD7wiwN6hq/ECYFO0tImz4layXgfJ
	 9zr+PjSzKmVK5Uadn+u50Kz+MooOo9UtTP+WTWU1Wy0CnyMM/fIemIaW3DjSgbKQXyHkg
	 59ZS+R3VOgKx16qCaCysFdFJHO1GnBbcFxgXzt8zd3lXTCoVPeiCkQTV7aK4fKEWTsjVs
	 iMjdHqPsua77m0IzDMupzQi5rrF2Ck3MurLMQM096H7+udsSgRLdqtJ7jvmv3WWGjjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395204;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=M+tT2X1D7C2BWdFaY3xitEg7FhhEjA8RmVJVX+w/yH8=;
	b=UFmSf6nM77jIn4ML2YYfM7wsjrGzuEZ9jlSuqi54srWYIl7zzyBaBmzrqMUht9IPZBdL
	 VeNLittejwhbSNg50Dr+65oTJkJYukA9gfxuL+ImA99WluD8q1AbA7JHjPpGjoygEAHJJ
	 o+lFnnSGm8kVol0fxZ5zuyL6FOQEOp+4c5McXKfAfDI7V8ftTn1z2b4zKqP3UQZZNcrVP
	 IRviJElsXVf6+auH+ocKVVIbqoHzzkKApXWuUGnBCzxVKJyku2z6TwYy9RblBtX8ZoSIB
	 2jU/eCjOidJj+afRtLNs3u133ylsrH9phdXt3MkriANAi4Vu3J1P3k8JTvz4W1K/qiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1VQgjZp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 716E9606A320
	for <virtualization@lists.linux.dev>; Sun, 27 Dec 2026 18:13:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1VQgjZp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEF741F000D9;
	Sun, 27 Dec 2026 18:13:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798395204;
	bh=M+tT2X1D7C2BWdFaY3xitEg7FhhEjA8RmVJVX+w/yH8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U1VQgjZpxX19XY2SNuYBz5CIn/PP0hNWeeoIPdJesxV7LE6e9P2Q34zC8Khj38QGh
	 QwqFtambYsRn7km3qV8LBWpM+gtpo85m6a7h+1kZoIM3D3NIMNLn2LCDsHwkD7ZI43
	 zws7PFjvakq62USntHXTVQ+SA5+YbjNbkcPu5REXu2CsNQshHBvALWdEPPvfOaoLP5
	 2kqZuiQCMblu2YI1uQrrINIb+pdBpKuTeOFK5XPsF002Ceklip7MYIm0jrHjwGH1/1
	 YBL+P/iceSk1TjpWkBwF48JKHErF241bRP486IcaD67E90mAZw90PwlGNqeP3Ty/1s
	 NDHROSn0n64FA==
Message-ID: <sashiko-outbox-289731@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 0/2] bitmap: add bitmap_empty_from() and
 bitmap_full_from()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alessio Maroni" <alessiomaroni0@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261227180344.65232-1-alessiomaroni0@gmail.com>
References: <20261227180344.65232-1-alessiomaroni0@gmail.com>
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
Date: Sun, 27 Dec 2026 18:13:23 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("bitmap: add bitmap_empty_from() and bitmap_full_from()"): 2
  potential issues (2 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227180344.6523=
2-1-alessiomaroni0@gmail.com
