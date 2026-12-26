Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798311331;
	b=5TG3MQ9oK/MAHCgT58EseBp4Q851rxGt4p4r2FaxjXBTE4lySksHsaM2peHFLui4wdVP
	 Y1IEwzo5kzT4l0KJUi87Evw9EyYmTiEUA5dctiUCsdVGgo7YGeFzqAArodtC7R4OE6HG+
	 /pCfd/cyrrqIlcEBT+i1oi2wOLViKdswLYjGanJrsdncIvIunGRGV6aq47jIwl6DJ202N
	 h+Z7mLnMqqHspiwxZLMwunQyaO9gnyTvB6Zb33duMxuNcwAbAiCfceaz/f7uaLuxqJhT+
	 NAT+1nA6eqjv3OMiuCNwx94HKjPXUVNf2/LfGxrq/evGXjwOAa5uQGxUhIEO7/dmQaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798311331;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BEy3BeDGH25r6Gh9rO3/6Pi1NFo3tpp5WrBfE0G30Vw=;
	b=xebrc4Qmi64kz6PrPd2Spx6hQhrb7UyLzDIRyHQMBhm5i966wznztjRsubbnEVDL80GR
	 FnTZpkvwhJCO4BMWIq2luF//ct+WTo2jSQ+FQXCJT0EpTSAa+s7w47MmRNHfZu0Fiqjh8
	 h85jzfCEaYgGPSuHtFc8ourvXOL5F5wrsmWBiKlyuEdKCHbr6OiW0TNQpls/ldaGSD+7Y
	 6H228UwVI4Yn0hJil+tf49/54CxkvkJfY3OYs7xMWd71a0VjhLyqVi2UbBJel+ovHw/3a
	 VGGpun96fC5TMdmBCoc1RIG6ipTsdMa7ny78wgTQ1dfCJIfjzMlhuYg4CwLzRs4rsBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Icpf69a8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF446606A31F
	for <virtualization@lists.linux.dev>; Sat, 26 Dec 2026 18:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Icpf69a8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82BF21F000D9;
	Sat, 26 Dec 2026 18:55:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798311330;
	bh=BEy3BeDGH25r6Gh9rO3/6Pi1NFo3tpp5WrBfE0G30Vw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Icpf69a8yPf97II26lSSOv8uJOWat8pTNeymxXBPuFHu0I+c9xzxdtcsvgQwMFVhP
	 3jExXJKpE7p/+7Lh+qChMTi//BvjtQDSeaq4TZS9yW6RI5OZyDMEuaT+ExcR25BT6j
	 jVBYgvMcPi+WG6l2augSJFMpR+6RomYV0o++aPMznXJ9lWn7ADYldlJtP40RqrZERC
	 DpUbRlPlWb+NVpIywTrJS4YflV1L7ByzU++ypJGdgAsWRdze28Q82smtu7tho91MJT
	 9iGtXo1dWepkuZrp9gHZiqoTSHeOiMYcVVHuGzLJE0DvwBo6yGTObnZtOZcUfK5DGK
	 3UOjUENxM4rSA==
Message-ID: <sashiko-outbox-289192@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] virtiofs: Use one scatterlist per request direction
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hristos Nenkov" <nenkov2004@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261226184906.441754-1-nenkov2004@gmail.com>
References: <20261226184906.441754-1-nenkov2004@gmail.com>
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
Date: Sat, 26 Dec 2026 18:55:30 +0000

> virtio_fs_enqueue_req() constructs a pointer array for one-entry
> scatterlists. Requests with more than six entries require separate
> allocations for the pointer array and the scatterlist storage.
>=20
> Initialize the scatterlist storage once. Mark the last readable
> entry and, if a reply is expected, the last writable entry. Pass
> one head per direction to virtqueue_add_sgs(), which counts the
> entries by walking each list.
>=20
> Keep six entries and two heads on the stack. Larger requests need
> one allocation for SG storage per attempt. Preserve the argument
> buffer, segment boundaries, mapping directions and retry handling.
>=20
> I used OpenAI Codex to develop and review the SG layout, generate
> failure-path tests, analyze the paired timings and draft this
> message.
>=20
> Signed-off-by: Hristos Nenkov <nenkov2004@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226184906.4417=
54-1-nenkov2004@gmail.com?part=3D1
