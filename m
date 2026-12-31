Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798700317;
	b=Sm32zEc5VpdZ0MBrj4M28cDKut4mOfQDNyjwwjhNRG3aA8qf/lS6WQG/faLKJPIj2H9V
	 yHpaop11JfpgkXRNOH9Ku+Ilp/dFFrdRQ0RergUcLcjTCwpZ86JL6rbG//uKgvlhXOmev
	 hWXARwFcLkzJmcFirAuQnCkfQWxKGoNdCIQ+RC/6sH3einhRpkCgLKEHEXBbkJ0bTYFvg
	 IrE10rhJvQwZac9i0wi/isrifKgb0pyAa+QLq4WBWAqOCfuohnLIFuRFQiw0aSS0cI4tH
	 OU4HiYKhxyeoQH+0j7c6Gkqu8+NJCBn24qfyakCBXcF7I9QKWHBB2PGpoo5FO5U4p6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798700317;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Bx50ClDuZX/eTiYSy1OxsxjvjCw08mO27b+LFwSO/k4=;
	b=muKCJGXI4cccEJppywghoRZGpSu4wBPrH51ZK1J5x9+JnPussmOdfaJaL7/wsmA30AXW
	 HdxK9P2LHOrX4+Ilv0SAmlKelhSY0HjH2SVPIRHmYNduGh8+DDQin2TsF9UyxRL82BjaU
	 w0LrMppClIEywHEZ107vlyLRvDLNZLuAMLKzehgnWyWUB9zrqtn+7U/KBa021vNs5GpCW
	 g+FT7pV6P/Qx7Kgjh980s0QjHHSPtprivCIrdDzOiILHzHQnuwfTNdG6mbH0gwaQxiClf
	 /MBLN1CSKZE2HlW3hkGK1rORx9OLTDMgw6Z8loNGltAngsUabgUSfysw9D4BrCoftkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PrPiJwjR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2117A606A31F;
	Thu, 31 Dec 2026 06:58:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PrPiJwjR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 110D41F000DA;
	Thu, 31 Dec 2026 06:58:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798700316;
	bh=Bx50ClDuZX/eTiYSy1OxsxjvjCw08mO27b+LFwSO/k4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PrPiJwjRgFJrukogGR1eJB1c+P2lnt4RL7CEuPDyuQn2urYtIats4UJdEayyQKObq
	 tAmtA0pqF5MRwXzii9IVzdn2rfo/MCfeqjLkNIzmdI3tuINnwczWPiwfZLbltMlM6u
	 yZaP4Hh9241hpMFzgjqRxVuHtHwvkkJMyXNw+9uUmi/J1jnrl/eLyiCQeWrn9lSwWm
	 FeP0bUhbyf0owuT+JKiRS2xirsK/51szgwffXxoKiBfZMCkZokF9uSN3l5Nu3Lq7fG
	 reJWs3Rae1csw9AJszh4QVIedw+eM9dNGUMsIKUsWwuqJ41Lia96Q6MMQHgozBJr0e
	 8xLqVkO8mp0TA==
Subject: Re: [PATCH net] virtio-net: require CTRL_VQ for DEVICE_STATS and
 CTRL_GUEST_OFFLOADS
From: netdev-bot+sashiko@kernel.org
To: 17868388227@163.com
Cc: mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com,
 netdev@vger.kernel.org, virtualization@lists.linux.dev,
 xuanzhuo@linux.alibaba.com, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, byu@xidian.edu.cn, 26031212613@stu.xidian.edu.cn,
 kuba@kernel.org
Date: Thu, 31 Dec 2026 06:58:35 +0000
Message-ID: <179870031561.2435140.580110528101943573@kernel.org>
In-Reply-To: <20261228065653.506891-1-17868388227@163.com>
References: <20261228065653.506891-1-17868388227@163.com>
X-sashiko-severity: High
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

Critical: 0 · High: 1 (1) · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The guest-offloads control command can still hit
  BUG_ON(!VIRTIO_NET_F_CTRL_VQ) after this patch.
