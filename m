Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797905944;
	b=rNCaTljBGZJ27GLZLP23vIcHB+HwMpCKL5igaVVMtk0xJz3KnGX72rmlYMYGUU1JA/sP
	 htPutXTkTF3+BOwXqk4W5iJCg0QH8TnQdqV+i5BrtQQ+cuq2LJLNOsDn/6yoC1Ts2T8i7
	 z3CGLGA1GFKXzkJPFCpwD5vKBvf69Uvj362ZBqGwRlLazRkqida8ru//d3VQb8Hkc+iUQ
	 B2o79gYmyNPEGqLkBJxph3/YCbf11D4gaysOqMXTJdRPZzTdAGhPFKQG6qPwi01rYvdy6
	 G6x0H06oL+m/uMUNLn+xWxU+Aax4bHJtRddUbTiJ+pkyYg/ScW5E1Cpyqw0/9Sltotw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797905944;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bUija2c8wBhtpB/9VKxPjJzIg8v+jxyir/i3l4IeyzE=;
	b=yspzlTVXa2IBJoOe2cB2aXnXZ0EDL47ti+zL47kD9fcQvxI1kCWc8SnUXCuf+4thLbnB
	 yE6YIS78BRjeCUIqf6TkgVPQK1U3ZKMHHdR0EuiryJMGo+2WMWr3V19LokKN0SIpvr/Xz
	 RpAQpj64VN6xky3Sh4U+XRslDvE6tCuCMpJe4dMFQ25iuwmoG1xKBYPMcOm//sqB7J42B
	 5fHHWrpU7U8R9eOfCjwih82zpygpzDUTr3ZZUHACyG6ZdqSPjNfblYu+VpJzzZSqNxnw0
	 vBWqzY12tAs/rAMiHwWAbCP0dEzBEk/P7aNni+HJ3Wg831Vm5yUSUvFs0cIYas2Dy3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TvBzX7CJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB09E606A31A
	for <virtualization@lists.linux.dev>; Tue, 22 Dec 2026 02:19:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TvBzX7CJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 583361F000D9;
	Tue, 22 Dec 2026 02:19:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797905944;
	bh=bUija2c8wBhtpB/9VKxPjJzIg8v+jxyir/i3l4IeyzE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TvBzX7CJx/EKRhiT3frOWhbUdTnUG4Rw4L9vbxD+emF+X5wrfa7yR5ir/DD3PHCLf
	 ZC8mlfpTTWVJVyEc43LewDBNYyJjhz4hExJrms0ltyL57NXzc1SNrPO15sVMrjZS2j
	 SBT4tn4F0NkoZvFMJj9wH4gZkNZpxXhmREjYkSJo5V3zrrfBhCo5UdzK5vBvU7cK+y
	 G9OvTmyesKFNxUffehqnBFRS8FsujN1aAIFUhazMx4/YIorioy5s9uOuybbGn/FDK/
	 0H4IwAaBS2cqpD60GW9puIIeEDXMMqXdlLPLOTnDdrWsRzJ3UpJhdPMBTwoaa7STyv
	 tP9GUS2F8bIMw==
Message-ID: <sashiko-outbox-283622@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] vhost/net: drop the second grace period from
 vhost_net_release()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qiliang Yuan" <qiliang.yuan@linux.dev>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261221-feat-vhost-net-release-gp-v2-1-b0a6a33e4d3e@linux.dev>
References: <20261221-feat-vhost-net-release-gp-v2-1-b0a6a33e4d3e@linux.dev>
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
Date: Tue, 22 Dec 2026 02:19:03 +0000

> vhost_net_release() waits for an RCU grace period after putting the
> sockets, so that vhost_zerocopy_complete() is done touching the
> virtqueue before it is freed. vhost_net_open() initializes the device
> with use_worker set and vhost_dev_cleanup() is called with sync set,
> so vhost_workers_free() waits for a grace period of its own before
> freeing the workers, and that one already comes after vhost_net_flush()
> saw every zerocopy callback drop its ubufs reference.
>=20
> Since commit 803b45f83129 ("vhost: synchronize worker freeing on
> vhost-net teardown"), closing a vhost-net fd thus waits for two grace
> periods back to back. An off-CPU profile of VM lifecycle syscalls on a
> 32-vCPU guest showed close() of /dev/vhost-net sleeping about 5 ms in
> vhost_dev_cleanup() and another 8 ms in vhost_net_release(). A VMM
> closes one such fd per queue pair, so tearing down a multiqueue NIC pays
> this per queue.
> [ ... ]
>     1  none      11.82 (11.75-11.83)     7.81 (7.78-7.83)    -33.9%
>     1  tap       11.63 (11.63-11.69)     7.70 (7.68-8.60)    -33.8%
>     8  tap      100.73 (99.75-100.79)   56.65 (56.51-57.91)  -43.8%
>=20
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-feat-vhost=
-net-release-gp-v2-1-b0a6a33e4d3e@linux.dev?part=3D1
