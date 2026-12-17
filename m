Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526459;
	b=GyUvcJJNz6ifPThwm31yKj6/TWFVvf5nliTDvztpfLrHB7qoMGiQexpsQt9g6em8Cv7B
	 5f29xJ24BsJpLYn8CGYpTtV7b3+Z7C5xyIsq2AZLMedehqwr/hPsjx4TLwLvaVtoSLvVW
	 09D1eiY0PhD3WE5KmSNZd90/ucjk6iTqnHDhurad601lw6J28RONZgzyF06t8szZzSeOV
	 BEUEKYUxbbXrDBWxrkNG0s3vY69Y1xj8qijO/L3hwarBez4XB9ibiT3uYRmM2Rw/bN7Go
	 u86msU5Q+mlD1+e+zzJmlet/a3xTgtiqzabKOqmNxHTZftwJDtbs7EGPNjF4Q4JyWqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526459;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gcESpCb9S1W6d6OizWKF077DMCSyX/GQYtwEUZ/AUME=;
	b=E2MzdD2+r5n2PjecJQ0SpH41gXul+9EdE3XsGldnEv4i2TvRMORUKWQtvRLwZpM48eDx
	 79LwX55fhCubJwrdJOmaLm/GifzvGK4/S+74h3kKPa2Dmr/4VcNxoCypQz2kiey9imMYl
	 rY2hyE0fra+Di2RPad3VnbkcHHO7pHAAhgGCRYDOJnxbe06FEp3ytmZEfTgqv229XOx4O
	 iLJM7uk1lfK4gj9uleU8G9U/qzWRdd879T3JiYnYuGo4tX+RIRO9ioaxAp96UPonaAu/U
	 rFgOyEV+Reet9QvW0D5ku9azNrOcmXhwRVA4fe74ftrA1LCFS/bkWn5y8j2VeUcT9jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C64160A2601
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:54:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C64160A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id D1392C935F; Fri, 18 Dec 2026 01:54:15 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>,
	netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S . Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chris Arges <carges@cloudflare.com>,
	Paulos Yibelo <habte.yibelo@gmail.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>,
	Jay Vosburgh <jv@jvosburgh.net>,
	virtualization@lists.linux.dev,
	linux-um@lists.infradead.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH RFC net v14 12/15] virtio_net: check inner_nh_offset against the tunnel header
Date: Fri, 18 Dec 2026 01:54:12 +0900
Message-ID: <20261217165415.20980-13-zakinko@snowrabbit.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217165415.20980-1-zakinko@snowrabbit.org>
References: <20261217165415.20980-1-zakinko@snowrabbit.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

For a UDP tunnel GSO packet the inner network header is where the
sender says it is.  The inner packet can carry bytes that parse as a
valid IP header at that offset while the real inner header, and so the
real inner transport header, lies elsewhere: the checksum validation
then matches csum_start against a header the device will not use, and
segmentation goes by it.

The UDP port does not say what the tunnel is.  The header behind the
UDP header does, and it says where the inner packet starts: VXLAN with
the GBP and GPE extensions, GENEVE with its options, an IP header for
bareudp.  No such header reads as another one.  Drop a GSO packet whose
inner_nh_offset is not where the header puts it.  That includes a
tunnel inside the tunnel: __skb_udp_tunnel_segment() leaves the lengths
of the unsegmented packet in the headers in between.

A header that is not followed (AMT, MPLS over UDP, what a BPF program
builds with bpf_skb_adjust_room()) gets a GSO packet through when the
offsets agree with the frame: an IP header at inner_nh_offset whose
length is within the frame, csum_start at the transport header behind
it, a UDP length the frame can hold.  A packet too small to segment has
its checksum completed instead of being dropped.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 include/linux/virtio_net.h | 279 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 274 insertions(+), 5 deletions(-)

diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
index 485caa7ddd0d..c51cd49f36ad 100644
--- a/include/linux/virtio_net.h
+++ b/include/linux/virtio_net.h
@@ -15,7 +15,9 @@
 #include <net/nsh.h>
 #include <net/tcp.h>
 #include <net/tun_proto.h>
+#include <net/geneve.h>
 #include <net/udp.h>
+#include <net/vxlan.h>
 #include <uapi/linux/tcp.h>
 #include <uapi/linux/virtio_net.h>
 
@@ -316,6 +318,141 @@ virtio_net_csum_partial_ok_at_offset(struct sk_buff *skb, u8 hdr_gso_type,
 	}
 }
 
