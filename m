Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171781;
	b=rVdlqKwxCLHiokz+8RuzeceeNbjGj9C8T7I1Xo5E4WoRkPAY1WNEneQEZ/yewZS5589W
	 pu9SPTMeURDEHgujgVJ4Tb4FWoOKmcgsd801tFTH/OJsa7mvwjEWFyHJN+95WYkijm9L6
	 NRqkCY9+t032YHIXWJwDt2zjvBQUTOTh5B0hOnW0LlXWSxYm8KnP2mazXYIaDLb7g1Mqj
	 JmE1H6gaV8ppZ/tRA8SPfWCu71xvuFVP2j8m0cbyV+63K5cCDjJlIc0wYuHXdRcillpj9
	 Aul/0EFqn5jNXiyfr7yq+zZsMrUe5lyANqT3P6+ySX46q3x8DIgybVLhyn9BEX31jyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171781;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Hj8fjFR6L24KR7D+EItUxj7bcAn0AsBzP+bH3ewpKDQ=;
	b=pNJL8tngm5/CdQjuBXZ6P6jBAWJaEsHbrdBTYW9OCCMkHmjKxcUCRuvB1i/ItV5q0tvx
	 ETaWDdvGHw7UL9vWIQibQ14ZWi4nruyQdLqAo3p6hcb9sD7/bNTCq1QYch8qH3bwNong6
	 Y2IJ7Q/uvrOoEwDDc6O6wrbTpC2pDAsjOZIEkSSK+5g9lOFWMvUW1jlJpwI/E0Ngy8ljP
	 BAFXLrGrMA2T9jbcIwdoJ/YSGlI4ld4jPGIab6Kbq9pZUrrl7Pcdl9HmTP08K+7XEWk7L
	 bS0hfbS5/ua87wMX8/M1ZhwIDXaWs0Rtlqnz/RuLuNkGPxKn49BdNkPjcPAUVq288aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQKk60Ln;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB45B606A32E;
	Sun, 13 Dec 2026 14:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQKk60Ln
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 639711F01565;
	Sun, 13 Dec 2026 14:23:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797171781;
	bh=Hj8fjFR6L24KR7D+EItUxj7bcAn0AsBzP+bH3ewpKDQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bQKk60LnAQvedPlgMh6oc5yJgX7QeriR+pQ1pWVZ0Zy4WTLeT9B3M71Wxd0c20C37
	 TD6lmITXwNn5NCywtYjH5/aPjLZVmUWAsLpHRdRwhfNeGDKUdNDbiFizebiKfWnQtb
	 zl2qbKkpA7kTHkj7SJ98gfJ4bKN0dp3IFMmYpVX6QhcbPy99gTiNcHSctLVHi5Ris0
	 llNU0k1ivx17ZHTcIW17JFJwULHoHH96+QnT+VbC3L6wjlcGRciv+9qkKmf9uxMaM2
	 ka9iCWzS4YhiWitzMQbwII28qxw87qgP0S+A71k30F3GhImGbO1PVdup7c+2FEmPih
	 AwVYUOTvrNLXw==
Subject:
 Re: [PATCH net v2 2/3] virtio_net: restore the VLAN filter table on resume
From: netdev-bot+sashiko@kernel.org
To: yanhaishuang@cmss.chinamobile.com
Cc: netdev@vger.kernel.org, mst@redhat.com, jasowangio@gmail.com,
 eperezma@redhat.com, xuanzhuo@linux.alibaba.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, virtualization@lists.linux.dev,
 bpf@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Sun, 13 Dec 2026 14:22:59 +0000
Message-ID: <179717177978.3136.7142241138654896973@kernel.org>
In-Reply-To: <20261212140643.47640-3-yanhaishuang@cmss.chinamobile.com>
References: <20261212140643.47640-3-yanhaishuang@cmss.chinamobile.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] virtio_net: vlan_get_rx_ctag_filter_info() skips restore
  without 8021q.ko
- [Low] The commit message for "virtio_net: restore the VLAN filter table
  on resume" makes a side claim that does not hold.

--

virtio_net: restore the VLAN filter table on resume

This patch makes virtnet_restore_up() push the 802.1Q VLAN IDs back to
the device with vlan_get_rx_ctag_filter_info() after resume. The device
reset during suspend clears its VLAN filter table. The patch also moves
netif_device_attach() inside the RTNL section so the push sees
netif_device_present().

> Push the 802.1Q VLAN IDs again with vlan_get_rx_ctag_filter_info().
> It needs the device present, so attach it before dropping RTNL; this
> also stops a VLAN deleted right after resume from staying in the table.

[Severity: Low]

