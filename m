Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661795;
	b=tp9x3tbirbRhvKvOYPPiD7kla/uZxxiI3+SzyiOiblDGSf8ZCmHOINK2J8cODelWdgVw
	 J2a6dfT+zVSEIA6RWUfROLKm3pyoNsHt4ALgoFh783XU9/eyK6Q+b5zsHQ/Tq3nrMpY6T
	 LHzG03sLyJd9dNxOrXBCJSycVmC7wFgH6jKCGWYMxkh4VT1K+akY/wkiiSEFpLtyQqCcX
	 0hRYfOZ9pb1zd6WznxOxvTCkrsvOGOdYjdQPcSD/UC0Nebesbf1XCNsXU9Ne9GUCh7NZe
	 e8elauoQhkwSHbzBFnUDH9cqRIrm/PveXq50OsD/QJ/Y+cZAihQe5CNaVOP6lf5SBcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661795;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Iu9GwtxcZ8MPhotLkYTLJ4VPJsGbmnz4I6kVpCI0e9k=;
	b=P9MfRFcKqNWE/iG23jJtafaULkzISfXzLcmwBd10dVBmREVTFmJs8lmqPPCeE+xWrv3y
	 btiKJbOLa+365e/9H5cjoMlX4LpsHbP/xne4yPVlXRPo06kNaDef+/Nbkx75/tLi0W4uo
	 znxmhrz5au8b4Od4U20icA84WYdleJftGNIid9IXexIa3lW8nRfqfZmXZqtJGYOzNYCCf
	 PmfoZBL/PnZkg/9+GVUmJ4iwV6YSyHb9wy4OfgRqT/qOxwmAw7Bq/SXhErry2RjYAm3eZ
	 s8LX4dFBogHL+TMfNSoog//x6aR5e4kjf441KT7LQluWpyTM/rieMlxnhH7hrnl6Dew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dhUzNI/G";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB53606A691
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 20:16:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dhUzNI/G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 723B21F000DA;
	Wed, 30 Dec 2026 20:16:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798661795;
	bh=Iu9GwtxcZ8MPhotLkYTLJ4VPJsGbmnz4I6kVpCI0e9k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dhUzNI/GXKRSqKKUg/1PG5lgAWrOk2Ncw2TbtL3xnmZ4BVVNIeAiPpq6KSWc21ujC
	 BP0pg/QJge0+LoVpDSzOyZhPoaNI9kkqsW3E8bKgrGNoC4H6aG0KHx5lir3i8GdUyY
	 ibcNCtAD3T+e5pAlbZAGfi8bLMIuEd4lM2+T3dpIkNGzKJSwiKnEZ5NJh5Ut+DQ1/v
	 Nzyvgzm9ZJ8JQ73ay+A1vQGWXJD/cZzuUerS74B/5Yfw03vSt6yfvktUlVu24/pqxc
	 k4s9LZOmIwCPCZ8JSZBCgj30AKx9HlCfWBXxaGZ72+5oNgF0Kn29dt1LvkeapjD0ea
	 2vLjIZU9pPCVA==
Message-ID: <sashiko-outbox-293284@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] virtio_net: check for control command completion
Reply-To: sashiko-reviews@lists.linux.dev
To: "Harshit Mogalapalli" <harshit.m.mogalapalli@oracle.com>, virtualization@lists.linux.dev
Cc: "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261230201004.2705650-1-harshit.m.mogalapalli@oracle.com>
References: <20261230201004.2705650-1-harshit.m.mogalapalli@oracle.com>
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
Date: Wed, 30 Dec 2026 20:16:32 +0000

> If the control virtqueue breaks before virtqueue_get_buf() returns the
> command buffer, an OK status can make the driver report success before
> the command completes.
>=20
> Require a returned buffer before accepting VIRTIO_NET_OK.
>=20
> Sashiko found this while reviewing somehthing else and OpenAI codex is
> used for crafting the fix and testing it. The failure has not been
> seen on a real device. With mocked virtqueue operations, a broken
> queue with no returned buffer and an OK status now returns failure.
>=20
> Fixes: 047b9b94951d ("virtio_net: verify if queue is broken after virtque=
ue_get_buf()")
> Signed-off-by: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230201004.2705=
650-1-harshit.m.mogalapalli@oracle.com?part=3D1
