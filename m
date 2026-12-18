Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612966;
	b=4rJmw9DapJWHfKDI2dOzByjzXpvlQwbU7vZn6YGE/DXBRjG2HrxS+8/YJ5S8lBcy+YlZ
	 j2vBmzsdm9VnbVFR3LmtpKVipKoEA1Izr7QcL37QsY8n56pi4x05m6fCC7CaB/blUblG7
	 1VaHjtUGjOaQ/Ld8Vfii0LyYJf6y7Ctf04ioQIwlkbSKy7kZIiMhl4HaSrZG+otLSHK9P
	 VM+9ebKQ2oArRqhRCZrOCS0AkxllHXtHsxFfAEOIiBynzb1qH+PldChg0PvTohJ2hg+tk
	 aD7hZnCx+4rcRxBfLG9y34gGxTvuAnv4yalQMO8J/rMU3MgwlIyu4Cf5qE5GWFw13kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612966;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=I6odK75IGwR5NQjxasIXdn6EgztQ0gYN0YXwQ/O/BoM=;
	b=UgJlBBovScGCqkeUWLUK+VuLB9DXW6cZD8QDkx3kGH/+WoWopWPPIwIcXUO8FdoKfcka
	 Fxy2XRRj3aN2pLu0Yi3EL1T1z8x7hvJRuUf+e9VO1B24laXAFAY0qEVwUk8FcBgcXFfsr
	 QsriZFwV053iNqth0UNLPSNyEJI7oW+sECpKx+a74/90RwnJy1+PhjKv5NCzs1M/ROLNx
	 ZqMFH3QYbt4N8gry/faB6Du6TwAwGgEf2yruRetRCvjMSd6A4zCXrjItyVm4AILfo1+Sk
	 2RgU/RIbE5y8/kifyByz/PeTxsz+Po9pv3Z4aH4+PCP/ZfLskjlun/m++LjKQn2p9QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eyilXGVI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CED0E606A336
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 16:56:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eyilXGVI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 867961F000DB;
	Fri, 18 Dec 2026 16:56:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612966;
	bh=I6odK75IGwR5NQjxasIXdn6EgztQ0gYN0YXwQ/O/BoM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eyilXGVIbe+eudwba3ns4/JfWwspM7qHdZ7goPADfG4PTqNBJ5U7pjLyWcR/r28rq
	 qGRmFAjPlCaVM0P5BcFpvCEiAuGb4pXi7+7OOjdN4H9RgCUdAHcrur9JyYSJhU8XZo
	 vxXqLnzaKa+LWWT5oRwO9iF92y8NTZqWdpO1o+3plZFq5wOq+Cpw95+UrzvBUixtN8
	 46qHInZve6tRxyndSk/sexysBVLn8aU/gMtUJLqVvjgPcayI6hkTNYb6/jjeb4LcWX
	 r8HCCjNfV6aKpsAHs4IlpKTOXWzcuiCu/eQcFdC0+Snh9xP0XsxOobG4/R67bl9YpJ
	 FKNpcVFdkEEFQ==
Message-ID: <sashiko-outbox-278219@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v14 06/15] team: flush senders when a port
 changes how frames start
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261217165415.20980-7-zakinko@snowrabbit.org>
References: <20261217165415.20980-1-zakinko@snowrabbit.org>
 <20261217165415.20980-7-zakinko@snowrabbit.org>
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

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] team: team_dev_type_check_change() skips flush for nested LAG
  masters
- [High] net: netdev_flush_senders() resets live pfifo_fast qdiscs
  concurrently with TX
- [High] net: netdev_flush_senders() misses frames queued outside TX
  qdiscs
- [Medium] team: team_dev_type_check_change() skips update and flush on
  ipgre mismatch
- [Medium] net: netdev_flush_senders() cancels live taprio advance_timer
  permanently
- [Medium] net: netdev_flush_senders() misses skbs requeued in
  sch_direct_xmit()