Is the last part of this paragraph accurate? The first paragraph says the
reset empties the device's VLAN filter table. If so, how can a deleted VLAN
stay in that table?

A delete goes through vlan_vid_del()->__vlan_vid_del(). That function
removes the VID from vid_list even when the kill fails with -ENODEV because
the device is not present yet:

net/8021q/vlan_core.c:__vlan_vid_del() {
    ...
	err = vlan_kill_rx_filter_info(dev, proto, vid);
	if (err && dev->reg_state != NETREG_UNREGISTERING)
		netdev_warn(dev, "failed to kill vid %04x/%d\n", proto, vid);

	list_del(&vid_info->list);
    ...
}

With the old ordering (rtnl_unlock() and then netif_device_attach()), a
delete in that window finds a table that is already empty, and nothing
pushes the VIDs back.

The push could also go after unlock, attach and re-taking RTNL. In that
case a delete before the attach removes the VID from vid_list, so the VID
is never pushed. A delete after the attach reaches a device that is
present. Neither case leaves a stale entry.

The reordering seems to matter for adds instead. vlan_add_rx_filter_info()
returns -ENODEV when the device is not present:

	if (netif_device_present(dev))
		return dev->netdev_ops->ndo_vlan_rx_add_vid(dev, proto, vid);
	else
		return -ENODEV;

With the old unlock-to-attach window, a VLAN added right after resume could
fail. The patch closes that window by keeping the attach under RTNL.

This patch is tagged for stable. Could the commit message describe the
add-side race instead? The next patch in the series ("virtio_net: keep the
XDP program across suspend") keeps the same attach, push and unlock order,
so this rationale is not corrected later in the series.

[ ... ]

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -5826,16 +5826,23 @@ static int virtnet_restore_up(struct virtio_device *vdev)
>  
>  	virtnet_send_mac_address(vi, vi->dev->dev_addr);
>  
> -	if (netif_running(vi->dev))
> +	if (netif_running(vi->dev)) {
>  		err = virtnet_open(vi->dev);
> -	rtnl_unlock();
> -	if (err)
> -		goto err_destroy_pools;
> +		if (err) {
> +			rtnl_unlock();
> +			goto err_destroy_pools;
> +		}
> +	}
>  
>  	netif_tx_lock_bh(vi->dev);
>  	netif_device_attach(vi->dev);
>  	netif_tx_unlock_bh(vi->dev);
>  
> +	/* Needs netif_device_present(), so do it after attaching */
> +	if (vlan_get_rx_ctag_filter_info(vi->dev))
> +		netdev_warn(vi->dev, "Failed to restore VLAN filters\n");
> +	rtnl_unlock();
> +
>  	enable_rx_mode_work(vi);
>  	return 0;
>  

[Severity: Medium]
Does this restore anything when 8021q is built as a module and is not
loaded?

vlan_get_rx_ctag_filter_info() only sends NETDEV_CVLAN_FILTER_PUSH_INFO
down the netdevice notifier chain. The only handler for that event is
vlan_device_event() in net/8021q/vlan.c, which calls
vlan_filter_push_vids(). vlan_notifier_block is registered in
vlan_proto_init(), so the handler only exists while 8021q.ko is loaded.

With CONFIG_VLAN_8021Q=m, vlan_core.o is still built into vmlinux, and
that is where vlan_vid_add() lives. A VLAN-filtering bridge calls
vlan_vid_add() from __vlan_vid_add() in net/bridge/br_vlan.c, and DSA
and HSR do the same. Those VIDs land in dev->vlan_info->vid_list and
are programmed through virtnet_vlan_rx_add_vid() without 8021q.ko ever
being loaded. The module can also be unloaded after the last 802.1Q
VLAN netdev goes away while a bridge port still holds VIDs.

In that setup nothing handles the event, call_netdevice_notifiers()
returns NOTIFY_DONE and notifier_to_errno() turns that into 0.
virtnet_restore_up() then returns success without the netdev_warn(),
and the device's filter table stays empty after the reset. Tagged
traffic on a VLAN-filtering bridge port is still dropped once
promiscuous mode is off, which is the symptom this patch sets out to
fix, and nothing is logged.

The QEMU test in the commit message presumably used a VLAN netdev on
eth0, which pulls in 8021q.ko, so it would not show this.

Should the replay avoid depending on the 8021q notifier? For example,
virtio_net could record the VIDs passed to virtnet_vlan_rx_add_vid()
and virtnet_vlan_rx_kill_vid() and replay them here, or vlan_core.c
could provide a built-in helper that pushes dev->vlan_info directly.
Would one of those work for you? The next patch in the series keeps
this call unchanged, so the gap is not closed later either.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212140643.47640-1-yanhaishuang%40cmss.chinamobile.com
