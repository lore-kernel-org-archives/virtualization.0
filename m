Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665853;
	b=nwR1IDb3cZbMw7/9gxBO7RQlhn/icQxXO5afup+NbBMbOrgyqLT9TtsE8uisLEbNvlGv
	 C4SBk7VJ2DURqtTo5Ae/ARVHs9DUd0b+oE4Qr7w5xLxiCRyrFzHRwOrScvzegXwNiqMSI
	 MXmc/eJ+xP5Geh9RI75R9xoRsXnpyjmDoJLKZXXsKuzf1VYsmz0EFj+DDqdy9S8Tcc+SL
	 H40TOSdud12BSeVQCcDj30dzLX++k3pFnYQiwuz4KPjgv4jfZ4PxFjON41nOa988mt8Jb
	 dHF/WM6fzFgztcgbdsICNNQH64V2T8VSiAb+94gJGbenlOQrCjj4VYw9cY012Xc/V6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665853;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3VWQs08KWleE0Am7m19NkdbR33V0YfqtK37y/9a0C+c=;
	b=VRiwKBAWrw7/KZzL3rsEw40b4/3J1MXKuWrmWhVjiB6pmpd1jJhesUixmKhKX0nS3MAk
	 bimKKZKWqej98W9/dCu2SgCSbGKO1mGrLL2zLkmeQ341CPSYBJ3NE0FT7dnDaI709JQLl
	 8kthbA5MgkM3TAc8Lgp8Wm+9lxGpoOI7/WiahCKMoVAwM2mUC6OFtKlFdOkGbm7haUkqZ
	 c16Jnpc7dIZyg7uhmOTolP+0vW/t6RPyv/1P5rVstS9sEPa9xJ2DYMafoaBgumNMjIBx4
	 cI9cmLObCFSwgaEGYQldNPCx8/zplOQxWAX/0faMDYLm7pKiHfqfS6wTDw/kYZBAIGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8FFD2606A32F;
	Mon,  7 Dec 2026 17:50:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FFD2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 64E37C92F3; Tue,  8 Dec 2026 02:50:45 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: sashiko-reviews@lists.linux.dev
Cc: virtualization@lists.linux.dev,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Eugenio Pérez <eperezma@redhat.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH RFC net v11 0/6] more virtio-net csum hardening
Date: Tue, 08 Dec 2026 02:44:57 +0900
Message-ID: <20261208.rfcv11-reply-sashiko.zakinko@snowrabbit.org>
In-Reply-To: <sashiko-outbox-251044@kernel.org>
References: <20261204.rfcv11.99731.0.zakinko@snowrabbit.org>
	<sashiko-outbox-251044@kernel.org>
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

Thanks. I went through these on today's net (6902a2bb708c), with v11
rebased on it and with what will be v12.

Patch 4

The link failure with CONFIG_PACKET=m is real; I had only built with
PACKET=y. v12 compares header_ops->parse_protocol with
eth_header_parse_protocol(), which is exported, and af_packet.ko builds.

skb->protocol after a failed validation is real too, and my reply on
v10 was wrong to say I saw no difference: I had not tried a packet info
header with proto 0. On an IFF_TUN device such a frame, with a
csum_offset that does not match, went on with skb->protocol ETH_P_IP,
and 0 without the series. v12 puts the protocol back when validation
fails.

nsh_gso.sh passes on the base and sends nothing with the series. v12
has a new patch that skips NSH headers the way nsh_gso_segment() does,
and the five cases pass with it.

The ipgre one is real. On an NBMA ipgre device the GRE protocol comes
from skb->protocol, but the protocol of the outer IP header is taken
from the template the sender wrote. With IPPROTO_UDP there, a frame
whose inner packet validated left as a UDP packet, still
CHECKSUM_PARTIAL. So did a frame under 64 bytes whose template read as
a 24-byte IPv4 header carrying UDP. v12 does what you suggest: on a
device with a link layer header that is not Ethernet, AF_PACKET does
not validate, the checksum is completed and GSO is dropped.

The helpers in netdevice.h read dev->header_ops the same way, but
reading it once costs nothing, so v12 does, and dev->type too.

The stale transport header is the one from v10, and what I measured
then still holds. I did not change the pskb_may_pull() calls or where
rx_csum_sw sits; both are Michael's, and neither changes what happens
to a packet.

Patch 2

On today's net the condition is msg_len > vp->rx_header_size
(7ea2308ccebc), and as far as I can see a slot without an skb only has
the rx_header_size bytes of header to receive into, so pskb_trim() is
not reached with a NULL skb.

Patch 5

The odd offset is real. With one or three bytes between the VXLAN
header and the inner Ethernet header the outer checksum came out wrong.
v12 completes the inner checksum in that case and sums the datagram in
full.

The routing header is real as well: with a type 2 or a segment routing
header that has segments left, the outer checksum came out wrong. v12
takes the final destination from those two; a packet with another
routing type is dropped.

For uh->len and padding, v12 checks the length on both paths, and
uses local checksum offload only when the datagram ends where the frame
ends. With non-zero padding the outer checksum came out wrong, and is
right now; the inner one is wrong either way, as the device sums the
padding into it.

I left the second walk of the outer headers; it is not a bug, as you
say.

Patch 6

v12 reads the netns under rcu_read_lock() with dev_net_rcu(). I did not
try to trigger this one.

Showta