- [Medium] net: netdev_flush_senders() issues redundant expedited RCU
  waits on noqueue devs
- [Medium] net: netdev_flush_senders() repeats unvisited upper DFS under
  rcu_read_lock()
- [Low] team: team_dev_type_check_change() re-flushes on each non-eth
  ARPHRD_ETHER port
--

commit 881e2ca1bdd14b0f8ca518f1490cd186abb0ad9f
Author: Showta Ishizaki <zakinko@snowrabbit.org>

team: flush senders when a port changes how frames start

This commit adds dev_has_eth_header() and netdev_flush_senders(),
annotates team_setup_by_port() writes with WRITE_ONCE(), and flushes
in-flight senders and upper TX qdiscs in team_dev_type_check_change()
when a new port changes the team's type or Ethernet-header behavior.

> diff --git a/drivers/net/team/team_core.c b/drivers/net/team/team_core.c
> index 65ac25e97ae31..65bcc8461caa6 100644
> --- a/drivers/net/team/team_core.c
> +++ b/drivers/net/team/team_core.c

[ ... ]

> @@ -2349,8 +2350,17 @@ static int team_dev_type_check_change(struct net_d=
evice *dev,
>  	char *portname =3D port_dev->name;
>  	int err;
> =20
> -	if (dev->type =3D=3D port_dev->type)
> +	if (dev->type =3D=3D port_dev->type) {
> +		/* A port of the team's type that builds no Ethernet
> +		 * header, an IFF_TUN device that TUNSETLINK made
> +		 * ARPHRD_ETHER: the type does not change, what af_packet
> +		 * takes the team for does.  The port is linked and not
> +		 * yet enabled.
> +		 */
> +		if (dev_has_eth_header(dev) && !dev_has_eth_header(port_dev))
> +			netdev_flush_senders(dev);
>  		return 0;
> +	}

[Severity: High]
Does this skip netdev_flush_senders() when port_dev is a stacked team or
bond master that holds an ARPHRD_ETHER IFF_TUN port?

Because dev_has_eth_header(port_dev) only inspects port_dev's own
header_ops and hard_header_len, an inner ARPHRD_ETHER team or bond master
still reports true even when it already contains a TUNSETLINK IFF_TUN
device.  Adding that inner master to an up outer team then skips the
flush, allowing pre-change Ethernet-validated CHECKSUM_PARTIAL frames
sitting in the outer team's qdisc to drain through the inner master onto
the L3-only tun port.  Walking port_dev's lower devices here would cover
stacked masters.

[Severity: Medium]
Can this early return miss header_ops mismatches between ports that share
ARPHRD_IPGRE?

Point-to-point ipgre has header_ops =3D=3D NULL and hard_header_len =3D=3D =
0,
while NBMA ipgre shares ARPHRD_IPGRE with ipgre_header_ops and
hard_header_len >=3D 24.  If a team first takes a point-to-point ipgre port
and later adds an NBMA ipgre port, dev->type matches and
dev_has_eth_header(dev) is false, so dev->header_ops stays NULL and
netdev_flush_senders() is skipped.  A tpacket_snd() caller that cached
hard_header_len =3D=3D 0 can then send CHECKSUM_PARTIAL frames validated fr=
om
offset 0 into ipgre_xmit(), which pulls the outer header while preserving
CHECKSUM_PARTIAL.

[Severity: Low]
Will adding a second non-Ethernet ARPHRD_ETHER port re-run
netdev_flush_senders() unnecessarily?

Because dev->header_ops and dev->hard_header_len stay unchanged after the
first TUNSETLINK IFF_TUN port is added, dev_has_eth_header(dev) remains
true.  Every subsequent port of that kind triggers another RTNL-held
netdev_flush_senders() wait and drops queued TX traffic, even though
af_packet already sees the first port and treats the team as non-Ethernet.
Checking whether team->port_list already has a !dev_has_eth_header() port
would avoid the extra flushes.

[ ... ]

> diff --git a/net/core/dev.c b/net/core/dev.c
> index c39a588d9c0ad..d45658b90077e 100644
> --- a/net/core/dev.c
> +++ b/net/core/dev.c
> @@ -8585,6 +8585,49 @@ int netdev_walk_all_upper_dev_rcu(struct net_devic=
e *dev,
>  }
>  EXPORT_SYMBOL_GPL(netdev_walk_all_upper_dev_rcu);
> =20
> +static int __netdev_reset_qdiscs(struct net_device *dev,
> +				 struct netdev_nested_priv *priv)
> +{
> +	qdisc_reset_all_tx_gt(dev, 0);
> +	return 0;
> +}
> +
> +/**
> + * netdev_flush_senders - wait out the frames sent to a master before a =
change
> + * @dev: master device
> + *
> + * For a master that stays up while its lower devices change what a send=
er
> + * takes it for; af_packet reads from them whether its frames start with=
 an
> + * Ethernet header.  A sender decides and transmits in one RCU read side
> + * section, to @dev or to a device stacked on it.  On return the senders
> + * that decided before the call are done, and what they left in a qdisc =
of
> + * @dev or of a device above it is dropped.  The caller keeps the change
> + * from taking effect on transmits until then.
> + */
> +void netdev_flush_senders(struct net_device *dev)
> +{
> +	struct netdev_nested_priv priv =3D {};
> +	int i;
> +
> +	ASSERT_RTNL();
> +
> +	synchronize_net();
> +	/* A frame that was dequeued just before its qdisc was reset has
> +	 * reached the next device down by the end of the wait.  One pass
> +	 * for each level of devices, @dev included, leaves it nowhere
> +	 * to be.
> +	 */
> +	for (i =3D dev->upper_level; i > 0; i--) {
> +		rcu_read_lock();
> +		netdev_walk_all_upper_dev_rcu(dev, __netdev_reset_qdiscs,
> +					      &priv);
> +		rcu_read_unlock();
> +		qdisc_reset_all_tx_gt(dev, 0);
> +		synchronize_net();
> +	}
> +}
> +EXPORT_SYMBOL_GPL(netdev_flush_senders);

[Severity: High]
Is it safe to call qdisc_reset_all_tx_gt() on live TCQ_F_NOLOCK qdiscs
such as pfifo_fast while TX is active?

Existing callers quiesce the queues first (for example,
netif_set_real_num_tx_queues() reduces real_num_tx_queues and calls
synchronize_net()).  With pfifo_fast running concurrently,
qdisc_reset_all_tx_gt() clears __QDISC_STATE_MISSED before unlocking
qdisc->seqlock without rescheduling:

CPU0                                CPU1
netdev_flush_senders()
  qdisc_reset_all_tx_gt()
    spin_lock_bh(&qdisc->seqlock)
    pfifo_fast_reset()
      __skb_array_consume() ...
                                    pfifo_fast_enqueue()
                                      skb_array_produce(skb)
                                    qdisc_run_begin()
                                      spin_trylock(&qdisc->seqlock) fails
                                      set __QDISC_STATE_MISSED
                                      spin_trylock(&qdisc->seqlock) fails
    clear_bit(__QDISC_STATE_MISSED) <-- wakeup lost, skb stranded
    spin_unlock_bh(&qdisc->seqlock)

The newly enqueued skb and its socket references are then stranded in the
ring indefinitely.  In addition, pfifo_fast_reset() zeroes every CPU's
cpu_qstats with plain stores concurrently with pfifo_fast_enqueue(), which
can permanently corrupt or underflow qlen and backlog, and its
__skb_array_consume() loop can livelock under sustained TX with BH
disabled and RTNL held.

[Severity: Medium]
Does calling qdisc_reset_all_tx_gt() on an active device permanently wedge
a software taprio root qdisc?

In software mode taprio_attach() grafts the root taprio qdisc onto every
TX queue, so qdisc_reset_all_tx_gt() calls taprio_reset() ->
hrtimer_cancel(&q->advance_timer).  Because advance_timer is only started
from taprio_change(), the gate schedule never advances again and
taprio_dequeue_from_txq() permanently blocks dequeueing once the current
gate closes or its budget runs out.

[Severity: Medium]
Can skbs requeued by sch_direct_xmit() survive netdev_flush_senders() and
drain after the new port is enabled?

For non-TCQ_F_NOLOCK qdiscs, sch_direct_xmit() drops root_lock across
dev_hard_start_xmit().  If a transmit returns NETDEV_TX_BUSY (for example
bond_start_xmit() when is_netpoll_tx_blocked() is true), the reset misses
the in-flight skb and synchronize_net() does not wait for the scheduled
NET_TX_SOFTIRQ:

CPU0                                CPU1
                                    sch_direct_xmit()
                                      spin_unlock(root_lock)
                                      dev_hard_start_xmit() -> TX_BUSY
netdev_flush_senders()
  qdisc_reset_all_tx_gt()
    spin_lock_bh(qdisc_lock)
    qdisc_reset()  <-- misses skb
    spin_unlock_bh(qdisc_lock)
                                      spin_lock(root_lock)
                                      dev_requeue_skb()
                                        splice skb to q->gso_skb
                                        __netif_schedule(q)
  synchronize_net()  <-- does not wait for NET_TX_SOFTIRQ
team_port_enable()
                                    <softirq> net_tx_action()
                                      xmit old skb to new port

Pre-change frames can then be transmitted through the newly enabled port
once net_tx_action() runs.

[Severity: High]
Does netdev_flush_senders() miss frames buffered by upper devices outside
TX qdiscs, such as nfnetlink_queue or ipvlan multicast backlogs?

With a bridge stacked over the team device and an nftables NFPROTO_BRIDGE
queue rule, br_forward_finish() parks a PACKET_VNET_HDR skb (preserving
CHECKSUM_PARTIAL) in nfnetlink_queue and exits af_packet's RCU section.
Because the team stays up across port addition, NETDEV_DOWN is never
emitted, so nfqnl_rcv_dev_event() leaves the packet queued until userspace
reinjects it via NF_ACCEPT after the non-Ethernet port is enabled.
An L2 ipvlan upper similarly defers multicast/broadcast skbs to
port->backlog for ipvlan_process_multicast() outside any TX qdisc, letting
pre-change frames reach the new port.

[Severity: Medium]
Can netdev_flush_senders() skip the extra loop passes when neither dev nor
its upper devices have a queueing qdisc?

Team devices set IFF_NO_QUEUE by default (so qdisc->enqueue is NULL), yet
the loop still runs dev->upper_level additional synchronize_net() calls
under RTNL.  Because rtnl_is_locked() is true, each call escalates to
synchronize_rcu_expedited(), triggering unnecessary all-CPU IPI storms and
stalling RTNL waiters.  Tracking whether any visited qdisc has
qdisc->enqueue, as dev_deactivate_queue() does, would avoid the extra
passes on noqueue stacks.

[Severity: Medium]
Can repeating netdev_walk_all_upper_dev_rcu() inside rcu_read_lock() cause
multiplicative qdisc resets and RCU stalls on DAG upper topologies?

netdev_walk_all_upper_dev_rcu() has no visited tracking, so when multiple
non-master uppers (such as VLANs on a team) share a master bridge or upper
team across multiple nesting levels, each shared upper subgraph is walked
once per distinct path and repeated dev->upper_level times.  Every visit
runs qdisc_reset_all_tx_gt() across all num_tx_queues (contending on the
global noop_qdisc lock for down devices) inside a single rcu_read_lock()
section while holding RTNL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217165415.2098=
0-1-zakinko@snowrabbit.org?part=3D6
