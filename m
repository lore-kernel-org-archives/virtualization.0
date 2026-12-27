Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798414135;
	b=bwOhAHxBCi+uKmoZwB4evml+AR79sycXpECfHOYsZzn3fQQx4o7m/8+QcW4BSH4jZsKX
	 JCzn2qRGLm02lz2BJKVtL89r2v6U0hz7tL5NDAaX3h3p7xrjURTWA2muR7079fKklEvoW
	 HXO/8g9zQfe+pBcYY86ZHbDiP/KQRkdQts2dM6fJPzxYeksyiSpkIHb1RrMjDTgpNqevL
	 n8wInFce5EPwDAtQD8FoiYOpX5glqglo6o2+PTLzDIMXUm5X/YK+n0ZAyXVF1sZArmQG0
	 X1/yMKJaLadDIfxnRj719tC0X1l8tfMpkFboh9crk3TL482DujLR0iXxDsPzmd/kzNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mqj/zLqo+jgkpERoybbPHr1EeBZfS/BeEZnGfz4zVLE=;
	b=SsVN7iLvreJwMZ/X3OxbEwY58YKW0w9qBHBwyj0RFp2Wdpi+nEtJDERGx0rK9ZWlLph8
	 dlOQ4Tv1y+UBb64qPQvUM1sQCo2lN+nx/bkRVSeGUdQDqBBJ1W6cKEpUGAhEAeMe/ViC6
	 raNZnEhGCTtQG1IfrTMiQx31LX1tF53ijnVlMgmMROXBAHQyb4J7PylnugC/6TT752zt4
	 /LLCDFxQaaoeKF9qMxJV4b0A8/V3F51gb15+LyXL9ZStqs0ARVNDscRaVwIo6R+hiX3WO
	 9T5eZDKGVfKmWs747BG3aeqDbOThjYm8Lq/ziWYoK9tdCeLMDckXB9rkJQtuKF4MBIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pBk6jTx0;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D3F4606A32E
	for <virtualization@lists.linux.dev>; Sun, 27 Dec 2026 23:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D3F4606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pBk6jTx0
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so40131295e9.2
        for <virtualization@lists.linux.dev>; Sun, 27 Dec 2026 15:28:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798414132; x=1799018932; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mqj/zLqo+jgkpERoybbPHr1EeBZfS/BeEZnGfz4zVLE=;
        b=pBk6jTx08oy5TDtUtRn87q6b5gncU8a7FpqWog+3N2hPM18jqeUsNTu5MuWONdkySY
         Cm96r4ft7FJ5VH4r17568YTm0FfL71wDtMgx3Z6iIN9Xfg9ExTDNcUf9PW1HyGUhhLCT
         vMyGXm+mwVC747ZHQImksdXPCC0cNCf9+MplkG4MyIJdRXDRxqoLjXwr/cg+5YZu3m0+
         mWxmRC+ZTpOqG0/yMSof4KQ/F3Ovo3UQxs44fRt1GV5/lR2PweItg4iNuDEy1BK0U7Ru
         gL+uDTIgb1LtHHi6A5PkuD+FnfQ5RcsJWhVWctCv3Dj6lR4HQq8Zte6GZapuP6Q5BlcV
         +faA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798414132; x=1799018932;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mqj/zLqo+jgkpERoybbPHr1EeBZfS/BeEZnGfz4zVLE=;
        b=lR62B0E+tinShWzFqc6XjQLysQY9av4sjuC/sr4m4K6U9UEzfQ+vmm/ld13YtbWUlo
         ScQ0pJ6Rvl9NA6P/5PQEHEwc1+whlCBm1bNVMA3B8XJ2aJsXiZGB5hSsG/urdUQKzeTh
         5cjk62tuTMspFBvRAm5UkOuAsarrK7d5Yt1yPq7p2r+2bIrHUo8aFInKUboIIWCii1vT
         gcgvBTrX9XEhFxPBERMHq4rBcvdErZQiXQPEKsu41kQE8gFO+Fp1wK+MY7+iL2zKt5nq
         WZu40YK1lAERjs/UIIUUXYMna330EVyF/9oXC5vXrPbvL7C4IQwHhzyehtNus/MvrpGj
         3XgA==
X-Forwarded-Encrypted: i=1; AL+hErH4fgWwruXJZSoJEPhtV2m7MtK+lnktlwTeEKTRu/wGwWXRfhBBpAHewNp4B6gC0P8xu5HXdD65s9goWSHVFA==@lists.linux.dev
X-Gm-Message-State: AB4q+uElG4akJnRVN/DNRKZQbMl6PniVv9T3+KFaJwuFygICTmY5p9zp
	FCDb0KZ2a1G48VhmwyczBF5B5P3hEOWyQfOou2cYPzghMAb5a9v6LriR1UKy69mAHRU=
