Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122079;
	b=T4X6yk1n5nt49JDu6XnBLeQ0zMMJFBBlGVmuq2adPl0o6i+VINzgZGHgKvs4btu/EB5h
	 2mksOExuQ9LBYJPY4E+Ub6L6W+oTY6lKG8fUmvsLDjI3k5YFD/5E28ARqRnV4/OhWHA5J
	 mLlLVXdBAr9kkvEMyWoAXoqgnniKYW0x70b9L7/xEBqG5rdo3OIu6hJgwjq3Gh9l/wh1p
	 Vm41ORjF/i+W3ZmyWdFcKaka7SKrJGHfuRToYbkcXmXmPj4xM/8beTqpHLSSQJEC4CHJy
	 8hwjtRcim1o9Yrz5/pKrYZMAxSgu7izyrsr67WySqepV3iC9oVBdkKYrrdp5Qc3EwxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122079;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xIbq5eBddqQDvTWXiIxayUxl0e8yLsHRpngWWMTj89M=;
	b=5I3etWx/JKqeKfXXsHV9i0CUTLQVbnxFw1tkSb4rG66mjYgj8gPjNLeg9R02989qaHm2
	 q4mcs4bX4mE6BKHNnURXJed1l1cF7aik6oUsnG+oKoEeH4iNSs0J3epcehpaYaPRvqE7F
	 y6VAfD+aqOs8HXBbb3Ef2GaxXOc3j2qDgMSxeLBOjb/VxNLpF/SPHqSJVG+Kuumdo0+sO
	 3gzGQXeiLYXa7YDDFCAbcrICDJm1QgD3aLN7AszfuXyNlmsR9b2ccTKGx9jPuVw++JW6b
	 +0xCXshJsKD/VFQfsVigLINA+U/QL486HySmrL6K/KKhViwPVGTmInKG8yuHYL/ov5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MOl/bEHE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1164D606A31A
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 14:21:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MOl/bEHE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 776921F000D9;
	Thu, 24 Dec 2026 14:21:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798122078;
	bh=xIbq5eBddqQDvTWXiIxayUxl0e8yLsHRpngWWMTj89M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MOl/bEHEoeogkd3Jq1KU+lQvwBEG4rhlqHUyCh9dqRdmPXD2mMaEX5htKbEWezc8J
	 XH3As4DKNIWoEw2oc6wPkWkeMkH+zYNLubrXGvQFllgXaYFqpW1SWJ89MnDCao0F3E
	 LLcxNp/hXccmiM7nuMoaqXbbhhcNjHIF4UMxTeI5yjeoX123hSV284+BRS+EV0X9I/
	 dH/ckCD7idWvvj+qr/qkHfYtcJeA+5T5e9K1nlMmwkC/CD4ld2kM85JQ/8maD4v83V
	 OdxIxE3N6KDz8OfQ8cPUP88HVLrp4FJNXJBBW93i7ot42tWHEDhxXpSFK8gIwGkTSe
	 KfK1m2o029clw==
Message-ID: <sashiko-outbox-287422@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] vdpa/mlx5: do not use a fixed Toeplitz key for the
 RX TIR
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Sawyer" <james@jamessawyer.co.uk>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261224-b4-vdpa-rss-key-v3-1-b7066af56459@jamessawyer.co.uk>
References: <20261224-b4-vdpa-rss-key-v3-1-b7066af56459@jamessawyer.co.uk>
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
Date: Thu, 24 Dec 2026 14:21:18 +0000

> From: James Sawyer <james@jamessawyer.co.uk>
>=20
> create_tir() programs a fixed, built-in Toeplitz key, so which receive
> virtqueue a guest flow lands on depends only on its 4-tuple, and anyone
> with the driver source can compute it. A remote sender can therefore
> pick flows that share a chosen flow's virtqueue (and vCPU), defeating
> the spreading the TIR exists to provide.
>=20
> Give each device its own random key, generated when the device is added
> and again on every reset that tears down the virtqueues, so the next
> user of a /dev/vhost-vdpa-N device does not inherit a key the previous
> one could have learned. The key is kept across mlx5_vdpa_change_map().
>=20
> netdev_rss_key_fill() is not used, for two reasons. The guest can see
> which virtqueue each of its flows arrives on, and Toeplitz is linear in
> [ ... ]
> while auditing unkeyed hash tables in the kernel. The assistant also
> wrote the patch and this changelog. I have reviewed all of it.
>=20
> Fixes: 1a86b377aa21 ("vdpa/mlx5: Add VDPA driver for supported mlx5 devic=
es")
> Signed-off-by: James Sawyer <james@jamessawyer.co.uk>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-b4-vdpa-rs=
s-key-v3-1-b7066af56459@jamessawyer.co.uk?part=3D1