+/* Skip an inner Ethernet header and its VLAN tags at *@off. */
+static inline bool virtio_net_skip_teb(struct sk_buff *skb, unsigned int *off,
+				       __be16 *proto)
+{
+	int depth;
+
+	if (!pskb_may_pull(skb, *off + ETH_HLEN))
+		return false;
+	*proto = ((const struct ethhdr *)(skb->data + *off))->h_proto;
+	*off += ETH_HLEN;
+	for (depth = 0; eth_type_vlan(*proto); depth++) {
+		const struct vlan_hdr *vh;
+
+		if (depth == VLAN_MAX_DEPTH ||
+		    !pskb_may_pull(skb, *off + VLAN_HLEN))
+			return false;
+		vh = (const void *)(skb->data + *off);
+		*proto = vh->h_vlan_encapsulated_proto;
+		*off += VLAN_HLEN;
+	}
+	return true;
+}
+
+/* Where does the VXLAN header at *@off put the inner network header?
+ *
+ * RFC 7348 5: the I flag, the other bits reserved.  The two extensions
+ * that leave the inner packet where the header itself says are followed
+ * too, as laid out in <net/vxlan.h>: GBP (the G flag; an inner Ethernet
+ * frame as before) and GPE (the P flag and a next protocol of IPv4, IPv6
+ * or Ethernet, version 0 and no OAM, as vxlan_parse_gpe_proto() takes).
+ * Remote checksum offload is not: it has a GSO type of its own, which
+ * the virtio header cannot carry.
+ */
+static inline bool virtio_net_vxlan_inner(struct sk_buff *skb,
+					  unsigned int *off, __be16 *proto)
+{
+	const struct vxlanhdr_gpe *gpe;
+	const struct vxlanhdr *vxh;
+	__be32 flags;
+
+	if (!pskb_may_pull(skb, *off + sizeof(*vxh)))
+		return false;
+	vxh = (const void *)(skb->data + *off);
+	flags = vxh->vx_flags;
+	if (vxh->vx_vni & ~VXLAN_VNI_MASK)
+		return false;
+
+	if (flags == VXLAN_HF_VNI) {
+		*proto = htons(ETH_P_TEB);
+	} else if (flags & VXLAN_HF_GBP &&
+		   (flags & ~(VXLAN_HF_GBP | cpu_to_be32(VXLAN_GBP_MASK))) ==
+		   VXLAN_HF_VNI) {
+		*proto = htons(ETH_P_TEB);
+	} else if ((flags & ~cpu_to_be32(0xff)) ==
+		   (VXLAN_HF_VNI | VXLAN_HF_NP)) {
+		/* The low byte is the next protocol. */
+		gpe = (const void *)vxh;
+		*proto = tun_p_to_eth_p(gpe->next_protocol);
+		if (*proto != htons(ETH_P_IP) && *proto != htons(ETH_P_IPV6) &&
+		    *proto != htons(ETH_P_TEB))
+			return false;
+	} else {
+		return false;
+	}
+
+	*off += sizeof(*vxh);
+	return true;
+}
+
+/* Where does the GENEVE header at *@off put the inner network header?
+ * RFC 8926 3.4: version 0; opt_len counts 4-byte words.  An OAM packet
+ * is not a data packet, as for geneve_gro_receive().
+ */
+static inline bool virtio_net_geneve_inner(struct sk_buff *skb,
+					   unsigned int *off, __be16 *proto)
+{
+	const struct genevehdr *gnvh;
+
+	if (!pskb_may_pull(skb, *off + sizeof(*gnvh)))
+		return false;
+	gnvh = (const void *)(skb->data + *off);
+	if (gnvh->ver != 0 || gnvh->oam)
+		return false;
+	*off += sizeof(*gnvh) + gnvh->opt_len * 4;
+	*proto = gnvh->proto_type;
+	return true;
+}
+
+/* Where does the tunnel header behind the UDP header at @th put the
+ * inner network header of a packet the sender says is a UDP tunnel (a
+ * tunnel GSO type in the virtio header)?  The port does not say what
+ * the tunnel is, the header does.  Followed are VXLAN with the
+ * extensions above, GENEVE, and bareudp, which puts the IP header right
+ * behind the UDP header.
+ *
+ * Others in the tree hand a device SKB_GSO_UDP_TUNNEL too and are not
+ * followed: AMT, with a 2-byte header of its own, and whatever a BPF
+ * program builds with bpf_skb_adjust_room().  FOU and GUE come with a
+ * second tunnel GSO type, which the virtio header cannot carry.
+ *
+ * No header reads two ways.  The first byte of an IP header has the
+ * version, 4 or 6, in its high nibble; a GENEVE header has 0 in its two
+ * high bits; of the VXLAN headers only the one with GBP has the high
+ * bit set, and that is GENEVE version 2.  A plain or GPE VXLAN header
+ * has 0 or a next protocol below 256 where GENEVE has its protocol
+ * type, and no Ethertype that is followed below is that small.  So
+ * what is found here is where any of these tunnels would find the
+ * inner packet, or the receiver does not take the packet for its own.
+ */
+static inline bool virtio_net_udp_tnl_hdr_inner(struct sk_buff *skb,
+						unsigned int th,
+						unsigned int *off,
+						__be16 *proto)
+{
+	*off = th + sizeof(struct udphdr);
+	if (!pskb_may_pull(skb, *off + 1))
+		return false;
+
+	switch (skb->data[*off] >> 4) {
+	case 4:
+		*proto = htons(ETH_P_IP);
+		return true;
+	case 6:
+		*proto = htons(ETH_P_IPV6);
+		return true;
+	}
+
+	if (!virtio_net_vxlan_inner(skb, off, proto) &&
+	    !virtio_net_geneve_inner(skb, off, proto))
+		return false;
+	if (*proto == htons(ETH_P_TEB))
+		return virtio_net_skip_teb(skb, off, proto);
+	return *proto == htons(ETH_P_IP) || *proto == htons(ETH_P_IPV6);
+}
+
 static inline bool
 virtio_net_csum_partial_ok(struct sk_buff *skb, bool has_eth,
 			   u8 hdr_gso_type)
