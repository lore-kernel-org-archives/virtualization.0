Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114329;
	b=NkdZvJQV65QRXrq/ykDwahmhV/c87r3pWksAsQNfaeple19knN6tlcEHjGImpiXdwaMe
	 XlchX9KfEK3s3Zlv6boQtO/6t1B9t0ltW+UoqQDjlsj6O2FId1YqL2okgIao4Hel6DqCb
	 VvTRKRCdw/SeWfTQMuzgYYyhWIYoV3QAv0CaehBKy2bT7UFTvcV355Bpd5nNwa1Y4GdR9
	 k/Ad494RNyZeohtoWX1+I+LwsXF6h5OmONbCqsP0ez360rG0ewZ0cOh/xD6Aih5/t3vNk
	 fjkY5pQ9gx8mgcjnb38QTUQBUGFqUwXuibOxNiZxJkMImowsNiA89uQC0Bx0/IQvJvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114329;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=MV95fxxo5cXG0yvYBlxeZMd9CePxaEqd4hL/MaiYxlQ=;
	b=G6Tw5N3DBVvcrNkliKAQ9RaVHfMpzQKODEXrfVJtVCBClp70UoDsWUhPzjxPATU1lT6W
	 tZxhS6zD6vGO50aTIegnkvXvRfkvdlbIfBI5CjTvKlDUw0kXq2lKP9YZnaFOcYPxU6INW
	 tQMDQGkFwOqzi8Z6YSyJH7HFnnTJrch3I97TPEMfrAGjSaLlHt10JHE+T1RD1/73dQ4t5
	 1qLNb/RdmmaZfqqtwSJRFsFMkwzFimI5Nj9nQbDH9O/PrUhpmaV2+fBXZj6IjXgq5MZuL
	 aMR0A9EtScB7m1XSGs7gl5roWA18/2ExCMMT1mF2wKPNHIrHGuPRyc3muZP52HK5rnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9y8qcCv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AE19606A31A
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 08:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9y8qcCv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 673C71F0089B;
	Tue,  1 Dec 2026 08:38:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796114328;
	bh=MV95fxxo5cXG0yvYBlxeZMd9CePxaEqd4hL/MaiYxlQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W9y8qcCvV7wQxmAIavZmHU1eYCYvaFEnhWjoN7W/2lzMrHFYXnjB+fXN7/GnRvvsX
	 LBNXQGXex4sF4Sl/c52Hu7U42mnbvQJ9TeDvKwamLTWWwZ/xJcMCAr+hj8AE+pr/sm
	 xPKY00PJA7sF47x0ivpnmVFtQmqkdeyx3t+BfvfKKgeYEPmcLUKf/qVEiWHQFJ5kyZ
	 03hFhoouH+0CmI37XyYHgILUaQ2ZGJ1V6Rv5PjIL3qGuif2W5z8p9Ts/2uQ5I6RJjQ
	 Os5AqdCo3+mAX1knUIdlUrNnqDXjvFmJtZBGwIK+6dR99FivKQbjNChgZykx9/6Y+D
	 L3vh/yxxSvu7w==
Message-ID: <sashiko-outbox-242861@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] vsock/bpf: do not count psock->ingress_skb as data
 to read
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jerome Mohm" <jrmmhm.kernel@eldare.de>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261201-kup7-ingress-skb-send-v1-1-54ae8d4bf0a7@eldare.de>
References: <20261201-kup7-ingress-skb-send-v1-1-54ae8d4bf0a7@eldare.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 08:38:47 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

> From: Jerome Mohm <jrmmhm.kernel@eldare.de>
>=20
> A blocking recv() on a vsock socket in a sockmap can keep sleeping
> after its data has become readable, until its timeout or a signal.
>=20
> vsock_sk_has_data() counts skbs in psock->ingress_skb, which recvmsg
> cannot read. With skbs only there, vsock_bpf_recvmsg() falls back to
> __vsock_recvmsg(), which waits for transport data and never looks at
> ingress_msg, where a verdict program puts the data. This happens when
> the socket is the target of an egress redirect and its peer does not
> read: the socket's own data queues behind the redirected skbs.
>=20
> Do not count ingress_skb (tcp_bpf does not either), so the reader
> stays in vsock_msg_wait_data() until the backlog has moved the data to
> ingress_msg. Before the prerequisite named in the stable tag that wait
> [ ... ]
> Fixes: 634f1a7110b4 ("vsock: support sockmap")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/netdev/179123556339.434549.86357898382981=
58117@kernel.org/
> Cc: stable@vger.kernel.org # cfd56c8720f8: vsock/bpf: release sock lock w=
hile waiting for data in recvmsg
> Signed-off-by: Jerome Mohm <jrmmhm.kernel@eldare.de>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-kup7-ingre=
ss-skb-send-v1-1-54ae8d4bf0a7@eldare.de?part=3D1
