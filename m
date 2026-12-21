Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797819278;
	b=hSrKo6SvTP41/xyg0yiylIMqesKdo+qFdMsyzuW7pHBkFuWJJIXzWvvAkysnbPyIJoGW
	 jZh0nqrpUkxRqiWLZ+robfDp4KOf29OWUNaV4m6jwgwwtGRlkhgT2PV9WtQTE3HfhlNcE
	 QZEutXUjk1A0bYWqp7HTOy3pDApirrUEFH1Ix/8yfX5mnh/NdTUkDwtcEo1LXpjb22GHb
	 CLihkhjiMlq5umtgZhFLLoX5/FGyrZl1s2u4VUtCv6pTrr7nsZe8n90jC+XpovIrNdlTF
	 CSFMvJtbVZNzRpE4gW2x9AreV89LbWdqkbeLoziplr33Z18bW+xGublA7sYe7f9vi7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797819278;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5BFuyBELKMBuewwuWK2aPrPGPUBJaZPpp/vVk5Cp7Pw=;
	b=pX5D0fldfCOw/uiJK7oa7aq4uQajBY0f//FPC2Gcd4/Yf8eJL0LUH5BcPLwnt7RRzQ+4
	 Grx06zdwDr3uuGbZSloaKEM4SpGXqMwQD6P4sBkkwT9xULMi4lzrn0AxjyJRsutVSvqzb
	 BVIbnxI8MkXHPwlzTcGFJt8Ol1jTq+k79mw5uMFwn6NskY+KvL9NZoP8utU6UOwvnl3Aa
	 a7BmjMdh5mcQ4E5U66+CV/JViR2Ui1vUF6ajOJjocp9l8y4eSM3JW3Oups6lNIE4HqDPp
	 R7ac53SUvixqIo6nJ7IzQJIEgCcB1rTfvmWMF15hYW4rRlHx5OBzvu5Pwb/i0fSKpkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bqnwucxb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2265A606A31A
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 02:14:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bqnwucxb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9023D1F000D9;
	Mon, 21 Dec 2026 02:14:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797819277;
	bh=5BFuyBELKMBuewwuWK2aPrPGPUBJaZPpp/vVk5Cp7Pw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BqnwucxbAQvGZpKl5zFDhENNxw6SMQ9q+3bixF/4yXsgEQShuQvhxPIJomUF1/MM/
	 z2QMJgOO1PEYeTRvk61gPCDVDu9QekgVKL0JqDiOjo0HMlm2AwelUGVo7bHMQv2HMx
	 l4TAiRt/gGnGS4IqqrXEGHqTKtbVsqPImomrXCcpDrigebZVyrrE7gxuP86swugQX7
	 AgocS6YBBot5HDsNoy4SJdjl0kmwiDFtWO8OHyxX+Nk1+ZRHz/yeVYzupqaqhrZSpH
	 i6eMvEkFL2u0LM12YZ227jPTH8UNcne5J3I6bHe0CfS+3MACDRe0w/4IWIgoUzfJHs
	 dAxrQLQojsoCw==
Message-ID: <sashiko-outbox-280854@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] vhost/net: drop the second grace period from
 vhost_net_release()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qiliang Yuan" <qiliang.yuan@linux.dev>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261220-feat-vhost-net-release-gp-v1-1-a9609d0983d8@linux.dev>
References: <20261220-feat-vhost-net-release-gp-v1-1-a9609d0983d8@linux.dev>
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
Date: Mon, 21 Dec 2026 02:14:37 +0000

> vhost_net_release() waits for an RCU grace period after putting the
> sockets, so that vhost_zerocopy_complete() is done touching the
> virtqueue before it is freed. Since vhost_dev_cleanup() is called
> with sync set, it waits for a grace period of its own before freeing
> the workers, and that one already comes after vhost_net_flush() saw
> every zerocopy callback drop its ubufs reference.
>=20
> Closing a vhost-net fd thus waits for two grace periods back to back.
> An off-CPU profile of VM lifecycle syscalls on a 32-vCPU guest showed
> close() of /dev/vhost-net sleeping about 5 ms in vhost_dev_cleanup()
> and another 8 ms in vhost_net_release(). A VMM closes one such fd per
> queue pair, so tearing down a multiqueue NIC pays this per queue.
>=20
> Drop the synchronize_rcu() in vhost_net_release(). A callback that
> can still be inside its RCU read-side section has already dropped
> its ubufs reference, so it started before the grace period in
> vhost_dev_cleanup() and has left the section when that returns. No
> new callback can start, as the backends are already detached.
>=20
> Closing owned vhost-net fds, with or without a tap backend, takes
> (median of three rounds of twenty runs each, range of the round
> medians in parentheses):
>=20
>   fds  backend  before (ms)            after (ms)           change
>     1  none      11.82 (11.75-11.83)     7.81 (7.78-7.83)    -33.9%
>     1  tap       11.63 (11.63-11.69)     7.70 (7.68-8.60)    -33.8%
>     8  tap      100.73 (99.75-100.79)   56.65 (56.51-57.91)  -43.8%
>=20
> Fixes: 803b45f83129 ("vhost: synchronize worker freeing on vhost-net tear=
down")
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-feat-vhost=
-net-release-gp-v1-1-a9609d0983d8@linux.dev?part=3D1
