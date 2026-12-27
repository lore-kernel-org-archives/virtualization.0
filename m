Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798395198;
	b=01heMXlgbvTUr8M91FpeFpAmDGESUmFHheQ+Etg5wGPmWqq/4whRFCKfPYspjn6whpwE
	 qszaTDTfcilDxbdqGMNkJZDSL6Hyf/ZwrrjAjygtjjEG/FY24vuRSMOCMzgGpEXviGiSC
	 dc6WuFejFyXgk2WjpfJpx+D15CyemoMd8/ZuZSjVifGnDoGtvd5K3OU9XgsNLber3ckTs
	 yTP1tzighr6gqHKVmvUpRvfejk+KxuVFBR+kzP/KaRuCj2HMElV8VrrC5liF0gqBCoM8R
	 assUPi1gOMKoX4XMyqqkLxOs2jq7FYPWZ0RFNGRrsDLOpTy8QwpeXEzdbT0gZF8EF0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395198;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BrTq0HIL2v+89Yo44kfHwlZ+esN7zvHo+EjIGYYqfZE=;
	b=HsZu1GuvM+4elq8UJflolRRlmqZe4qKH8G6SJpgoSorx209CZNprMKz+Ok82HxnuPyke
	 HgXtWHSfcaH2gzHVsIb7Wxhie575Q1mFqZ/mvzi1mOx9gumUuyMPr3Eq/8538DfOHnTsR
	 f9VdC9iFU5FCmLbCMVZaF6NVsZvMis9xaDM73psYz5EEC6OwTJXeHwUQ9LnXKM9r3zoK7
	 AWSgkrHVg6Z/fJKDs5m7h229bNf1c+qjTmE6E+BCnDrqv7iCwc+mnN0euvHj7xxaZaXDq
	 f4RPiI6p90a/qIx41Hpxp6fHUXgJ5A0rYkrmwzCpvHWv+WRGHtOQBcKkj/bprJiND5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xv9VnFzP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C08606A31A
	for <virtualization@lists.linux.dev>; Sun, 27 Dec 2026 18:13:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xv9VnFzP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40C261F000D9;
	Sun, 27 Dec 2026 18:13:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798395198;
	bh=BrTq0HIL2v+89Yo44kfHwlZ+esN7zvHo+EjIGYYqfZE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xv9VnFzPmKPOfapt7eoPfnGoavi7289zfi3nlFpBwRlNuDB9xk+thLAiNVh2b3k7m
	 pNvwZohAib5STHrAtFrTDdtK78TYilVc0Qp7QoQQi0MfI3BDNRAHhFIpwv67OeZjeZ
	 W8yX+bl5rC6lvUTqJHekF3N2qgh2LpOdq0sdVlF88pxdq/TTYCdlijA6+0x31XG52w
	 u+fxCEJ3oEXoDT70TYpg5AQYzkocNqR14jKNeaQLqTjM2VSj/GEE++31uAz+VKryt7
	 viu/evI73411vLeJboRfbs8Ha2oCQLBPHFWDbM5cojAqyxMZNzhP7srJ54a9fIGcBp
	 +9L3yG41RMTWA==
Message-ID: <sashiko-outbox-289730@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/2] bitmap: add bitmap_empty_from() and
 bitmap_full_from()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alessio Maroni" <alessiomaroni0@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261227180344.65232-2-alessiomaroni0@gmail.com>
References: <20261227180344.65232-1-alessiomaroni0@gmail.com>
 <20261227180344.65232-2-alessiomaroni0@gmail.com>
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
Date: Sun, 27 Dec 2026 18:13:17 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] bitmap: commit message contradicts diff by claiming to remove
  tests
- [Low] bitmap: omit bitmap_empty_from() and bitmap_full_from() in
  test_zero_nbits()
--

commit 02c06fc01f25a85052275bcb83798d9cdc369a5c
Author: Alessio Maroni <alessiomaroni0@gmail.com>

bitmap: add bitmap_empty_from() and bitmap_full_from()

This commit adds bitmap_empty_from() and bitmap_full_from() to check
whether all bits in a [start, end) range are clear or set, along with
unit tests in lib/test_bitmap.c.

> Remove tests for empty intervals, as start >=3D end is a caller error.
> Keep exhaustive coverage of non-empty intervals.

[Severity: Low]
As reported by Yury Norov on v5 [1], is this paragraph accurate for the
commit message?  This patch introduces test_bitmap_empty_full_from() as
new code and does not remove any tests, so this reads like a patch
revision changelog note that belongs below the --- separator.

[ ... ]

> diff --git a/lib/test_bitmap.c b/lib/test_bitmap.c
> index ba09d057f47f4..2808fbbe53d2c 100644
> --- a/lib/test_bitmap.c
> +++ b/lib/test_bitmap.c
> @@ -1570,6 +1570,97 @@ static void __init test_zero_nbits(void)
>  	ret =3D find_random_bit(NULL, 0);
>  }

[Severity: Low]
As reported by Yury Norov on v4 [2], should test_zero_nbits() also call
bitmap_empty_from(NULL, 0, 0) and bitmap_full_from(NULL, 0, 0)?
test_bitmap_empty_full_from() only covers non-empty intervals
(end >=3D start + 1), leaving zero-length NULL-pointer checks untested for
the new helpers, unlike bitmap_empty(), bitmap_full(), and
bitmap_weight_from().

[1] https://lore.kernel.org/r/ay33G21ykiyqlToy@yury
[2] https://lore.kernel.org/r/ayAvE_L7QvmKaV4g@yury

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227180344.6523=
2-1-alessiomaroni0@gmail.com?part=3D1
