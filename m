Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797312627;
	b=nfuR2gVQc1mM43a28RdL3TitJwWvMgwj0k78Du5r+uvnPMzl8nd/hs/9poia9x2IbFwi
	 uAwFy/5LUcZUTqqqT01r6EcIsxrAUrShhqGzcVUlGvNMXGIbr+Oo2VLCUe3mcdCTMzVlk
	 KfpYyJWwzMc/SU0I4UEUbCgyAPhYVvlM9/yYyFuJUftmdztPUGSFaCXmpALdatlWB0XDh
	 LbiN8wZD7TtAulryC5v3CG2NIdDi4JBTxJ/wEuVgiRJFpwmthuzfd9U/tjhU1xYJOMZ1W
	 yhwXI2RfP3I4b2vv5urrwpBnkIBSjFy2aiDaxja95AtFeQOVSWJNol3mO2tDw1vXlLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797312627;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=J1ab+A44kf17GUzHh8edTCnY3+GUwFiZBxofV8FftAM=;
	b=1QdGAlveA8f/w+2VVgKfibhc4qRvaZu+TD8ERRiRHYViv93KFDg2BZ4ei6g/IssWWPwQ
	 KgV8fl3ePYlPN4YrPesiDZ1+ZM3qYv7Grr5KP1vgrjXPcMBlKje7Wwhq/THi0JZxcb7F7
	 qsy86JdqlK9gRZAAwDEpTi2qeM4uxJkmA1eh+xT+RwQDMXjRb7D7z936VqY7GWqmW1Nxn
	 X0KdmJhRb11xRsjs49hJwuw4lik8ymmiCgB42PrcyDXCrSc4ymSxmPVs1BLlwHrD3tntH
	 2gCzHkRgK1niz0qnsNcAlu2I6qa+4Lm4A4vM/FqnV+cMo5sn0ekSwj3pZj5CDF6e30A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K6LMh7ir;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37164606A31D;
	Tue, 15 Dec 2026 05:30:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K6LMh7ir
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 508E71F00936;
	Tue, 15 Dec 2026 05:30:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797312627;
	bh=J1ab+A44kf17GUzHh8edTCnY3+GUwFiZBxofV8FftAM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=K6LMh7irT61X8WOvzTImAjSBGcF6AReDRQKjtpMrbFO5Nc9Oo4c/Bu00WElIxDJr5
	 jTujOAzzE1PU2Hg5GSgW0DTNYQO1pqMIkRnV8wnfItgv7oyOnGXLFerXXNVXR6hhvZ
	 XM+lY/rVXgLavLpMhKK/wMecPcmlCXbrB4K1u/D/iuLQ2ycg3ncEFEyL7lwzVT7fo1
	 8HWbetnXqY5Zsa02i4/XUgU+IOyPvfc7qVEmX/F2d3gvnCsHc43OpYNpmOqjhMMK9N
	 TT6GSDeMuVftgXmbMrl+iZy1dzz3Z72uM8TGaOaz6NYQGO4t5WRZ82m72AV1Pwl8xd
	 YWOTTzfF07oCg==
Subject:
 Re: [PATCH net 2/2] virtio_net: restore the VLAN filter table on resume
From: netdev-bot+sashiko@kernel.org
To: yanhaishuang@cmss.chinamobile.com
Cc: netdev@vger.kernel.org, mst@redhat.com, jasowangio@gmail.com,
 eperezma@redhat.com, xuanzhuo@linux.alibaba.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Date: Tue, 15 Dec 2026 05:30:25 +0000
Message-ID: <179731262583.3136.11362031719663923802@kernel.org>
In-Reply-To: <20261211045934.3948-3-yanhaishuang@cmss.chinamobile.com>
References: <20261211045934.3948-3-yanhaishuang@cmss.chinamobile.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] On resume, virtnet_restore_vid() programs every entry of
  vlan_info->vid_list into the device as an 802.1Q (C-tag) filter,…
- [Medium] One failure during the new restore loop silently leaves the
  rest of the device's freshly reset VLAN filter table unprogrammed.
- [Medium] virtio_net: virtnet_restore_up() releases RTNL before
  netif_device_attach()

--

virtio_net: restore the VLAN filter table on resume

