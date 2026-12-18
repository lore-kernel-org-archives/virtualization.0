Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612967;
	b=nG8XpAABtYJDOvKHn0wmOgSlV/D1ueRdPjAWR2NHs7DqtOGQEpjJdIsyJvw/H4d61k/I
	 kz8yWHya6vFw8/iX/9QvJKL3sDTFRsM+GRXgZIA4cfh8Z+2pDnHv7oq76Z8f05//bhbL1
	 82DegRGTMG76VZLmsylpRkjthHqmYm4vYDisft+yPbmzLdCzf5FZVxB2aqVnSh6OP9Miw
	 XY2dLYW9+NCo661INqTAkZEPdFCEq8wzGI5NKiOqq/2s9tkZpd58p3o84OjIrxcckz3V/
	 Y++FijT07dG/oD4sIGNWIhieLus2ZUcP8v67ld9DI/w+1exUTWxI8BmnarmJeCLiTwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612967;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5QcXmD9smvNDlW4ZPrE7w703LCbyUMqpgrlpRVkvYt0=;
	b=BGWkoUyv1/ZX4Ltd3xY+hsP3JC3yN3ZwwQT14CDliYrUZ4pXaK3yqKZAK9Q3xrVIvxrb
	 p4hJsewNJeO+/xysN+aJc2cYdVCgVF65IvjBCRlVT8f/yl7diGpq4A14h0CZn1nrI3ctE
	 MMhfitDUMwaxECjmJEVleVryHmG39lG8MF3/UpTwtJUqCogNmhazSXNvyVova1c7PcqtF
	 mNSzfk647eXXiK5cDJDsATAKJIyPn9qXFkgPEjFgZbkVfReHakN4Ujmxqm8FNAtQjuG4z
	 jYL59DuiGc95wmxUwVYoapv53Yig+ZWARa9v5K417c+62Te8vjOGtSO0Qw+2//mkt8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dtX7/4Vz";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C905606A32D
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 16:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtX7/4Vz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C2EF1F000DB;
	Fri, 18 Dec 2026 16:56:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612967;
	bh=5QcXmD9smvNDlW4ZPrE7w703LCbyUMqpgrlpRVkvYt0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dtX7/4VzV20jG8EBjWGCrFrFxeVXCfIODznUEcO0PkuOkGKeG9IwmXshwgH2Ny/Yu
	 hCq978iyJq2jzHOO+e0D8UsYrdKcT5XPhH8+MDe2UHzS7vF6Ka2z9kN8J0ONbc5mPy
	 g560PVbViRO7M8EBwQAkbHNYmgommnpHVXPiyCoQqbul5Ih7f6CLNacgxVDYIzJySk
	 sQ5qJHAz5zk2HN+fbgjN1fahgQzIaimna4IAeL6OOv5nsc0XioSRraD0OJrlzX72ZQ
	 Ern4KCIQdcJeNy6wBZ2TI4q6E6e0mLRwhkrjoThbsq5fGTgmRlQmRKmJyYFUZdPob/
	 wqnqB7wTqPU3g==
Message-ID: <sashiko-outbox-278220@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v14 07/15] bonding: flush senders when a slave
 changes how frames start
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261217165415.20980-8-zakinko@snowrabbit.org>
References: <20261217165415.20980-1-zakinko@snowrabbit.org>
 <20261217165415.20980-8-zakinko@snowrabbit.org>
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
Date: Fri, 18 Dec 2026 16:56:06 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] bonding: bond_enslave() misses stacked lower devices without
  Ethernet headers
- [High] bonding: round-robin IGMP TX via curr_active_slave bypasses
  backup hold
- [Medium] bonding: err_undo_flags in bond_enslave() omits
  netdev_flush_senders()
- [Medium] bonding: bond_setup_by_slave() and bond_ether_setup() lack
  WRITE_ONCE()
- [Medium] bonding: bond_enslave() repeats netdev_flush_senders() on
  extra TUN slaves
--

commit 333c69384b3403765d04b7ffbea514cc3c1ee818
Author: Showta Ishizaki <zakinko@snowrabbit.org>

bonding: flush senders when a slave changes how frames start

This commit calls netdev_flush_senders() in bond_enslave() after a first
slave changes the bond device type, and temporarily links non-Ethernet-head=
er
slaves of the same type in the backup state while flushing senders.

> diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_m=
ain.c
> index 042d7c75548fa..079b8b11469b6 100644
> --- a/drivers/net/bonding/bond_main.c
> +++ b/drivers/net/bonding/bond_main.c

[ ... ]