- [Medium] For VIRTIO_NET_F_CTRL_GUEST_OFFLOADS, the patch replaces a
  crash that needs an explicit admin action with an unconditional probe…
- [Low] The patch combines two independent fixes with different stable
  ranges in one hunk of virtnet_validate_features().

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  virtnet_config_changed_work() lets a device-supplied config value…

--

virtio-net: require CTRL_VQ for DEVICE_STATS and CTRL_GUEST_OFFLOADS

This patch extends virtnet_validate_features() so that devices offering
VIRTIO_NET_F_DEVICE_STATS or VIRTIO_NET_F_CTRL_GUEST_OFFLOADS without
VIRTIO_NET_F_CTRL_VQ are rejected at probe time. The goal is to keep the
control commands used by those features from reaching the BUG_ON() in
virtnet_send_command_reply().

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 5eef2c3159638..2551d79741c22 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -6733,6 +6733,10 @@ static bool virtnet_validate_features(struct virtio_device *vdev)
>  	     VIRTNET_FAIL_ON(vdev, VIRTIO_NET_F_NOTF_COAL,
>  			     "VIRTIO_NET_F_CTRL_VQ") ||
>  	     VIRTNET_FAIL_ON(vdev, VIRTIO_NET_F_VQ_NOTF_COAL,
> +			     "VIRTIO_NET_F_CTRL_VQ") ||
> +	     VIRTNET_FAIL_ON(vdev, VIRTIO_NET_F_DEVICE_STATS,
> +			     "VIRTIO_NET_F_CTRL_VQ") ||

[Severity: Low]
Would it make sense to split this into two patches, each with its own Fixes:
tag?

The two checks added to virtnet_validate_features() in
drivers/net/virtio_net.c have different stable ranges:

    Fixes: 3f93522ffab2 (July 2017) covers the CTRL_GUEST_OFFLOADS check
    Fixes: 941168f8b40e (April 2024) covers the DEVICE_STATS check

Stable trees that predate device stats, such as v6.6, have the first problem
but do not define VIRTIO_NET_F_DEVICE_STATS, so this line would not compile
there.

With a split, the CTRL_GUEST_OFFLOADS part could be backported on its own.

