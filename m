Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575880;
	b=NV+iUD3FiVvtlEpdtxNKVJgd94ph7PGlsAzAXBYzpSIG4I9CFukkDaC6mtbH/0JYqppp
	 0wXyU7VSfCq/fcT7QZZ0fR/VXN1GZ6DSsqdP8EcQ76fAYaE/dLxqN+KlR2RvoAkYRG2la
	 i6k4VCwY1PTuilyzx7E/csubIdYJk4hdpk5xaKRIBi3ZbB98h4jh+8DTMHNXe5xjmavfC
	 r8iE9Gc2zCFk+rzEsxXLLkvGiQkJfdVyb5fsPIirnQiETU0+WmE3HePAr95ot9S9A/kOR
	 oM1HHLqYIUXeflk3i9rB+odr4M9du6L8FI9vWUSzCogRGr/cVmyNhZISj11tqHjGG9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575880;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=UtYhOM4Jr4oxaWL3mBsgL8LOtN69Z5UriIVGjzYw3Xs=;
	b=BCBC0bEbGD6XoQb9+MVpO/cWi0MWdTpgPQW81fR0NqmOzmCbJGPWHtQhv8QLwg5WgKS6
	 d+QzY87mgD1RYGYTWuUWGVXCl3g5BXktEB5PkpoWEc/VRqNN6ikpM9xJeGNW87TifTNDL
	 ZiUFQeywIxr5svhCnVcOwnwxPPifmpG0cWlO6wjq1bxgy2ZJnzojmQCYfQs5rCBD8V3lY
	 rmQ3vR0IjHJgG+PDD33qVrXqJhz9VPUw2UZr/QDksWftsThf3wSjdpjVqatpFqnFwxyfS
	 tLwpETkI2CUxp9W53EAbRgC4Jlcwdyv0WE6f9Q4jEsygzYkU0sU99+PajCdsKIgbtjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPiaYKQE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 885D2606A321
	for <virtualization@lists.linux.dev>; Sun,  6 Dec 2026 16:51:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPiaYKQE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4572B1F00A07;
	Sun,  6 Dec 2026 16:51:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796575880;
	bh=UtYhOM4Jr4oxaWL3mBsgL8LOtN69Z5UriIVGjzYw3Xs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UPiaYKQEvVWTlAGNljRqADkqiA79enV8Illsi9aIzDpc490t+MiGOc38pYwQRM5l6
	 UYkDnfxSsEbw+m9HZ6o1oNeLbhXBCoamCQ3IxgG2AIqzNLN1bUiWZhi7Qv8mJAvYnu
	 25YRLPWxPMiVJCg4XErm54pGIDjTgBTDEWGol6FyjctFabaEibZ/HrxmzJ7yBtGKTQ
	 G3ZE7gUaqUwXBdQyVlfFckh4RALWm6px9qLk4kSitrreBJU5rgSPe/uH9TxeDo3ItP
	 hnUdaOgl2cHCvFUx0Y9eisJvz+HYS0pODPpmy8uklbOIBtZ65AQPRBKwotbX6fzAKU
	 rr6TrNxwOBTnw==
Message-ID: <sashiko-outbox-252565@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] bitmap: add bitmap_all_set() and
 bitmap_all_clear()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alessio Maroni" <alessiomaroni0@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261206163641.430682-2-alessiomaroni0@gmail.com>
References: <20261206163641.430682-1-alessiomaroni0@gmail.com>
 <20261206163641.430682-2-alessiomaroni0@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 16:51:19 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bitmap: tautological test oracle in test_bitmap_all_set_clear()
  loop
--

commit 3b080ca72ce039475d86b2c9cb1bd5526bad3feb
Author: Alessio Maroni <alessiomaroni0@gmail.com>

bitmap: add bitmap_all_set() and bitmap_all_clear()

This commit adds bitmap_all_set() and bitmap_all_clear() helpers to check
whether all bits in a [start, start + nbits) range are set or clear, along
with selftests in lib/test_bitmap.c.

> diff --git a/lib/test_bitmap.c b/lib/test_bitmap.c
> index ba09d057f47f4..b696166d38b5d 100644
> --- a/lib/test_bitmap.c
> +++ b/lib/test_bitmap.c

[ ... ]

> @@ -1570,6 +1572,45 @@ static void __init test_zero_nbits(void)
>  	ret =3D find_random_bit(NULL, 0);
>  }
> =20
> +static void __init test_bitmap_all_set_clear(void)
> +{
> +	DECLARE_BITMAP(bmap, 256);
> +	unsigned int start, nbits;
> +	bool expected_set, expected_clear;
> +
> +	bitmap_zero(bmap, 256);
> +	bitmap_set(bmap, 3, 17);
> +	bitmap_set(bmap, 60, 12);
> +	bitmap_set(bmap, 128, 64);
> +
> +	expect_eq_uint(true, bitmap_all_set(bmap, 3, 0));
> +	expect_eq_uint(true, bitmap_all_clear(bmap, 3, 0));
> +	expect_eq_uint(true, bitmap_all_set(bmap, 3, 1));
> +	expect_eq_uint(false, bitmap_all_set(bmap, 2, 1));
> +	expect_eq_uint(true, bitmap_all_clear(bmap, 2, 1));
> +	expect_eq_uint(false, bitmap_all_clear(bmap, 3, 1));
> +	expect_eq_uint(true, bitmap_all_set(bmap, 3, 17));
> +	expect_eq_uint(false, bitmap_all_set(bmap, 3, 18));
> +	expect_eq_uint(true, bitmap_all_clear(bmap, 20, 10));
> +	expect_eq_uint(false, bitmap_all_clear(bmap, 0, 4));
> +	expect_eq_uint(true, bitmap_all_clear(bmap, 72, 20));
> +	expect_eq_uint(false, bitmap_all_clear(bmap, 120, 16));
> +
> +	for (start =3D 0; start < 200; start++) {
> +		for (nbits =3D 0; nbits <=3D 256 - start; nbits++) {
> +			expected_set =3D find_next_zero_bit(bmap, start + nbits,
> +							  start) >=3D start + nbits;
> +			expected_clear =3D find_next_bit(bmap, start + nbits,
> +						       start) >=3D start + nbits;
> +
> +			expect_eq_uint(expected_set,
> +				       bitmap_all_set(bmap, start, nbits));
> +			expect_eq_uint(expected_clear,
> +				       bitmap_all_clear(bmap, start, nbits));
> +		}
> +	}
> +}

[Severity: Low]
Does this loop end up comparing bitmap_all_set() and bitmap_all_clear()
against their own fallback expressions?

Because start and nbits are non-constant loop variables, both helpers skip
their compile-time fast paths and execute the exact same find_next_zero_bit=
()
and find_next_bit() expressions used for expected_set and expected_clear.

Computing the expected results independently, for example with per-bit
test_bit() checks or against the known set ranges, would actually validate
the helpers.

The constant assertions above the loop also miss the small_const_nbits()
upper boundary (start + nbits =3D=3D BITS_PER_LONG) and any constant multi-=
word
bitmap_all_set() case such as (bmap, 60, 12).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206163641.4306=
82-1-alessiomaroni0@gmail.com?part=3D1
