Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798699817;
	b=DXvcLhAsVyoSlV9ZaWrWS1BpELlt1UA48GjdlW6rUt7YNjQYvtsByKvn8ias03eTp7W2
	 b4OQmCF50ERgYxiyhH0UP2Y8gSY6TsmlmPB6FcI3exLTdPvUQAAJwqrFIoa0PpLSQE2VW
	 ptZHB1TNlwOXjqozhTVZtiuobB0j6EI04ulnzTea9gOFr5rJTDusLPRW4c+2p1AvO9AHW
	 FF+rCXET+aSLnBM2KIyleGY+W2F5c5Zo0l+SjQqCzqsvC5hzH9u8RyJ3BEp+1IlUwpn/c
	 yS9dA4Q4er5r0gK3SkwerJh/Te5toQ/IOqiO2Vxkdu7UYycoYpCD+GEjeld/vC8CVew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699817;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=u+6cASJ3bQzVg5KXokPB75jTH+6okXETRIt7nvSEgDo=;
	b=ZzgSA9Slc0zpYlBD4601C3z96h4hSdSE43AbmMPDKbfWan8fdjjZztD1Gm01+72henNX
	 zQxoUk85FSZWMavHz1rxXeEJvA98DP0tZkIqzO9o37NpPdThBTF5vrfwXymjqCnqbgTvs
	 tLMFb5w/YbDT+zkaqbr0Bo87lonp1JX/NTNm5ajuHtBgnq4kWi0RHPmt5BwEW8uaYXh4y
	 NpK20HPps7TlTO7eBuDvETjbaJmEs4XwDVPp3/jjHAwiKAvPgmijTps0lfz9hjgdO+SKs
	 Yq/ntEDG4HQ7ezZtSXo5anUf6s9QwWFQTZPO+CNJ8tRexkLXbNJ52DcL5yW1465qSXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkBlTB1v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47494606A697
	for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 06:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkBlTB1v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D19781F000DB;
	Thu, 31 Dec 2026 06:50:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798699817;
	bh=u+6cASJ3bQzVg5KXokPB75jTH+6okXETRIt7nvSEgDo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kkBlTB1vPqwhwDQpgSIcymbps+n+X5mgzfRAG4XCzL/byNfOkRp5VLTWfgZvjnWhG
	 4HHJY0qUaCqnWI4mjnQ4Q28EcVF8qnr/RYQGxMjVrJ8X7cpYy3FaF6mw0kwRGRnoyX
	 FNbDvXxZDx2oWFwDeehdsOYRDOjI8ZW+Ax03BIKQAdAwAqlNbte1ruulD7qRRPpT0G
	 fQN914G9rlLOGJI/aRRQYh+lqcsA/hmcvj6psO2XmNuC3uCDZO2+VH6JOYILb/q2ON
	 +/5a33HvtlZ+v5aRgjnwVt7o7hwgJ/zojqCMQKNPEutAHZjVm9ozmxBtH8fT/ySblK
	 4OejQv1V3y7Ag==
Message-ID: <sashiko-outbox-293648@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net: dim: clear dev->irq_moder and free after
 unregister_netdev
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziheng Wei" <zihengw03@163.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261230064942.2565771-1-zihengw03@163.com>
References: <20261230064942.2565771-1-zihengw03@163.com>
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
Date: Thu, 31 Dec 2026 06:50:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: dim: incomplete RCU teardown contract in
  net_dim_free_irq_moder()
--

commit e114553b030689e19369cedeec42bffe995929d9
Author: Ziheng Wei <zihengw03@163.com>

net: dim: clear dev->irq_moder and free after unregister_netdev

This commit clears dev->irq_moder on error and teardown paths in
lib/dim/net_dim.c, switches net_dim_free_irq_moder() to
kfree_rcu_mightsleep(), and moves virtnet_free_irq_moder() after
unregister_netdev() in virtnet_remove().

> diff --git a/lib/dim/net_dim.c b/lib/dim/net_dim.c
> index d8d4f65535596..3ac4ab8259012 100644
> --- a/lib/dim/net_dim.c
> +++ b/lib/dim/net_dim.c

[ ... ]

> @@ -148,20 +149,22 @@ EXPORT_SYMBOL(net_dim_init_irq_moder);
>  /* RTNL lock is held. */
>  void net_dim_free_irq_moder(struct net_device *dev)
>  {
> +	struct dim_irq_moder *moder =3D dev->irq_moder;
>  	struct dim_cq_moder *rxp, *txp;
> =20
> -	if (!dev->irq_moder)
> +	if (!moder)
>  		return;
> =20
> -	rxp =3D rtnl_dereference(dev->irq_moder->rx_profile);
> -	txp =3D rtnl_dereference(dev->irq_moder->tx_profile);
> +	rxp =3D rtnl_dereference(moder->rx_profile);
> +	txp =3D rtnl_dereference(moder->tx_profile);
> =20
> -	rcu_assign_pointer(dev->irq_moder->rx_profile, NULL);
> -	rcu_assign_pointer(dev->irq_moder->tx_profile, NULL);
> +	rcu_assign_pointer(moder->rx_profile, NULL);
> +	rcu_assign_pointer(moder->tx_profile, NULL);
> +	WRITE_ONCE(dev->irq_moder, NULL);
> =20
>  	kfree_rcu(rxp, rcu);
>  	kfree_rcu(txp, rcu);
> -	kfree(dev->irq_moder);
> +	kfree_rcu_mightsleep(moder);
>  }
>  EXPORT_SYMBOL(net_dim_free_irq_moder);

[Severity: Low]
Does switching net_dim_free_irq_moder() to WRITE_ONCE(dev->irq_moder, NULL)
and kfree_rcu_mightsleep(moder) actually make teardown RCU-safe for
concurrent readers?

dev->irq_moder is not annotated __rcu, and none of the lockless readers
follow an RCU protocol.  In net/ethtool/coalesce.c, coalesce_fill_reply()
loads dev->irq_moder twice without READ_ONCE() outside rcu_read_lock(), and
ethnl_set_coalesce_validate() runs without rtnl_lock() or rcu_read_lock().

In lib/dim/net_dim.c, net_dim_get_rx_irq_moder() and
net_dim_get_tx_irq_moder() dereference dev->irq_moder and the profile
pointer without READ_ONCE() or NULL checks, while net_dim_free_irq_moder()
clears rx_profile and tx_profile before clearing dev->irq_moder.

virtio_net is the only in-tree caller and now calls net_dim_free_irq_moder()
only after unregister_netdev() or before registration, so nothing hits this
today, but the half-RCU teardown gives future callers a misleading contract.
The kernel-doc in include/linux/dim.h also omits these preconditions.

Using plain dev->irq_moder =3D NULL and kfree(moder) with the RTNL and
post-unregister_netdev() preconditions documented (or converting
dev->irq_moder and its readers to __rcu) would make the contract consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230064942.2565=
771-1-zihengw03@163.com?part=3D1