> +	     VIRTNET_FAIL_ON(vdev, VIRTIO_NET_F_CTRL_GUEST_OFFLOADS,
>  			     "VIRTIO_NET_F_CTRL_VQ"))) {

[Severity: High]
Can the guest offloads command still reach the BUG_ON() when the device
offers neither VIRTIO_NET_F_CTRL_GUEST_OFFLOADS nor VIRTIO_NET_F_CTRL_VQ?

This check in virtnet_validate_features() only looks at the
CTRL_GUEST_OFFLOADS bit, but virtnet_probe() in drivers/net/virtio_net.c
fills vi->guest_offloads without looking at either feature:

	fbit = virtio_offload_to_feature(guest_offloads[i]);
	if (virtio_has_feature(vi->vdev, fbit))
		set_bit(guest_offloads[i], &vi->guest_offloads);

virtnet_clear_guest_offloads() and virtnet_restore_guest_offloads() then send
the command whenever that mask is non-zero:

	if (!vi->guest_offloads)
		return 0;

	return virtnet_set_guest_offloads(vi, offloads);

virtnet_xdp_set() returns -EOPNOTSUPP when CTRL_GUEST_OFFLOADS is missing,
but only if one of TSO4, TSO6, ECN, UFO, CSUM, USO4 or USO6 is present. These
guest_offloads[] entries are not covered by that test:

	VIRTIO_NET_F_GUEST_HDRLEN,
	VIRTIO_NET_F_GUEST_UDP_TUNNEL_GSO_MAPPED,
	VIRTIO_NET_F_GUEST_UDP_TUNNEL_GSO_CSUM_MAPPED,

For example, take a device offering VIRTIO_F_VERSION_1 and
VIRTIO_NET_F_GUEST_HDRLEN, with none of the seven listed bits and neither
CTRL_GUEST_OFFLOADS nor CTRL_VQ. It passes validation, and the first XDP
program attach would go:

virtnet_xdp_set()
  virtnet_clear_guest_offloads()
    virtnet_set_guest_offloads()
      virtnet_send_command()
        virtnet_send_command_reply()
          BUG_ON(!virtio_has_feature(vi->vdev, VIRTIO_NET_F_CTRL_VQ));

Could the offload helpers be made conditional on CTRL_GUEST_OFFLOADS, or the
virtnet_xdp_set() test be extended to cover every entry in guest_offloads[]?

>  		return false;

[Severity: Medium]
Is failing probe intended for a device that offers
VIRTIO_NET_F_CTRL_GUEST_OFFLOADS without VIRTIO_NET_F_CTRL_VQ?

Before this patch, such a device could bind and pass traffic, provided it
offered no other feature tied to CTRL_VQ. The only use of the bit in
virtnet_probe() sends no control command:

	if (virtio_has_feature(vdev, VIRTIO_NET_F_CTRL_GUEST_OFFLOADS) &&
	    (vi->guest_offloads_capable & GUEST_OFFLOAD_GRO_HW_MASK))
		dev->hw_features |= NETIF_F_GRO_HW;

The BUG_ON() was only reached later, by an XDP attach or detach in
virtnet_xdp_set() or a GRO_HW change in virtnet_set_features().

With this check, virtnet_validate() returns -EINVAL and the guest has no
interface. VDUSE looks like an in-tree source of such feature sets, since
features_is_valid() in drivers/vdpa/vdpa_user/vduse_dev.c forbids CTRL_VQ for
net devices and does not filter the bits that depend on it.

DEVICE_STATS is different, because probe always sends
VIRTIO_NET_CTRL_STATS_QUERY and would have hit the BUG_ON() anyway.

virtnet_validate() already clears optional features it cannot use:

	if (virtio_has_feature(vdev, VIRTIO_NET_F_STANDBY) &&
	    !virtio_has_feature(vdev, VIRTIO_NET_F_MAC)) {
		...
		__virtio_clear_bit(vdev, VIRTIO_NET_F_STANDBY);
	}

Could CTRL_GUEST_OFFLOADS be cleared the same way, provided the
virtnet_xdp_set() test also covers every guest offload?

If rejection is intended, could the commit message describe and justify the
behaviour change, given the Cc: stable tag?

>  	}

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can a
device-supplied config value reach the same BUG_ON() through
virtnet_config_changed_work() in drivers/net/virtio_net.c?

When VIRTIO_NET_F_STATUS is negotiated, the work item acts on the status
field without checking for VIRTIO_NET_F_GUEST_ANNOUNCE or
VIRTIO_NET_F_CTRL_VQ:

	if (v & VIRTIO_NET_S_ANNOUNCE) {
		netdev_notify_peers(vi->dev);
		virtnet_ack_link_announce(vi);
	}

virtnet_ack_link_announce() then sends the command unconditionally:

	if (!virtnet_send_command(vi, VIRTIO_NET_CTRL_ANNOUNCE,
				  VIRTIO_NET_CTRL_ANNOUNCE_ACK, NULL))

If a device offers STATUS without CTRL_VQ and sets VIRTIO_NET_S_ANNOUNCE in
its config space, bringing the interface up looks sufficient to trigger it:

virtnet_open()
  virtio_config_driver_enable()
    virtnet_config_changed()
      schedules config_work

virtnet_config_changed_work()
  virtnet_ack_link_announce()
    virtnet_send_command()
      virtnet_send_command_reply()
        BUG_ON(!virtio_has_feature(vi->vdev, VIRTIO_NET_F_CTRL_VQ));

The existing GUEST_ANNOUNCE entry in virtnet_validate_features() does not
cover this, because the status bit is honoured even when GUEST_ANNOUNCE was
not offered.

Would it be worth sending the ack only when vi->has_cvq is set and
GUEST_ANNOUNCE was negotiated?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228065653.506891-1-17868388227%40163.com
