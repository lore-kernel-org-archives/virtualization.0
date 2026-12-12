Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797040130;
	b=PX8KSHOiMT86YBaWDVrHF0YkRcxxCxWxPXPjTjXyGdcwzljhtvrX5Ygc2rxBVnYP6R2E
	 QsdkHRFvIMYHgsv1cvIozBqmltIXcRzdmW1d3xT8kK3hyM7WnPoHc+GYeQtEnFvO8BQvN
	 o+rbyDKKhGJ8Gat7uSTZI8QBWjO8wfgKZUNG26gD2Lq87Hlpm9aoJKX3HGKhLb+A7ptF0
	 mKW/1FmOOemJecqluQuMKNpNofqPgC8TNDO7Nr1XdTAsSE74/qoN3vkxM0KqynSGKZ3ih
	 So7J2AW+O+yzugq+6AtDUylY8Y6pgJNZqyVImICEzcVtEmdwjA3ZGYVPttgVq1Fc9ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797040130;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pj6i1WCmeSU+jUEgTY51BEinPto+/eRYUm08AuIYBUU=;
	b=d4D+wfl3ccntykeso9Xnr7uEcOPlIijZKO+JxbwgCpMX8l5JRKBWYgoKizsj0RKOCKDy
	 okUkR2VOK6mk09DcVzgrJ74FIWX3Rkpdsz0UWbmEzVR0h7f3s6W6JZ2DgP/tj/vKdh1kx
	 MPeTpWBkuKgOc+aC8nPqPHvYmuXJ+xD8mbCpA4Uxl2Q+qhMv/Ql7Nu7Bn1ih/Y5bOAyEf
	 xNfMznR4jnU5wp6ZefEUbjj41Q6OJfRXUysGyniGrqz4DHf5xah6BCXjqGqxtfOtDVMj8
	 UP4h+/ePMd+IEFrNHxBUdHXwzS0DQQKYedQyKoIWW0/qAd7IVeQCb63ySqW24qJ0+Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tt98jATQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C71D7606A31A
	for <virtualization@lists.linux.dev>; Sat, 12 Dec 2026 01:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tt98jATQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C6861F01562;
	Sat, 12 Dec 2026 01:48:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797040130;
	bh=pj6i1WCmeSU+jUEgTY51BEinPto+/eRYUm08AuIYBUU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Tt98jATQHc9pcmeR93pkOIy0wSA+Wjej0TUYuyswE0WnnLUe4wU8CHCKD+1Rb4CS0
	 z+noxDbSsedJtQJo9eTIQAzhbQX8IGMjZYkaOi00K60xrr4yEN3YwAVlcdU2tiPj4K
	 obrY0Tb8Qx/+WFMkr9FG0dHRqSpTeT4j0S8ErJcch23ZoVgcUm7WYiOsUt0jLB7vrV
	 IieyxVhKsYkBpdL5ScE2Wg5o1df+hu+S4TPi+WgNC4c5hwnQGMBye1WOXtoncpm2x0
	 poFuIi+cFnBKxIgqna+DWA72rNFL2Dms6RGzHvF7UcGNTCtHrI8ZZNGVJ+oweiSHcU
	 6WCp0gAOK81Pg==
Message-ID: <sashiko-outbox-264867@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.1.y] vduse: validate virtqueue alignment
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dickson Wu" <dickson.wu@certik.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261212-vduse-61-v1-1-7512e82ca665@certik.com>
References: <20261212-vduse-61-v1-1-7512e82ca665@certik.com>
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
Date: Sat, 12 Dec 2026 01:48:49 +0000

> From: Jia Jia <physicalmtea@gmail.com>
>=20
> commit fa2c25b4add57888acfa89e398389e267bff3dcf upstream.
>=20
> vduse_validate_config() only checks the upper bound of vq_align. Invalid
> values can therefore reach vring_create_virtqueue_map(). The split-ring
> helpers use align - 1 as a bit mask, so the alignment must be a non-zero
> power of two. A zero value makes vring_size() drop the descriptor and
> available-ring part and vring_init() leave the used ring pointer NULL.
>=20
> The VIRTIO spec requires the used ring to start at an address
> aligned to at least 4 bytes. Reject values below VRING_USED_ALIGN_SIZE as
> well as non-power-of-two values before they reach the virtio ring helpers.
>=20
> Opening a virtio-net device created with vq_align=3D0 triggered:
> [ ... ]
> Fixes: c8a6153b6c59 ("vduse: Introduce VDUSE - vDPA Device in Userspace")
> Signed-off-by: Jia Jia <physicalmtea@gmail.com>
> Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
> Message-ID: <20260830023354.115333-1-physicalmtea@gmail.com>
> Signed-off-by: Dickson Wu <dickson.wu@certik.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-vduse-61-v=
1-1-7512e82ca665@certik.com?part=3D1
