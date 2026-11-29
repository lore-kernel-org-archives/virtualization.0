Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795921078;
	b=VhayCgzVaq49ycRDCUKenW4DYrFSASd1oZVhjoyvXx11C77uELuvTMBqDnJ6Vr8DB2Ty
	 Ngie5vs8m6OHWH8joSbz7NeU0380we8wSpO/i7h4LEYZsT+Dsgajty7m1haOHYfAZyz5P
	 A74fQBvGlwK6Ofp5wxX/cAtOSgistyqeD0XnqxcIyGRxH6n3WTiXx6YIOQ3Gh/S6sXa8v
	 /wx8nuz5jnkv8s4YuRnzrD87HK2nV0mnEaB7gxddMKoUnjz4PVbZGbs6jdWGL/G8NhmdI
	 BHL2BcQJ834zgwWQBNmMofuXPRYhlH3ZZU7U4GiOOohej9JMzORc3nlR/yBbmGOrMmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795921078;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=cI6HXsKx9fX9Anx6jIqIDVLh52KCZgxQggGSLYPyDX4=;
	b=2XW/T6T/6OXDAzWCsHJwjINGEgp4xMlbG7HA0f7z82B52cpGWMY7mxo4oipZR+gOdkdL
	 Mt4M+WZsXqfYxY5z+wk8YuVveQkrwCdbmEfR2NeluM3Fbw96LTv4G4zrIGkimzj8/t98w
	 kKxyigQiuiL6Z3wQzH2nH33V8AVThYEyxwSQ7zE/iwYXRGxNzjeYWfZhvTAbUF8S91WFl
	 oaKMr1dCe/DJtBlcblViFtF5DLZqMXc9aLGUrnalZU7gcdcnKku9p1HZy6OIB8O2L4Elx
	 tK0HNg3ItDOPJM5pSFEXcbFG4pTXlZs0kBMNWy9GDJRTPy4RXVlflgwAIigsOJhTGaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VhGEhWJg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0B04606A335
	for <virtualization@lists.linux.dev>; Sun, 29 Nov 2026 02:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VhGEhWJg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63F311F00896;
	Sun, 29 Nov 2026 02:57:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795921077;
	bh=cI6HXsKx9fX9Anx6jIqIDVLh52KCZgxQggGSLYPyDX4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VhGEhWJgzkbadpdbK3X1eYFNnAXffPim3ChBCLvigBYtZ73WRNgsG0YccS7q1YxL+
	 8mL3ejd3JZiOtVrZbXUBD1/N0/ymgibt0yjHRBiS9tR4l7CQ+JxOKGAUGyziNKqkCC
	 L/V+D7b/7te/855/osVhSpvO7ALAB3+aM7fYdoeoX9H7pyegwH+lvvM2QKN5UP+s6R
	 Zf+q1MRruE45OBscRz3Ikt0hi3VSpKv2BxpZHn1KdIcdcf4x09wS8t9oHX0LrFReRn
	 ojkp29Wv9gOtZuXfzvZkajzG96U7e6kKD/nEywlkLl+m8CzpfZT9hSbyE3NtY6n82s
	 6UjadqyU2s5Iw==
Message-ID: <sashiko-outbox-239278@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net: update RX queue kobjects during device
 unregistration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261129024754.9593-1-yanhaishuang@cmss.chinamobile.com>
References: <20261129024754.9593-1-yanhaishuang@cmss.chinamobile.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 02:57:56 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

> When unregister_netdevice_many_notify() sets NETREG_UNREGISTERING and
> calls dev_xdp_uninstall(), a driver that shrinks real_num_rx_queues
> (such as virtio_net) hits netif_set_real_num_rx_queues(). Because it
> only checks NETREG_REGISTERED, it skips net_rx_queue_update_kobjects()
> while still lowering dev->real_num_rx_queues. remove_queue_kobjects()
> then leaks the extra RX queue kobjects and their netdev references,
> hanging unregister with "waiting for eth0 to become free. Usage count
> =3D 2".
>=20
> Update RX queue kobjects under NETREG_UNREGISTERING too, matching
> netif_set_real_num_tx_queues() from
> commit 5c56580b74e5 ("net: Adjust TX queue kobjects if number of queues
> changes during unregister").
>=20
> Found and verified by unbinding virtio_net with XDP attached in an
> x86_64 KVM guest (KASAN + NET_DEV_REFCNT_TRACKER).
>=20
> Fixes: bd0b2e7fe611 ("net: xdp: make the stack take care of the tear down=
")
> Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129024754.9593=
-1-yanhaishuang@cmss.chinamobile.com?part=3D1