> @@ -1986,6 +1987,16 @@ int bond_enslave(struct net_device *bond_dev, stru=
ct net_device *slave_dev,
>  			else
>  				bond_ether_setup(bond_dev);

[Severity: Medium]
Should bond_setup_by_slave() and bond_ether_setup() use WRITE_ONCE() when
updating bond_dev->header_ops, bond_dev->type, and
bond_dev->hard_header_len?

Both functions write those fields with plain stores (bond_ether_setup()
via ether_setup() while bond_dev is still IFF_UP), while
dev_has_eth_header() and af_packet read them locklessly with READ_ONCE().
That creates a data race with store-tearing risk on a live device, unlike
team_setup_by_port() in commit "team: flush senders when a port changes
how frames start".

> +			/* af_packet decides how to validate a frame from
> +			 * the device type and keeps the RCU read lock until
> +			 * the frame is queued.  bond_ether_setup() does not
> +			 * close the device, and a sender can wake between
> +			 * the dev_close() in bond_setup_by_slave() and the
> +			 * change: leave no frame from before it for the
> +			 * slave, as team_dev_type_check_change() does.
> +			 */
> +			netdev_flush_senders(bond_dev);

[Severity: Medium]
Does the err_undo_flags rollback path also need netdev_flush_senders()?

drivers/net/bonding/bond_main.c:bond_enslave() {
    ...
err_undo_flags:
    ...
		if (bond_dev->type !=3D ARPHRD_ETHER) {
			dev_close(bond_dev);
			bond_ether_setup(bond_dev);
		}
    ...
}

When an IFF_UP empty bond fails to enslave a non-Ethernet first slave
(for instance, if dev_set_mtu() fails), bond_setup_by_slave() has already
reopened bond_dev with the non-Ethernet type.  Rolling back with only
dev_close() and bond_ether_setup() leaves the same pre-change sender
window and upper-device qdiscs unflushed, and a later Ethernet enslave
will not flush because bond_dev->type is already ARPHRD_ETHER.

[ ... ]

> @@ -2241,12 +2252,32 @@ int bond_enslave(struct net_device *bond_dev, str=
uct net_device *slave_dev,
>  		goto err_detach;
>  	}
> =20
> +	/* A slave of the bond's type that builds no Ethernet header, an
> +	 * IFF_TUN device that TUNSETLINK made ARPHRD_ETHER: the type does
> +	 * not change, what af_packet takes the bond for does, once the
> +	 * slave is linked.  From then on the slave can be picked as well:
> +	 * tlb_get_least_loaded_slave() walks the list af_packet does.
> +	 * Link it in the backup state, which bond_slave_can_tx() refuses,
> +	 * until the frames from before the link are gone.  A slave that
> +	 * its mode left a backup is not touched: the ARP monitor and the
> +	 * 802.3ad mux change that state without RTNL.
> +	 */
> +	flush =3D dev_has_eth_header(bond_dev) && !dev_has_eth_header(slave_dev=
);

[Severity: High]
Can enslaving a stacked device with a non-Ethernet-header lower bypass
both the backup hold and netdev_flush_senders()?

For example, an inner ARPHRD_ETHER bond carrying an IFF_TUN slave set to
ARPHRD_ETHER via TUNSETLINK still satisfies dev_has_eth_header().  When
that inner bond is enslaved into an IFF_UP outer bond, dev_open()
activates its TUN slave, flush evaluates to false, and pre-link
Ethernet-validated af_packet PACKET_VNET_HDR frames can reach the TUN
device immediately.

Walking transitive lower devices of slave_dev with
netdev_walk_all_lower_dev() in addition to checking slave_dev itself
would cover stacked bonds, teams, macvlans, and vlans.

> +	hold =3D flush && bond_is_active_slave(new_slave);
> +	if (hold)
> +		new_slave->backup =3D BOND_STATE_BACKUP;

[Severity: High]
Is the BOND_STATE_BACKUP hold bypassed for IPv4 IGMP traffic in
round-robin mode via bond->curr_active_slave?

In trunk modes, bond_enslave() assigns bond->curr_active_slave earlier
before setting new_slave->backup or flushing senders.  For IPv4 IGMP
frames, bond_xmit_roundrobin_slave_get() (and
bond_xdp_xmit_roundrobin_slave_get()) returns curr_active_slave directly
without checking bond_slave_can_tx():

CPU0                               CPU1
bond_enslave()
  bond->curr_active_slave =3D new
  new->backup =3D BOND_STATE_BACKUP
  bond_master_upper_dev_link()
  netdev_flush_senders()
                                   bond_start_xmit() (IPv4 IGMP)
                                     bond_xmit_roundrobin_slave_get()
                                       slave =3D bond->curr_active_slave
                                       <-- bypasses backup hold

Pre-link Ethernet-validated af_packet IGMP frames can therefore be sent
to the new non-Ethernet-header slave during netdev_flush_senders().
Deferring the curr_active_slave assignment until after the flush and
activating new_slave (or checking bond_slave_can_tx() in round-robin
IGMP selection) would close this window.

>  	res =3D bond_master_upper_dev_link(bond, new_slave, extack);
>  	if (res) {
>  		slave_dbg(bond_dev, slave_dev, "Error %d calling bond_master_upper_dev=
_link\n", res);
>  		goto err_unregister;
>  	}
> =20
> +	if (flush)
> +		netdev_flush_senders(bond_dev);
> +	if (hold)
> +		new_slave->backup =3D BOND_STATE_ACTIVE;

[Severity: Medium]
Will enslaving each additional non-Ethernet-header slave repeat
netdev_flush_senders() unnecessarily?

Because enslaving the first such slave leaves dev_has_eth_header(bond_dev)
true, every 2nd..Nth ARPHRD_ETHER IFF_TUN slave evaluates flush as true
even though af_packet already treats the bond as non-Ethernet-header.
Each redundant call runs under rtnl_lock(), triggers
synchronize_rcu_expedited() broadcast IPIs, and resets live TX qdiscs on
bond_dev and its upper devices, dropping queued packets.

Checking before linking whether bond_dev already has a lower device
failing dev_has_eth_header() would avoid the repeat flushes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217165415.2098=
0-1-zakinko@snowrabbit.org?part=3D7
