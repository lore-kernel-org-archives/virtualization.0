Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402421;
	b=a+H0+ws2eVDC+/7L1acAKaoJyqNw8ShZ/6GGzYBRDZXwfAjE3IjXZ4qj7t4bFMfHafTB
	 zmEATXI3hsbflpZqcI3JW5LnQFIeSUqQNvhmYd5G9kRQHo9dxudOoZpi6b8aq5fSzZUkU
	 CzVVC7D8FirfFS90ZXIXW7FkLWkWX+Pzgu54kTmGv7NEUdQJcVcym2rIBypY0kMYkU/UD
	 JvWB8lE43HI5QDQPr06hp6TQuCYJ4EzwJPrUj2Bc64YsdpvkvQ/zFHMXJ/PlAzJ7m8Rs/
	 b8sYhRenoKZx9Aq6RPAqBa8ZZmV0aytMb2U7VsFLp1KQQvKBV2T7Ck1KXBUozCZ6hJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402421;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=umoVDFd9IPOhK3in0e0ZyTYd01O2Ixht6uG3PAs/b88=;
	b=RWNG5G2TRns4ykK3tcxXkKyGAzB4Xr3E/diSsdCzA2wlANWPy1+zmEIa9uE8MRlIXQHu
	 m104ZjPewEaoLpqzvNe19at+wP/TSYf+S/NsCvEpf7VVJOHxDlC75IGu3OJrcfFyTlmZK
	 LbDu8NuWyRjSaKZPtePxLBvFn8r2hmTL72KOhXzCeOd/sNF53gQSc8fQ9n5ekH0Ou8UAA
	 GcpJOpvDbx2zlU66aVxK9t6GM42aVgcBhZoEs5aPBy55dYjznuLnt1hzkjrehQdAcpB/e
	 OHk/Tx7NkQ66a/CeQ/mvKg9FLYybYe7jQr7k2DtZzh3eOE69QA2eXulAjsoWzZYV1XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mxQTBxvq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62F3B606A31F
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 06:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mxQTBxvq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BED561F00936;
	Wed, 16 Dec 2026 06:27:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797402420;
	bh=umoVDFd9IPOhK3in0e0ZyTYd01O2Ixht6uG3PAs/b88=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mxQTBxvqKTAPq5rUaDJhvREd+9s8ccppN1pEWtPBQ3kMcb3+yb7uL5k6AhHsvhetI
	 MVpsoP4yeP14qVRoNUGYcrE5y2DEnf8QvqMD2HUhLqewyx1dAl8mtJRYFwk0yGpMzg
	 NaQjZmPj3Lkt8FAVz2L9HLFudYlmIcQxjaSUs2rlQR0Y68ajVKyXkCQcgTPPgO0tPT
	 j8j21DMEYcr98OrJ7muBHSmvIgx+63dalHH2dW2LXxCfRmPgW2DD2NPSbHYo0Z8zLz
	 ZsNp+Br7utwEJq14czoOwdgYlj30JrZ9ORbFMlN9UoVr9aV8gxevYQvYdx7B3kM6eO
	 EjqWZ+PoB/pSQ==
Message-ID: <sashiko-outbox-272308@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] vhost-scsi, target: validate T10 PI scatterlists
 supplied by the guest
Reply-To: sashiko-reviews@lists.linux.dev
To: Paulneja <paulnejaoff@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261216061103.2950294-1-paulnejaoff@gmail.com>
References: <20261216061103.2950294-1-paulnejaoff@gmail.com>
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
Date: Wed, 16 Dec 2026 06:27:00 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("vhost-scsi: reject misaligned T10 PI segments"): 2 potential
  issues (2 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216061103.2950=
294-1-paulnejaoff@gmail.com