@@ -744,6 +881,121 @@ virtio_net_ip6_final_dst(struct sk_buff *skb, unsigned int nhoff,
 			     dst, sizeof(*dst));
 }
 
+/* Is the IP header that one nibble announced at @off, right behind the
+ * UDP header at @th, one in full?  For IPv4 the header checksum is right
+ * (RFC 791 3.1).  IPv6 has none: the packet ends where the datagram
+ * does (RFC 8200 3, Payload Length).
+ */
+static inline bool virtio_net_ip_hdr_whole(struct sk_buff *skb, unsigned int th,
+					   unsigned int off, __be16 proto)
+{
+	const struct ipv6hdr *ip6h;
+	const struct udphdr *uh;
+	const struct iphdr *iph;
+	unsigned int thoff;
+
+	if (proto == htons(ETH_P_IP)) {
+		iph = virtio_net_ip4_parse(skb, off, &thoff);
+		return iph && !ip_fast_csum(iph, iph->ihl);
+	}
+
+	if (!pskb_may_pull(skb, off + sizeof(*ip6h)))
+		return false;
+	ip6h = (const void *)(skb->data + off);
+	uh = (const void *)(skb->data + th);
+	/* 16 bits: the length of a GSO packet wraps, see
+	 * __skb_udp_tunnel_segment().
+	 */
+	return (u16)(ntohs(ip6h->payload_len) + sizeof(*ip6h) + sizeof(*uh)) ==
+	       ntohs(uh->len);
+}
+
+/* Is the inner network header where the tunnel header puts it?
+ * inner_nh_offset is a sender claim; an inner packet can carry
+ * something that parses as a valid L3 header at the claimed offset
+ * while the real one, and so the real transport header, is elsewhere.
+ * The real offset follows from the tunnel header, see
+ * virtio_net_udp_tnl_hdr_inner().
+ *
+ * Returns 1 if it is, 0 if the header is not one that is followed, and
+ * -EINVAL if the header puts the inner packet somewhere else.
+ *
+ * That includes a tunnel in the tunnel with inner_nh_offset at the
+ * innermost network header.  __skb_udp_tunnel_segment() takes everything
+ * from the outer UDP header to there for one tunnel header, copies it in
+ * front of every segment and sets the length in the outer UDP header
+ * alone.  The IP and UDP headers of the tunnel in between keep the
+ * lengths of the unsegmented packet, and no receiver takes such a
+ * segment.
+ */
+static inline int
+virtio_net_tnl_inner_nh_check(struct sk_buff *skb, unsigned int outer_th,
+			      unsigned int inner_nh, __be16 inner_proto)
+{
+	unsigned int off;
+	__be16 proto;
+
+	if (!virtio_net_udp_tnl_hdr_inner(skb, outer_th, &off, &proto))
+		return 0;
+	if (off == inner_nh && proto == inner_proto)
+		return 1;
+	/* One nibble is all that said "an IP header right behind the UDP
+	 * header", and other headers start with it: an MPLS label from
+	 * 0x40000 on, a GENEVE header of a version to come.
+	 */
+	if (off == outer_th + sizeof(struct udphdr) &&
+	    !virtio_net_ip_hdr_whole(skb, outer_th, off, proto))
+		return 0;
+	return -EINVAL;
+}
+
+/* A GSO packet in a UDP tunnel whose header is not followed: AMT, MPLS
+ * over UDP, what a BPF program builds with bpf_skb_adjust_room(), a
+ * header that is not in the tree.  Where its inner packet starts is the
+ * sender's word alone, so ask only that the word is not at odds with
+ * the frame: the length in the UDP header (RFC 768) is one a datagram
+ * in this frame can have, and the IP header at inner_nh_offset says no
+ * more than the frame holds (the Total Length of RFC 791 3.1, the
+ * Payload Length of RFC 8200 3, which is 0 with a jumbo payload), as
+ * ip_rcv_core() and ip6_rcv_core() ask of a packet they receive.  The
+ * caller checks that csum_start is at the transport header behind that
+ * IP header.
+ *
+ * The UDP length of a GSO packet wraps when the tunnel headers take the
+ * datagram past 64K, see __skb_udp_tunnel_segment(): there is nothing
+ * to hold it against then.  The segments get lengths of their own.
+ */
+static inline bool
+virtio_net_tnl_unknown_ok(struct sk_buff *skb, unsigned int outer_th,
+			  unsigned int inner_nh, __be16 inner_proto)
+{
+	const struct ipv6hdr *ip6h;
+	const struct udphdr *uh;
+	const struct iphdr *iph;
+	unsigned int left, len;
+
+	if (!pskb_may_pull(skb, inner_nh +
+			   virtio_l3min(inner_proto == htons(ETH_P_IPV6))))
+		return false;
+
+	uh = (const void *)(skb->data + outer_th);
+	len = ntohs(uh->len);
+	left = skb->len - outer_th;
+	if (left <= U16_MAX && (len < sizeof(*uh) || len > left))
+		return false;
+
+	left = skb->len - inner_nh;
+	if (inner_proto == htons(ETH_P_IP)) {
+		iph = (const void *)(skb->data + inner_nh);
+		len = ntohs(iph->tot_len);
+		return len >= iph->ihl * 4 && len <= left;
+	}
+
+	ip6h = (const void *)(skb->data + inner_nh);
+	len = ntohs(ip6h->payload_len);
+	return !len || len + sizeof(*ip6h) <= left;
+}
+
 /* Fill in the outer UDP checksum of a tunnel packet that is not GSO.
  * While the inner checksum is still CHECKSUM_PARTIAL this is local
  * checksum offload, as udp_set_csum() does for udp_tunnel_xmit_skb(),
@@ -915,11 +1167,28 @@ virtio_net_hdr_tnl_to_skb(struct sk_buff *skb,
 
 	inner_proto = inner_isv6 ? htons(ETH_P_IPV6) : htons(ETH_P_IP);
 
-	/* NEEDS_CSUM is set, so this is CHECKSUM_PARTIAL. */
-	if (unlikely(!virtio_net_hdr_validate_disabled(skb) &&
-		     !virtio_net_csum_partial_ok_at_offset(skb, gso_inner_type,
-							   inner_nh,
-							   inner_proto))) {
+	/* NEEDS_CSUM is set, so this is CHECKSUM_PARTIAL.  A header that is
+	 * not followed gets a GSO packet through if the offsets agree with
+	 * the frame, as it did before the header was looked at: there is no
+	 * telling such a tunnel from a false claim.  A packet that is not
+	 * GSO has its checksum completed instead.
+	 */
+	if (likely(!virtio_net_hdr_validate_disabled(skb))) {
+		ret = virtio_net_tnl_inner_nh_check(skb, outer_th, inner_nh,
+						    inner_proto);
+		if (!ret && skb_is_gso(skb) &&
+		    virtio_net_tnl_unknown_ok(skb, outer_th, inner_nh,
+					      inner_proto))
+			ret = 1;
+		if (ret > 0 &&
+		    !virtio_net_csum_partial_ok_at_offset(skb, gso_inner_type,
+							  inner_nh,
+							  inner_proto))
+			ret = 0;
+	} else {
+		ret = 1;
+	}
+	if (unlikely(ret <= 0)) {
 		/* __virtio_net_hdr_to_skb set the transport header to
 		 * csum_start: unset it, as virtio_net_hdr_to_skb_checked()
 		 * does.
-- 
2.54.0 (Apple Git-157)

