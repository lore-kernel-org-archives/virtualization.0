Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289247;
	b=STQIkJ4QPlzyqWaIHtYg2sp6sUlczTtdESEJ1ha9MGyBDVBapc5WEJK8esEV1gHhx6E8
	 +F16pzqu7m3mu9IWVb+WERC7q6bN3RgIJMioEW/G+1/KD5gbL211qVVIPw9R4pRzbuepm
	 FyvgmzgZEWot4noDCQr/2SrQf+8VasO1H8rXuyzwP/0Il6eXNKkOLRR3XBMzVGMcsB0P8
	 CfmCKYn1vN8aCxO+NWOQ4v7FpVT5cRh+WJjg3nilfnEzTia2HhMbbaC6g/sjyWQfQp4gy
	 jITup7wy9B27lHtIT+1m7g03XDp73bDuT7ngDxZw4qzkdGn7erj/4ovz/aDTSLVtl5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289247;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ks7WcV1yKjjiRmrZ0KucqiCPWyNDRng7Xb/pOQK4SW0=;
	b=izBDP2G4jR5XbX7bqBpoJLLOAC68FjtLC1DI5+QUUCqFNqmPBw9cK8vvlOrOALgXVwaG
	 abfO5chlmROWxQaGBhls4OexHdhnDzD+83o2NQhyvWO+PaIiTu+BxS3dEDsZc5ktbNAzj
	 OnaDqwcOh3MQbFYFrtjNDc+OBpRaB7aIQ77cmzfyd2IKuRmFS6n0CgaJuhIYkxUSDNmUL
	 E6xL6gO8Eu0BQVlGJ9fx/Cu1wNoVN6OJXHCYg7japC7/JGctFnDmMAPW0QEbbjIPGaUZs
	 Gx//f6tb5WpsIqCjvnf0cjyfzdNhU1QctQJ0jZcPFeeMdc4tBr31ctmmI4BiqCmPHAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JsPWFVPq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5778D606A33D
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 23:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JsPWFVPq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C09651F00936;
	Mon, 14 Dec 2026 23:00:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797289246;
	bh=ks7WcV1yKjjiRmrZ0KucqiCPWyNDRng7Xb/pOQK4SW0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JsPWFVPqcP72GIv0mQ41VIXF/g/pDWE32Jct07Np7o9Ri5hNA4wCjhUp5syDJ78lm
	 JCswJKfJAWHdt5hoOLgOv5XX5/NERpqvTOpia5IU551i2cbpobGKm/FK5ne8aMi5BX
	 /7DwGiMQnre745XV7p38rHO0ZFdVdpKX8raWOtDSBLgMW4NGN+NGbfDKgSXehBYOdy
	 b/rzT8ShJIiohGNi+qDdt+psLw/YGGmMMyQUCIX1iYjik37IlBciDYG9Qm6UgiNOWa
	 rab2VWuzrjEAD8d9p5iE0OwCheWTjtVRobjQT2P1OyZItPs3D78s0bJgB7fOd61VZz
	 9HAg9wlYksweg==
Message-ID: <sashiko-outbox-269597@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] can: virtio: clear vqs[] on error in
 virtio_can_find_vqs()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Elkin Cruz" <elkin@google.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261214224801.2508494-1-elkin@google.com>
References: <20261214224801.2508494-1-elkin@google.com>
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
Date: Mon, 14 Dec 2026 23:00:46 +0000

> virtio_find_vqs() makes no guarantees about the contents of the vqs[]
> array when it fails: transports such as virtio_pci can leave an
> ERR_PTR() or freed virtqueue pointer in priv->vqs[] on partial setup
> failure.
>=20
> If virtio_can_find_vqs() fails during virtio_can_restore(), the device
> remains bound while priv->vqs[VIRTIO_CAN_QUEUE_TX] is non-NULL. A
> subsequent virtio_can_remove() or virtio_can_freeze() calls
> virtio_can_del_vq(), bypasses its `if (!vq)` guard, and passes the
> ERR_PTR() or dangling virtqueue pointer to virtqueue_detach_unused_buf().
>=20
> Clear priv->vqs[] when virtio_find_vqs() fails, matching the cleanup in
> virtio_can_del_vq().
>=20
> Fixes: 083082a4e6d8 ("can: virtio: Add virtio CAN driver")
> Cc: stable@vger.kernel.org
> Suggested-by: Michael S. Tsirkin <mst@redhat.com>
> Signed-off-by: Elkin Cruz <elkin@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214224801.2508=
494-1-elkin@google.com?part=3D1
