Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798402745;
	b=FqUv0OK/dO3G2RyvsNxYK59JYihgM4uJWnB3udI80dlwHsXV/C2Mko/c1nnagdfg1lWo
	 O68y1MBHZ7VHfaSvCfFs5l7znWk3rIL01cPaDZF+CgiM93y922o2ek1v4yd8ZhTKhiQqZ
	 pbBB5UoLb2Mkg/0vYT5zU0Iqd3U9pMYjPCnIFc1+tk6Q4DjFbY8xzJSfZUHbg83GgIhO3
	 6c9z4q/0IEuYKpiLKsI03Oju2n8/R5sZ2qKU5TQLn+cTifBvLNOCaubrb8+LCZDEVsn7h
	 HxmGPrZEfjmeletl0WA8FNK18vNjvfThcJ4vzwWJE07IDUsVnp6onRdHqzNLFhd2B5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798402745;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Mzje1lqLyunWlmWav9IX/a7adFJuo/w97zXQBDNNT4M=;
	b=2th4zQ0+2skETFTsbSXkarkW36diutozubHdBslm2qac3r2yngPx9ryFcn3QqNtSWLAq
	 iwgn/tR7C0BtPEqJpTxVGbIPCo5l+EDvy1yBjUIoqOhnC/arGLSv6keebP7fp2ws98Lug
	 6gj24a6qJdAIr7tRy9/A6GiVtnVSGNQEwUjSjZd+i6fyGn6q2xOp3MVaCMMx520qPvDSf
	 4D1HWkVc6JGMY14GR4XcTk9G8H4QivtJAG0K7rrjbQys3AGzNQEWDwjKSqO3A1oyJv6/o
	 PFA32zKqmPtdb+/Ej7f3SM8luxMMAHdYCuF4ZWfX4J8UlruhOJZcphk+dPn6jdxKedg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eYUnF/yp";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2C5A606A31A
	for <virtualization@lists.linux.dev>; Sun, 27 Dec 2026 20:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYUnF/yp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B8C21F000D9;
	Sun, 27 Dec 2026 20:19:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798402745;
	bh=Mzje1lqLyunWlmWav9IX/a7adFJuo/w97zXQBDNNT4M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eYUnF/yphz3gqOB77j8K7rLCdDq95Sv+gJXJrvjlEubVG7wC0eiUaiZHSiMCLaaBI
	 7qdT1j0r40psccuvRRpaF4KcnHsJ9xOlDkUcT0vY+Te5VBCDwaR2BDltjbZj+IgwIe
	 3X/uegUhPKp6aATBaYWBI3eXpuLMJC5sK2prXorFuMmbIYoykNh1A9gteszpFsrv8K
	 Erb0tTZUZnz8da6Yu8Xftb8cxQpW60MXGy/2PWEgjBW3pKc95fY7Se7hWtknCeWSnq
	 xj7WXzzkCIl6c9m343+MVc/ckpLqC0h+NaPDktB9pac4OUaFs//yuAN1RPL9zdr2rw
	 hvXQXy4bfFH6A==
Message-ID: <sashiko-outbox-289784@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] vhost: reject NEXT on indirect descriptors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261227200956.8732-1-bugs@stellman-greene.com>
References: <20261227200956.8732-1-bugs@stellman-greene.com>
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
Date: Sun, 27 Dec 2026 20:19:04 +0000

> From: Andrew Stellman <astellman@stellman-greene.com>
>=20
> vhost_get_vq_desc_n() follows NEXT on a descriptor that also has INDIRECT
> set, so one request can use as many indirect tables as the ring has
> entries. get_indirect() walks up to 65536 descriptors in each table and
> starts counting again for the next one, so one request can walk up to the
> ring size times 65536 descriptors.
>=20
> A guest can use that to make one request take a long time. I measured it
> with a user process driving /dev/vhost-net in place of a guest. With a TX
> ring of 32768 entries, the most vhost accepts, one request took 16 to 23
> seconds. With 256 entries, QEMU's TX limit for a tap backend, it took 0.19
> seconds. The vhost worker can be preempted and I didn't see a soft lockup,
> but the worker does nothing else until the walk ends.
>=20
> Fail the request if a descriptor has both flags set. The virtio spec says
> a driver must not set both, and Linux's virtio_ring doesn't. A driver that
> does set both works with vhost today. With this patch vhost reports an
> error and the request never completes.
>=20
> The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
> Quality Playbook, an LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
> Claude Opus 5.6; I reviewed both of them.
>=20
> Fixes: 3a4d5c94e959 ("vhost_net: a kernel-level virtio server")
> Suggested-by: Stjepan Poljak <stjepan.poljak@gmail.com>
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227200956.8732=
-1-bugs@stellman-greene.com?part=3D1
