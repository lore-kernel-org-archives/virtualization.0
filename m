Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851689;
	b=O4QbZgHVXr17XzhfALVSxbR7QZOCmwD50DmXZ6I887Ghy4QlhRetGmBTI0BLDaAthKLO
	 00skg5HugYVUREM3Ldk7EV+Z4eivvrHhZo3MEcHP4RxH0BXBt7mJB8kIK9Po0a+huvtl+
	 smL3AmmRbrCWX5LBUluvpaxPfv5wBhF6dv2b4cMZxR9lPhu4aae+EhjqbsULU2kuf7ZzK
	 DjJqYN3MKISeU6fHj0g6WjMGTRbm1bCnyT+ZmlACj8WZ7rjoFhgwyrcmq5iub+zOHiPtd
	 zPrPZXnLUwd4TVolVRvMb9Vj6gI8qCMjD63ob5mC44ysFLNhflx84k3PbKhklT62xYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851689;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=G55f6z7k27Mjy6PpmYGqowy6a0kAgBKHH+v9qkRxVxg=;
	b=UAPdCXnY0EgGEa5fAFeSazB0y/Mgo8r6gI7aV5twntms4xP5WQbYI8ZexhvZZaZiNX7m
	 Puy4H75ksC9RJuZoWGOBRzQ9R/I7W1py/S/qjb9nhZRlFAtMFOrwYpDObqvTFKTs8QG7m
	 0eiDZ3DQmz8pcGuN19y8fZAmL2O/wVZEy/d22UYRhy1gG6+wbolouZYI3dpfeRLuQlpuA
	 sT+wp1LYo8WOiEz87l8bQBjXVuBWvTWn0uiROen0cx+LGeGzk441m53hCu9nr4mK+vSGc
	 ru84AJJruQhpGgnm46YpIEAk6HDbu8tjvWPJCDrP4x6eQ+8xPfxQgaJtFybBMRhIghA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=rK3DKAUW;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 378F9606A31A;
	Mon, 21 Dec 2026 11:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 378F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=rK3DKAUW
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id D4E72C9357; Mon, 21 Dec 2026 20:14:46 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1797851686;
	bh=G55f6z7k27Mjy6PpmYGqowy6a0kAgBKHH+v9qkRxVxg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=rK3DKAUWPyWC7b+SbAnWlH488HT/OrTNkTw+PcGSc81A+GhUydAq9iNibNsKP6hB3
	 iL0UyM6y3kNSysT4eJfsmDQPuI0LLWQ1xBeENvgdCceqmVS5f47va7mgtZ2aPZaG8w
	 WYmmzLPTt4uDnCn5tLzQ1Xu9rdLCoaLQIFm1erPnmOE4yKzyLXZizQEglMcTr3H143
	 +NCdWuiiCLBKkAv2MpSOL+RU5SkboeueOZSJeQOqGBEUgLvmb9YlI0OW8ZBPMPou0L
	 2j3v39y57FVjVN93pukMQvcIHzlPxYdaEEOJ+AOJXPSxZw2R0xE06PRikhNcu+3K+q
	 jtxNZ0xF4h9Fw==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: sashiko-reviews@lists.linux.dev
Cc: virtualization@lists.linux.dev,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Eugenio Pérez <eperezma@redhat.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH RFC net v13 05/10] team: wait for senders when the device type changes
Date: Mon, 21 Dec 2026 20:14:20 +0900
Message-ID: <20261221.rfcv13-reply-05.zakinko@snowrabbit.org>
In-Reply-To: <sashiko-outbox-260779@kernel.org>
References: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
	<20261209.rfcv13.71530.5.zakinko@snowrabbit.org>
	<sashiko-outbox-260779@kernel.org>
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

On Thu, 10 Dec 2026 10:19:22 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Doesn't netdev_compute_master_upper_features() overwrite dev->hard_header_len
> right after this?

Thanks. It does, and that is why the check for a bond or team over a
retyped IFF_TUN device in patch 4 did nothing; the measurements are in
my reply there. For the plain store I ran a sender against a team
under KCSAN while its port was added and removed 794 times, and got no
report for it with the KCSAN defaults.

> [Severity: High]
> Can team_dev_type_check_change() skip both team_setup_by_port() and
> synchronize_net() when a port has the same dev->type but different framing?

Yes. I gave a team a point-to-point GRE port, removed it and added an
NBMA GRE port. The team keeps header_ops NULL and gets a
hard_header_len of 24, so a frame shorter than 64 bytes has its network
header at offset 0 and is validated as L3 from there. A frame that is
one IPv4/UDP packet with an IHL of 6 and csum_start 24 went out on the
underlay still CHECKSUM_PARTIAL. ipgre takes the first 24 bytes for the
outer header, so what left had IP protocol 17 in the outer header and
csum_start at the first byte behind the GRE header. On a team that only
ever had the NBMA port the checksum of the same frame is completed.

I did not change team_dev_type_check_change() for this. With the change
to patch 4 for teql, a device without header_ops is validated only if
its hard_header_len is 0, and the checksum of that frame is completed.

> [Severity: High]
> Does bonding actually close the device and wait for senders across both of
> its type-change paths?

No, the comment was right about one of the two only, and not entirely
about that one. bond_ether_setup() does not close the device, and after
the dev_close() in bond_setup_by_slave() a sender that had slept can
still pick up the old type. I could reach both with delays injected
and neither without; the numbers are in my reply on patch 4. For v14
bond_enslave() flushes the senders after the type change, as team
does, before the slave is attached.

> [Severity: High]
> Is synchronize_net() enough to drain frames validated under the old type
> when a queuing qdisc is attached to the team device?

Not when the carrier was forced on, as you say; by default the qdisc is
reset when the last port leaves. Also in my reply on patch 4. For v14
the qdiscs of the team and of the devices stacked on it are reset
after the wait, and the senders are waited for once more.

> [Severity: Medium]
> Is team the only driver that mutates these fields on a live device?

No, bond_ether_setup() does as well; see above.

> [Severity: Medium]
> Can a stale hard_header_len read before rcu_read_lock() desynchronize
> packet_vnet_hdr_to_skb() from TX GSO and NIC offloads?

The stale value is the window from patch 4, which I could only reach
with a sleep added to it. In that state, with the Ethernet port left to
segment in software, I sent TCP GSO frames and UFO frames. For both,
23 of 40 sends returned ENOMEM and were counted in tx_dropped of the
team, about the share that had the network header at offset 0 in the
run without GSO; the other 17 left as three well-formed pieces each. I
saw no malformed frame on the wire, so the corruption with UFO I could
not reproduce.

With hard_header_len read once for layout and validation those frames
are no longer validated as Ethernet: the GSO ones are refused with
EINVAL at the send, and the others have their checksum completed.

Showta
