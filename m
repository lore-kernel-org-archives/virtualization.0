Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810964;
	b=g+WNTIRVPM9vMKJT3jz+J4yM1nOuOw2O0lexxMBYEJfCkvVTCFw6eovTsi31UhzOr0oL
	 8ZJxKW4r8hNKBG3iRK7STMzjDcSzXyDgBHZft/9WZoTPWcJxQF5wOtbBRTIbxh/QYt/iD
	 67LrzXVBps6oJ3dkPpFa3S7/j4iT5URgzsqGFS0/OMuxxuO3Djd/XfaKcrTchyquWZNB6
	 2NxNbOQWA1gQ8sIRdai5bWXsZt8SiqRxNY35pUQvXGPPvf6pC/Rg+6Bb5pbA/Bd6W16r9
	 YtL/u4Nb1rbMUS17i3vZB80lahgAiMV5YM+OjqzEIB9N2XhpOSKb2hIVntOl/8iiYZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810964;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=22+ooJ6YQP/z3PBz6a6UvFSjkfMMd05aPoblIC/6lD8=;
	b=X9vP4VTtoL35DVKC5M9H71ZnCwUelaPh1iAG/WOScPe2ixYfTwEGDxxuVCqmv5H5GxGA
	 T6mxtQUaUujUF/5ZSbzWGJx2AYhO0liZzDPO0F+dVDy6PguJaBkH+xOmHqAeTNcGMt0kg
	 SFNB/yVwylyCd7H+YdwWptzBA9mblB/vOrUpMJiNPlCaUeO8OaEhav/igRgiYCFTINyJR
	 kgOEMlNmOca0L41DLHzSVH9ZbAh6I+GiZ8ahQoncy5eCLbjHvPXjXBs6WABZm0SiDzLY/
	 8/8iXbosy0JjoBWwUYWq0SF8dmjsIKrO6R9KSbyZETzwYoksXl8hwI0PJryMiSIWzZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 690BF606A31D;
	Wed,  9 Dec 2026 10:09:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 690BF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id A2C1CC92FC; Wed,  9 Dec 2026 19:09:16 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: sashiko-reviews@lists.linux.dev
Cc: virtualization@lists.linux.dev,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Eugenio Pérez <eperezma@redhat.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH RFC net v12 0/7] more virtio-net csum hardening
Date: Wed, 09 Dec 2026 19:09:05 +0900
Message-ID: <20261209.rfcv12-reply-sashiko.zakinko@snowrabbit.org>
In-Reply-To: <sashiko-outbox-257200@kernel.org>
References: <20261207.rfcv12.87594.0.zakinko@snowrabbit.org>
	<sashiko-outbox-257200@kernel.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Thanks. I went through these on net 6902a2bb708c, with v12 and with what
will be v13, in an arm64 VM.

Patch 7

NSH in front of the outer IP header of a UDP tunnel GSO packet is
accepted by v12: virtio_net_l3_start() skips it for the tunnel checks
too. In the VM the packet was dropped somewhere on the way out and I did
not see skb_under_panic, so I could not confirm the double push, but the
stack has no business accepting it. v13 skips NSH in
virtio_net_csum_partial_ok() only, and the write fails with EINVAL.

Patch 1

The double free in vector_legacy_rx() is real; it was there before, and
patch 1 is what makes it reachable. v13 drops the second
dev_kfree_skb_irq(). I read this one; I did not run um.

rx_csum_sw is a per-CPU counter in v13, summed in
tun_get_ethtool_stats(), the way dev->core_stats counts drops.

Patch 4

The two bytes are real: hdr_len and the pull in
__virtio_net_hdr_to_skb() both stop at the checksum field. v13 compares
skb->len instead of pulling.

The transport header: v13 unsets it when validation fails, instead of
putting back the old value. For a fresh skb that is the same thing.

bond or team over an IFF_TUN device, and ppp or teql with SOCK_RAW, are
real as far as I can read; I did not set either up. v13 requires
hard_header_len >= ETH_HLEN for has_eth, and without header_ops
validates only when the network header is at offset 0. Otherwise the
checksum is completed as before.

For team changing its type under a sender, v13 has a new patch.
team_setup_by_port() writes the fields with WRITE_ONCE(), and
team_dev_type_check_change() calls synchronize_net() after the change,
before the port is enabled. af_packet holds the RCU read lock from
validation until the frame is queued, so no sender that saw the old type
transmits through the new port. A bond closes the device across the
change, which waits already. I could not hit the race itself. I changed
the type of a team 100 times, alternating a GRE and a dummy port, while
sending frames with a virtio net header through it, and saw no failures
and no warnings.

The VLAN one cannot happen: PACKET_VNET_HDR is refused with EINVAL on
anything but SOCK_RAW, and only SOCK_DGRAM goes through
dev_hard_header(). I found that when the test failed at setsockopt.

Patch 5

Both Medium ones are real. v13 returns 1 when
virtio_net_tnl_set_outer_csum() had to complete the inner checksum, and
clears skb->encapsulation then.

Two Routing headers with segments left: v12 let the packet through, and
v13 drops it. RFC 8200 4.1 allows a Routing header once at most. A first
header with no segments left is skipped, and the checksum then comes out
right.

virtio_net_tnl_offsets_ok() now hands the outer network header it found
to virtio_net_tnl_set_outer_csum(), which no longer walks the outer
headers again.

Patch 6

This one is real. With v12, root in a user namespace opened the sysctl
for writing and passed the fd to root in the initial user namespace,
whose write turned validation off for that network namespace. In v13 it
is read-only in a network namespace owned by another user namespace, and
the open fails.

virtio_net_hdr_validate_disabled() is now checked once, at
virtio_net_hdr_to_skb_checked() and virtio_net_hdr_tnl_to_skb(); the
helpers below them no longer check it.

Showta
