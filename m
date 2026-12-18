Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612966;
	b=3NU9TCh/5mfz8fKoRnHdrWAA8+s9ATHQoWFvrOgK6k1JEkdvKzx3z46UysDE0P7v+/PN
	 Pcw5Pozekl4tHBu9S8HDcaJoDqUrtQyvZrcWAY+GuiqYBz4uIGXRWqE2Hx0BGqsmsLDN3
	 xGRjvxn57JBYbAurnKGIkKQ0KlZKjeloUwV2lSrc4kauySu7P8qZXNxwMlNz9svcMvSdZ
	 gPGLepZFBlDAkKKe8nA8fVvgpjoZMwNlYWMsMCepXSyhioU2J3cYumUrj4d8VoC9BY3hw
	 a1lIwg0zuSzt9d6X5P1/qDWlIwzX+yKoN6tz3tFNX2ZPNIWQskQ3MrT36/NkFDhRejg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612966;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=d1hJP0Q9utnQsviqFoZBxXG+fDNs3k01TOvWTkgniYg=;
	b=tldImLjlIlF1zrzExaFfdI8rGu9mdKJO6My54rEGaybd0fHNbC8vQP8Fn1/0l9+YrLNF
	 TEWhvz7R72neq9C7vO04MSfO5R6Gg2XU4LCpar7Vzr8XWeVN2TT0YMmK75MeriZWNBmT3
	 SEfduh9gWd5V1VLNwixMwjWa79w0abmX96KL2icvNpDf/XtoyLXeR0YbA353O7lx70Aso
	 XV7rL/3noaBbACm8LbJJLF3n1NIAo6gu6My6URXoLwN7yNnRR7rj2L/Sjebfn/YVsyzBG
	 +xQsFQ9oKC7GckdlqR1sFsX/otB+tWKCZA2E9kwEO6PcUuC3DfZqy0wpw6660bZ5uNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4oHb1Nx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64D6A606A32D
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 16:56:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4oHb1Nx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2E081F000DB;
	Fri, 18 Dec 2026 16:56:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612966;
	bh=d1hJP0Q9utnQsviqFoZBxXG+fDNs3k01TOvWTkgniYg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C4oHb1NxkaMkI7fUY6nqJbAKwj46ruS6StIRMiHoiY6HI9Lv7gojKG87ji5p2Ym+f
	 s6N5Q5eqnlJYYrdeTLXclO/BGWKBEpt2ivYcqtGh5zVEFFUQdw0op6Ldptv25PNOVy
	 MhF60R5JlTi3nOlpAm6deFUHTbUXNStX06/QPHYu7KcJZWqQjwwkKYF1FBhXV6Bhss
	 gyX9oRyGe3Rr7NIJRbthrYorggM84qy5oxTf63FGSIIxTxSzCaap1CvzxXXldlmSTh
	 lTbeEYBkPWd8r6IO3IUA40OyFidRSmIqKZAnCDLgqmwvYzGLiNLQb9jiNUZM3yFl35
	 ImOupvxixXuNA==
Message-ID: <sashiko-outbox-278218@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v14 05/15] selftests: net: tun: send the
 pseudo-header sum with NEEDS_CSUM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261217165415.20980-6-zakinko@snowrabbit.org>
References: <20261217165415.20980-1-zakinko@snowrabbit.org>
 <20261217165415.20980-6-zakinko@snowrabbit.org>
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
Date: Fri, 18 Dec 2026 16:56:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/net: missing Fixes trailers for UDP checksum bug fixes
--

commit c25859c97d0d31663463212e72c9e9740da01931
Author: Showta Ishizaki <zakinko@snowrabbit.org>

> selftests: net: tun: send the pseudo-header sum with NEEDS_CSUM
>
> build_udp_packet_csum() summed udph->len bytes with the length still in
> network byte order and the old checksum in place, and the tunnel tests
> set VIRTIO_NET_HDR_F_NEEDS_CSUM on packets whose inner UDP checksum
> field held that value instead of the pseudo-header sum.  Nothing
> noticed: a CHECKSUM_PARTIAL packet is delivered without being verified.
> When the checksum is completed in software it comes out wrong, and the
> packet is dropped.
>
> Sum the datagram, and leave the pseudo-header sum in the inner field
> once the outer checksum has been taken over the completed one.
>
> Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>

[Severity: Low]
This fixes checksum bugs in build_udp_packet_csum() and
build_gso_packet_into_tun().  Should this include:

  Fixes: a942fcd72e97 ("selftest: tun: Introduce tuntap_helpers.h header fo=
r TUN/TAP testing")
  Fixes: 400e658aa096 ("selftest: tun: Add test for sending gso packet into=
 tun")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217165415.2098=
0-1-zakinko@snowrabbit.org?part=3D5
