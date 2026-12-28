Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485587;
	b=QzhHIy0jj/WD5JZmA39kVZw8J5cibDzjnHVqT+Hqs4/sLD4oED2/Uv3LYkze5KkMH21z
	 CU120ru6rL8ho2g9nyt10rjJ/6itSAkHeBJH578DXbqJpij9xt2UIZyiiLBQsV4Bh2HsI
	 YtkeuamB2c05Vd7OGrSEwYY9kF6BIWbAgf3PjEydb+KBPp5tYM5vRDY15xc8MbMgPv1Ds
	 QIuExUs+mxDCIuO1wc+0geOijk/aDhII918g9uveUDnjcYEtUFbs/P9/jJ4/UMGkFS7i7
	 AvYQ+oyUSvCypi88nBohHBn9QWMzJu6MwD76CznsxS0MAX89IcSAA54naWngFxLmZoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485587;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5e1ENsV2WALh13Cw8SgAP0qgcPlZMApUcnRAhm685es=;
	b=V9K5QzFi5bW0PnIpMnfA3kkOewIqUMbdYcleYXp0DJZtkIBGpzMfGsPKrQg58yFMlJBU
	 5T8jXP7QbYey8xdcNlPl7zlgtCA3EDgKqbzrpEASLhytIlnIDOniBh5xSvqUBYSYEMXUa
	 cP11VwVQWghDhjBUqEXJ5LvDNrsjTf1dvZ67Yyoc+2HkbTJgvDH2dVCZQrmfnjlfjOtmu
	 v+WVfPax0vsKiEHKg0/ED2Mawotl27H4ZAz70zHgvAdCIV2rLMaZ3yw6sQrspFcDTL7FL
	 cUwAW2owQA708ALiGzh+tpOvjJyEQ7M5EbX0s2wvnjckHDLOM/RKp3FkfXPp0noMLDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aHCQ7Hbe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F9CF606A31F
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 19:19:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aHCQ7Hbe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D88F1F000D9;
	Mon, 28 Dec 2026 19:19:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798485586;
	bh=5e1ENsV2WALh13Cw8SgAP0qgcPlZMApUcnRAhm685es=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aHCQ7HbeRSqmSUWoDF8uA/hX/VB62AKYwp9htz+efkgXIPrHa4EyeODU3KVfJGlX0
	 rNNn3a77DIqhyS+7Oem0hbFR6VXIhHsBBRpN79/YHM0kS1ypQqK7S/C3OkpS0FPNJj
	 bULXYoDRrtwxm6ahSWbIBue9wq2V2NVOxkTZZT+x59IrnyGaXTWYZvrJa/T0BKuP6T
	 MGfQdjgqFAC/Rthg7VWctpSTow39v7XQk/jaTfIjQpHxZ+jWnrnMoCo7h+Ecd4rpyL
	 OBX54PnQ1fM3aNf9VdxSX2m0mmdMxPSwZMbF7peCtZLXPk4kmGf/K/2lq8h6MWBKlL
	 3eTlDv/203NIQ==
Message-ID: <sashiko-outbox-290740@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tools/virtio: Reject oversized rings in the split ring
 benchmarks
Reply-To: sashiko-reviews@lists.linux.dev
To: zengwenzheng <zengwenzheng@ncti-gba.cn>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261228190955.1733229-1-zengwenzheng@ncti-gba.cn>
References: <20261228190955.1733229-1-zengwenzheng@ncti-gba.cn>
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
Date: Mon, 28 Dec 2026 19:19:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tools/virtio: missing Fixes trailer for alloc_ring() ring_size
  bug fix
--

commit 75784212967940e75e6e0347f7f1ca7acd51ff49
Author: zengwenzheng <zengwenzheng@ncti-gba.cn>

> tools/virtio: Reject oversized rings in the split ring benchmarks
>
> The ringtest option parser accepts 65536 as a power of two, but
> assigning it to guest.num_free truncates the free descriptor count
> to zero.  add_inbuf() then fails before posting the first buffer.
> For example, the following command spins even for a single buffer:
>
>   ./virtio_ring_0_9 --ring-size 65536 --run-cycles 1
>
> Reject sizes above 32768, the largest power of two that fits in
> the 16-bit counter.  Check in alloc_ring() so the limit applies
> only to the three benchmarks sharing this implementation.  The
> polling variant also needs bit 15 to distinguish ring wraps.
>
> OpenAI Codex identified the issue and assisted with the patch,
> commit message and tests.
>
> Signed-off-by: zengwenzheng <zengwenzheng@ncti-gba.cn>

[Severity: Low]
This fixes a bug in the split-ring benchmarks introduced when ringtest
was added.  Should this include:

  Fixes: 481eaec37e91 ("tools/virtio: add ringtest utilities")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228190955.1733=
229-1-zengwenzheng@ncti-gba.cn?part=3D1