A device reset during suspend empties the device's VLAN filter table, and
virtnet_restore() never programmed it again. This patch adds a
vlan_for_each() walk in virtnet_restore_up() that sends
VIRTIO_NET_CTRL_VLAN_ADD for each VLAN ID before the queues are enabled.

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index da6dd52c58ed5..332d2b6a0bbd2 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -4020,6 +4020,13 @@ static int virtnet_vlan_rx_kill_vid(struct net_device *dev,
>  	return 0;
>  }
>
> +static int virtnet_restore_vid(struct net_device *vdev, int vid, void *arg)
> +{
> +	struct virtnet_info *vi = arg;
> +
> +	return virtnet_vlan_rx_add_vid(vi->dev, htons(ETH_P_8021Q), vid);
                                                ^^^^^^^^^^^^^^^^^^

[Severity: Medium]

Can this put 802.1ad VLAN IDs into the device's C-tag filter?

vlan_for_each() walks every entry on vlan_info->vid_list, whatever its
protocol. It passes only the VID to the callback:

net/8021q/vlan_core.c:vlan_for_each() {
    ...
	list_for_each_entry(vid_info, &vlan_info->vid_list, list) {
		vdev = vlan_group_get_device(&vlan_info->grp, vid_info->proto,
					     vid_info->vid);
		ret = action(vdev, vid_info->vid, arg);
    ...
}

virtio_net sets NETIF_F_HW_VLAN_CTAG_FILTER but never
NETIF_F_HW_VLAN_STAG_FILTER. So for an 802.1ad entry,
vlan_add_rx_filter_info() returns early and ndo_vlan_rx_add_vid is never
called:

net/8021q/vlan_core.c:vlan_hw_filter_capable() {
    ...
	if (proto == htons(ETH_P_8021AD) &&
	    dev->features & NETIF_F_HW_VLAN_STAG_FILTER)
		return true;
	return false;
}

__vlan_vid_add() still adds the entry to vid_list. On resume, the new
callback hard-codes htons(ETH_P_8021Q) and sends VIRTIO_NET_CTRL_VLAN_ADD
for that VID.

For example, with only this configured:

  ip link add link eth0 name eth0.200 type vlan proto 802.1ad id 200

the device filters C-tagged VID 200 frames before suspend and accepts them
after resume. 802.1ad entries can also come from upper devices, such as a
bridge with vlan_protocol 802.1ad.

When the 802.1ad VLAN is later deleted, vlan_kill_rx_filter_info() hits
the same capability check. It never calls ndo_vlan_rx_kill_vid, so the
extra C-tag entry stays until the next device reset.

This also seems to contradict the commit message:

  "With the fix all are answered and the table is the same as before
  suspend"

The vdev argument can't be used to recover the protocol either. It is
NULL for entries that have no VLAN netdev, such as VID 0 added by the
8021q core on NETDEV_UP, or VIDs added by bond, team or bridge.

Would protocol-aware state work better here? One option is a driver-side
bitmap of C-tag VIDs, kept up to date in virtnet_vlan_rx_add_vid() and
virtnet_vlan_rx_kill_vid().

> +}
> +
>  static void virtnet_clean_affinity(struct virtnet_info *vi)
>  {
>  	int i;
> @@ -5825,8 +5832,12 @@ static int virtnet_restore_up(struct virtio_device *vdev)
>
>  	rtnl_lock();
>
> -	/* The reset reverted the MAC address to the device's default. */
> +	/* The reset reverted the MAC address to the device's default and
> +	 * emptied the VLAN filter table.
> +	 */
>  	virtnet_send_mac_address(vi, vi->dev->dev_addr);
> +	if (vi->dev->features & NETIF_F_HW_VLAN_CTAG_FILTER)
> +		vlan_for_each(vi->dev, virtnet_restore_vid, vi);

[Severity: Medium]
Is there a window here where deleting a VLAN leaves a stale entry in
the device filter table?

virtnet_freeze_down() calls netif_device_detach(), so
__LINK_STATE_PRESENT is still clear while this walk runs. After the
walk and virtnet_open(), virtnet_restore_up() calls rtnl_unlock() and
only then netif_device_attach(). If another RTNL holder deletes a VLAN
in that window, the kill never reaches the device:

net/8021q/vlan_core.c:vlan_kill_rx_filter_info() {
	if (!vlan_hw_filter_capable(dev, proto))
		return 0;

	if (netif_device_present(dev))
		return dev->netdev_ops->ndo_vlan_rx_kill_vid(dev, proto, vid);
	else
		return -ENODEV;
}

__vlan_vid_del() only warns about the -ENODEV and still removes the
entry from vlan_info->vid_list. The VID that vlan_for_each() just
programmed then stays in the device table until the next reset, so
the device keeps accepting tagged frames for a VLAN that is gone.
Before this patch the table was still empty at this point, so a
missed kill was harmless.

One way to hit this even with the freezer enabled is netns teardown.
netns_wq comes from create_singlethread_workqueue() and is not
WQ_FREEZABLE, so cleanup_net() can run during dpm_resume().
default_device_exit_batch() takes RTNL and calls dellink on the VLAN
uppers in the dying netns, which ends up in unregister_vlan_dev() ->
vlan_vid_del() on vi->dev. Without the freezer, a plain ip link del
from userspace can land in the same window. An RTNL waiter that
blocked while the control vq commands above were running is woken
right at rtnl_unlock(), so no special timing is needed.

Should netif_device_attach() move under RTNL, after a successful
virtnet_open() and before rtnl_unlock()? netif_tx_lock_bh() nests
fine inside RTNL, so the existing tx lock around the attach could
stay as it is.

                ^^^^^^^^^^^^^

[Severity: Medium]

What happens to the remaining VLAN IDs if one add fails during this walk?

The only non-zero return from virtnet_vlan_rx_add_vid() is an allocation
failure:

	_vid = kzalloc_obj(*_vid);
	if (!_vid)
		return -ENOMEM;

virtnet_restore_vid() passes that value back, and vlan_for_each() stops at
the first non-zero return:

		ret = action(vdev, vid_info->vid, arg);
		if (ret)
			return ret;

No VIRTIO_NET_CTRL_VLAN_ADD is then sent for any later VID.
virtnet_restore_up() drops the return value and logs nothing before it
enables the queues.

The 8021q core still thinks every VID is programmed. It only calls
ndo_vlan_rx_add_vid on the first reference to a VID, so it never pushes
the missing ones again. Tagged traffic for those VLANs is then dropped
whenever the interface is not promiscuous.

A command the device rejects only gets a dev_warn() and returns 0, so the
walk continues in that case.

Should virtnet_restore_vid() keep going, or at least warn, on error? And
should the return value of vlan_for_each() be checked here?

>
>  	if (netif_running(vi->dev))
>  		err = virtnet_open(vi->dev);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211045934.3948-1-yanhaishuang%40cmss.chinamobile.com