X-Gm-Gg: AZFdTZc/bIatb3Lure7MEO9OMhUFr1q+Q8vreGxohf69G/RI9WKNB2pDsuFPiLSTTmS
	FMz/a2ruShu0ucmFNb57a+hA8M2jqhRvvd7b76K+X2j+rGybJY4toLUWygwQJePfMVnrZ4lrxH6
	uy59UBLN/hxqFSuKK99DEr80u7IHIcqEgIZgtg6kebFGTMgp+UskY8HYa4H7YLMAy6BqZ0PvJ9C
	9wLEkZiM/ukVTE/kZ4saYmJ2MkYpbOhbzk2iVtjbo0vETWYINlTXhnO0W+ytfU/iivaGerXXMu0
	cHvqb1kFC+pTGRl1mZ31+JSxlo7554Om7YEsVtYpQOf7/g30Mq73pbVi6rYadPWNGKd32F9OXUX
	S9zSixa7PAJEUT0JrTOwsPhEerpa76AKEtAqmZo7GBpCwzXUivUJDVss2Z4eCs/knAS456XiSzN
	ppDmPAk8OAThwij0J/wTpUDKkD43plGyEt5qKFQhcaokrP0XYehUeOEa8rzGEaDCaZRCLxF9tDg
	X0vjErLROcaa2dpdajKkar8jyPxM38c3hMu8lv1kZHIh4sDi4GMXEvNfD153KXflKtZ0YywjFjI
	BFUQcS2AfZXwNisIEdHycKqR1a3DerDj+v2G7FoLT7diRJPueJeEnbjr
X-Received: by 2002:a05:600c:3110:b0:4bd:c0fe:61e4 with SMTP id 5b1f17b1804b1-4bdcf8c940cmr321719065e9.17.1798414132459;
        Sun, 27 Dec 2026 15:28:52 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm679831845e9.7.2026.12.27.15.28.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:28:51 -0800 (PST)
Date: Mon, 28 Dec 2026 00:28:48 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: gregkh@linuxfoundation.org, rafael@kernel.org, johan@kernel.org, 
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	broonie@kernel.org, geert+renesas@glider.be, linusw@kernel.org, brgl@kernel.org, 
	vishal.l.verma@intel.com, dave.jiang@intel.com, alison.schofield@intel.com, 
	iweiny@kernel.org, mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com, 
	xuanzhuo@linux.alibaba.com, jgross@suse.com, sstabellini@kernel.org, 
	oleksandr_tyshchenko@epam.com, baohua@kernel.org, xiaqinxin@huawei.com, 
	m.szyprowski@samsung.com, robin.murphy@arm.com, driver-core@lists.linux.dev, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org, 
	linux-gpio@vger.kernel.org, nvdimm@lists.linux.dev, kvm@vger.kernel.org, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org, xen-devel@lists.xenproject.org, 
	iommu@lists.linux.dev
Subject: Re: [PATCH 00/10] driver core: Follow-up fixes for driver_override
Message-ID: <azGentFhSLAJfC2u@monoceros>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <DNVV9X7WZIU1.4SYI66MRLLBG@kernel.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="j26xmhfaemxtynzb"
Content-Disposition: inline
In-Reply-To: <DNVV9X7WZIU1.4SYI66MRLLBG@kernel.org>


--j26xmhfaemxtynzb
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 00/10] driver core: Follow-up fixes for driver_override
MIME-Version: 1.0

Hello Danilo,

On Sun, Dec 27, 2026 at 11:26:24PM +0100, Danilo Krummrich wrote:
> On Mon Dec 21, 2026 at 12:15 AM CET, Danilo Krummrich wrote:
> >   driver core: fix allow_driver_override in the workaround comment
> >   docs: driver-model: document driver_override restrictions
> >   nvdimm: ramdax: Allow untainted use of driver_override
> >   gpio: aggregator: Allow untainted use of driver_override
> >   bus: simple-pm-bus: Allow untainted use of driver_override
> >   vdpa: Allow untainted use of driver_override
> >   xen/pciback: Allow untainted use of driver_override
> >   dma-mapping: benchmark: Allow untainted use of driver_override
> >   driver core: Add device_driver_override_excludes()
> >   spi: Fix driver matching for devices created via new_device
>=20
> I'd like to include this in a -fixes PR to Linus before -rc1, please let =
me know
> if there are any concerns.

I didn't review the individual drivers in detail, but on a quick glance
they all seem reasonable. I wonder how you found those.

Acked-by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>

Thanks for cleaning up behind me
Uwe

--j26xmhfaemxtynzb
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsxnywACgkQj4D7WH0S
/k4f1ggAoC9dnuiuePZB2XhwQBFNFsKm/FaQX7PZkLSunESW9i2PY9o4wKRg0CPS
nv374b3YqjFUiUyfm2G6BGi+C7z7cYwBg+/LrEIE1LS4xPUx3zeXA1Xq81X54zr+
nvcL4VWl4RickU9PF1RtCbPfKnNSElJBVw/PM2wYZ6rwQyoDhG0Lv27LtFbWDV3e
kBe/80426VymlyLkYPY7VpCY1blBeDfUxAgPMk5eN9f6L/WCRBjR+wRVvsJraYeG
ls2sS9Oic2BVgylzcuoTMYp5bItLKARYAN8+2ZTF9HnNTUyNTF7rYiqrB6bcSG6x
8gq3PmT8eacfRWSbFDWRbMh9MK2g8w==
=GZ3Q
-----END PGP SIGNATURE-----

--j26xmhfaemxtynzb--
