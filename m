Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835032;
	b=Pu1xGQt/F/d7Vt2lAXymz0itSaT8BG3Njs+JD3wBSDnxa5acm2egqJjf+l1T2CC0numb
	 ny6BynWTWf45EOu3y7wKy9vvj26JMXidcNbFjg3BkC/ZjeMP8CU0kNTEyBmI28wIXvkoM
	 sNfJJjAZ1HXf3ioDVPpyi/9CbRBE76IF6+LM6U4NCU9ov1GusfjZRkBvfFU3tpum51v0C
	 NfeE4wuAD9RY7K7DVZhQbSKO8eUWN4LG5TSGb59KFMj9gljca7S2NQHSlBO+Uu+/WEAs0
	 valiJtFl13DFo6CGYwHYM3ZbWQQyCPFreDRW7D13p1OC/JdFZGMVo9VyJQOEadp3t4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835032;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wleKeYk9pFfSCO49Np7nnpUsSenZI5WTDm1pcI+SL6c=;
	b=s0xJ7oa2/tNolLJ0Mz34pgojIxhYCviFmmJIzUYWqhGifl3Z/x32TSK6NyDGJn7aYh4h
	 Ay+LhG2Zv3BG6Myh307L6cGslZTWWMjJfNlvYhzOSVN+MF/fJVqtYegK61jAKE7fI8q+b
	 0amW8DTztNQCv3RZCl6IqECVVNGHZAoMHfLf4hwmwjdP+jPt2foq1uq0XQ5wq0BzrYvdz
	 LzTI5uOr6xXpV1sTLp5vfkKfIDxMYpPtAP5fnKTuYrOWHw3iCNqbid4TNrSiVQA/0FaX/
	 bh/ayDIGUsD/ZGrFvV2nWTeO+xDqwfExcFJjOEW0j2rCEbiGnwyjel/QDauLfMZFxuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGyWAjD4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA9D6606A6AC
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 16:50:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGyWAjD4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35F221F00AC7;
	Wed,  9 Dec 2026 16:50:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835032;
	bh=wleKeYk9pFfSCO49Np7nnpUsSenZI5WTDm1pcI+SL6c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KGyWAjD41qawby99wzP0al/ubmvqp1doCrWTtiDt1y3oTC6MXpTOJBBA9Hl/0Lm9F
	 IG8YDkqJy3X5ECziDSMzm8FyD+r/EuRUJLsPX1c66WJu3vkPywhlFou8IPBWVxaB0q
	 +YsJv/AGq1Q3+1AnPk9WkS1qCL1oUNyvwKxmsYICWKEgEUQQTTnsi2h+fCuxus1G6J
	 fupNQjqrzBQofRrOjdgBhoz+T7zAJJzuNcn9EG4ICC8VD/eoOHR8EaVQ8MI4kTuiOh
	 FHXUb4M544pIbEqfD+HXgxncKnOuFtT/wTADVroBTqCSFmbi2a/XnsAnKc1wot39dn
	 RJId46nnaBPHw==
Message-ID: <sashiko-outbox-259191@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] crypto: virtio - restore the IV of a request the
 virtqueue refused
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jean-Michel Hautbois" <jmhautbois@baylibre.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261209163359.601162-2-jmhautbois@baylibre.com>
References: <20261209163359.601162-2-jmhautbois@baylibre.com>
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
Date: Wed, 09 Dec 2026 16:50:31 +0000

> __virtio_crypto_skcipher_do_req() replaces req->iv with the output IV of
> a decryption, its last ciphertext block, before queueing the request.
> When the virtqueue is full, crypto_engine retries the request (-ENOSPC),
> and the retry decrypts the first block with that wrong IV.
>=20
> Restore the input IV when the request is not queued. Updating req->iv
> only once queued would race with the device on an in-place request.
>=20
> With a virtio-crypto device throttled by QEMU, 4432 to 6522 of 8192
> concurrent cbc(aes) decryptions came out wrong, none with this patch.
>=20
> Fixes: 4e0d352af04c ("virtio-crypto: enable retry for virtio-crypto-dev")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jean-Michel Hautbois <jmhautbois@baylibre.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209163359.6011=
62-2-jmhautbois@baylibre.com?part=3D1
