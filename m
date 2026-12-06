Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565764;
	b=z/AmQArkXJYzjuEy58I/pxwSBy+FjsmsQeRie8XlDDPLw6GRQxxQYsvbFNS7OI9Q6/Qx
	 vNuZRX2DG6FlryzPDleov+eSO9nBBdi4508yvd9OH8j3F0+DMiKDyrfLX+qPeMcHGwqcd
	 ipoOM0/G8dznvnzQlorUBIEYzkI8ZOOof32iUxwTBGkbprP5q44N76qXceSjiQPCe615U
	 RgemaOSZQsD/UnxTVC1/IIAsBTuDrHAemWUrc1KOQJNKAIYJy6BwToPsoaAWH0aKcX6gY
	 VXI6hMa8gDRvIHmQOzkjfFWOGT+8GcaJ60KSLpzO5Nvf5v6oax8MB5GPZYF+gaCkKYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565764;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ehsnZ8EwGB8aWApRCo2hi21r7J6uL0yCUrEGOKUEX1I=;
	b=mT0Tk+TrVibnMbYPh1mPMX8b6IYc5zLdV17t7BI9aFyPA8Wdo6d8HYHVVVyEejNFHStj
	 +DF62+EA3Kuigl7Yvi8UyqK1GQOPAZbN6ldqBlI0Ad0tcpzWAHh0dKnMeQwWLT83bpWhx
	 pqwHodvb7sVy1UH29MZqgvTpat5PsW49dEiooVpZsQDX/zceHQ1pGzjpr2y6nIsdceJ2F
	 WC/tkobcO/kFixiqqNV6IBzeAAwoWzgGaa2Wg0+xFOflc0vAH8XmpjmMbS4/2yDPb0Z4R
	 AMlWHfqmORTlKECsXSRnXz01w6TKJMfrj9mxyD6UMXW5N/SR9K9nS3foj7tEkmYEGsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmSNavI3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA66B606A31F
	for <virtualization@lists.linux.dev>; Sun,  6 Dec 2026 14:02:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmSNavI3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19E731F0092B;
	Sun,  6 Dec 2026 14:02:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796565764;
	bh=ehsnZ8EwGB8aWApRCo2hi21r7J6uL0yCUrEGOKUEX1I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZmSNavI3tlz+Vgpn1w/H21rbn3FKWAqyH3CLCKWG0S0+3OcacKVVWnmlZrVK4UQbz
	 O9eAie0RLF2Dq8zH0wQuWF0PNwFCCJWNcsFqJK8MDbsaCkl283Ib+tPFXN8xljLQHz
	 7LP/iL0cUiEtYLm1aOdlUk2wpvs734ytDDq5bMXQFkz55XF2QJnm9P3be9pbisnqyK
	 FsaFRVVuOq4U3JRY3YNbxey/ATRe556MzVxQDM5rSdxLYfSrMiEFUh9/5C2B/cTP32
	 zHvXCl2QNu1aEge1AZ7ZkRKmtfMb4CutcyKD6LRsIvXk6kFkCWIbV9sPB3UilPujPj
	 +BgxAdPNwa5bw==
Message-ID: <sashiko-outbox-252464@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] bitmap: add bitmap_all_set() and bitmap_all_clear()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alessio Maroni" <alessiomaroni0@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261206135220.153130-2-alessiomaroni0@gmail.com>
References: <20261206135220.153130-1-alessiomaroni0@gmail.com>
 <20261206135220.153130-2-alessiomaroni0@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 14:02:43 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] lib: test_bitmap: duplicate test_zero_nbits() call in selftest()
- [Low] bitmap: omit bitmap_all_set() and bitmap_all_clear() from DOC
  overview
- [Low] lib: test_bitmap: bitmap_all_clear() fast paths untested
--

commit 559e981d01d26b0676cb13edb01b4dded800e622
Author: Alessio Maroni <alessiomaroni0@gmail.com>

bitmap: add bitmap_all_set() and bitmap_all_clear()

This commit adds bitmap_all_set() and bitmap_all_clear() helpers in
include/linux/bitmap.h to check whether all bits in a [start, start + nbits)
range are set or clear, along with unit tests in lib/test_bitmap.c.

> diff --git a/include/linux/bitmap.h b/include/linux/bitmap.h
> index 08de1467367ec..bc6eff615f277 100644
> --- a/include/linux/bitmap.h
> +++ b/include/linux/bitmap.h
> @@ -576,6 +576,53 @@ void bitmap_clear(unsigned long *map, unsigned int s=
tart, unsigned int nbits)
>  		__bitmap_clear(map, start, nbits);
>  }
> =20
> +/**
> + * bitmap_all_set - check if all bits in a region are set
> + * @map: address to the bitmap memory region
> + * @start: bit offset of the region
> + * @nbits: number of bits to check
> + *
> + * Return: true if all @nbits bits starting at @start are set,
> + * false otherwise.
> + */
> +static __always_inline
> +bool bitmap_all_set(const unsigned long *map, unsigned int start,
> +		    unsigned int nbits)

[Severity: Low]
Should bitmap_all_set() and bitmap_all_clear() also be listed in the
bitmap overview table at the top of include/linux/bitmap.h alongside
bitmap_empty()/bitmap_full() and bitmap_set()/bitmap_clear()?  Without
entries there, they are missing from the overview rendered into
Documentation/core-api/kernel-api.rst.

[ ... ]

> diff --git a/lib/test_bitmap.c b/lib/test_bitmap.c
> index ba09d057f47f4..5b64aa4200052 100644
> --- a/lib/test_bitmap.c
> +++ b/lib/test_bitmap.c

[ ... ]

> @@ -1570,6 +1572,40 @@ static void __init test_zero_nbits(void)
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
> +	expect_eq_uint(true, bitmap_all_set(bmap, 3, 17));
> +	expect_eq_uint(false, bitmap_all_set(bmap, 3, 18));

[Severity: Low]
Are the compile-time fast paths of bitmap_all_clear() left untested here?

The nested loop below passes runtime variables, so it only exercises the
find_next_bit() fallback.  In the constant-argument checks above,
bitmap_all_clear() is only called with (3, 0) and (2, 1), leaving its
small_const_nbits(start + nbits) branch and its false nbits =3D=3D 1 case
unexercised.

[ ... ]

> @@ -1607,6 +1643,8 @@ static void __init selftest(void)
>  	test_for_each_set_clump8();
>  	test_for_each_set_bit_wrap();
>  	test_bitmap_find_next_zero_area_off();
> +	test_zero_nbits();
> +	test_bitmap_all_set_clear();
>  }

[Severity: Low]
Is this second call to test_zero_nbits() intentional?  selftest() already
calls test_zero_nbits() earlier, right after test_bitmap_write_perf().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206135220.1531=
30-1-alessiomaroni0@gmail.com?part=3D1
