Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526459;
	b=nr/Pj9qoov4yVY4t4rzA6nw24+Cm+ZUDXovOWIi5LqYjgh2QjdKNrudamPeSe9P9Nal+
	 Xx1lBNiHVLDG9qtmlJM5PE8DAxb0tfVda5j9uBMa/FqvHWNxaHUQRrtTVpd38WAIcYypt
	 ivaazqI3rrf3Ht55LRLRHHTE3q37Bj1d2FniMw8t4f02rPpgYzjEJ2NEga4SWEcj+flNo
	 YBy7RwtB04thumo8f7LVmSxAi7VU5qbkO+QNTK+nzsAZH2vJl7L9fjVxHsLdPbTGvvHOC
	 /trWso7esqI2Cw897ridsv9tzr5JPGXcMAimyc6TjBnwp+E9IsxFpt0MtS/E42BEoCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526459;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kSYwYnzS66U36m61jtpIal/i8VuA5McGRCtORbb0kSw=;
	b=eq46veULj/UoRYz0yPIjmaNC1PRFAPc8GxlIbLTsjWxlzL0Us9+raB6p8p+EfR4q3tIl
	 r8gLbLudInNqT6tzPwnVP9GSU9pqJQXf0ywFjEWo0+E7nDXE8daFL7AAoZp+qLHXgY1Fl
	 MbCgz/a0ax/mMYI+sghxCm0hTTzIgseSRXXNRPRt2rqFzE3OxnkG0IWa+pLs72/eHuQIo
	 RmJwCOnG5NQIe+9Ha0msth32RAbDCWOi+6T85oeE7msMwrzarUWDs5OsNuTRUUcisVJ0P
	 X2hDqBz3oF0dkqgVrcKX+Sc1H783JhJtYQ2XSHtK7IQT8OQIKCByDrFsJkoVMU+e2sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A95B660A2606
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:54:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A95B660A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id E2F83C9019; Fri, 18 Dec 2026 01:54:15 +0900 (JST)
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
Subject: [PATCH RFC net v14 13/15] virtio_net: accept the inner checksum of plain encapsulated packets
Date: Fri, 18 Dec 2026 01:54:13 +0900
Message-ID: <20261217165415.20980-14-zakinko@snowrabbit.org>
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

A guest whose virtio_net has NETIF_F_HW_CSUM but no UDP tunnel offload
still sends IPIP, GRE and VXLAN or GENEVE packets with the inner TCP or
UDP checksum partial: no tunnel GSO type, and csum_start at the inner
transport header.  Only the outer transport header was matched, so
these well-formed packets had their checksum completed at ingress, a
full checksum per packet for an overlay network in the guest.

For packets that are not GSO, look inside when csum_start is behind the
outer transport header.  The inner network header is worked out from
the IPIP, GRE or UDP tunnel header in the packet, the last only on the
IANA ports of VXLAN and GENEVE and only behind a plain header: with the
next protocol bit of VXLAN-GPE the inner packet can start 14 bytes
earlier.  The checksum field must lie within the UDP datagram.

Look inside the inner packet once more.  GRO at a router merges a
tunnel in a GENEVE tunnel with the GRO hint only while the inner
checksum is partial, and two encapsulations is as deep as the stack
goes itself.  The outer headers are walked once for all of this.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 include/linux/virtio_net.h | 206 ++++++++++++++++++++++++++++++++-----
 1 file changed, 180 insertions(+), 26 deletions(-)

diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
index c51cd49f36ad..9b899f668af6 100644
--- a/include/linux/virtio_net.h
+++ b/include/linux/virtio_net.h
@@ -2,6 +2,7 @@
 #ifndef _LINUX_VIRTIO_NET_H
 #define _LINUX_VIRTIO_NET_H
 
+#include <linux/if_tunnel.h>
 #include <linux/if_vlan.h>
 #include <linux/ip.h>
 #include <linux/ipv6.h>
@@ -270,17 +271,13 @@ virtio_net_l4_start(struct sk_buff *skb, unsigned int nhoff, __be16 proto,
 	return false;
 }
 
-/* Does checksum metadata match a known TCP or UDP header? */
+/* Does checksum metadata match the TCP or UDP header that
+ * virtio_net_l4_start() found at @thoff?
+ */
 static inline bool
-virtio_net_csum_partial_ok_at_offset(struct sk_buff *skb, u8 hdr_gso_type,
-				     unsigned int nhoff, __be16 proto)
+virtio_net_csum_partial_ok_l4(struct sk_buff *skb, u8 hdr_gso_type,
+			      __be16 proto, unsigned int thoff, int ip_proto)
 {
-	unsigned int thoff;
-	int ip_proto;
-
-	if (!virtio_net_l4_start(skb, nhoff, proto, &thoff, &ip_proto))
-		return false;
-
 	if (skb_checksum_start_offset(skb) != thoff)
 		return false;
 
@@ -318,6 +315,21 @@ virtio_net_csum_partial_ok_at_offset(struct sk_buff *skb, u8 hdr_gso_type,
 	}
 }
 
+/* Does checksum metadata match a known TCP or UDP header? */
+static inline bool
+virtio_net_csum_partial_ok_at_offset(struct sk_buff *skb, u8 hdr_gso_type,
+				     unsigned int nhoff, __be16 proto)
+{
+	unsigned int thoff;
+	int ip_proto;
+
+	if (!virtio_net_l4_start(skb, nhoff, proto, &thoff, &ip_proto))
+		return false;
+
+	return virtio_net_csum_partial_ok_l4(skb, hdr_gso_type, proto, thoff,
+					     ip_proto);
+}
+
 /* Skip an inner Ethernet header and its VLAN tags at *@off. */
 static inline bool virtio_net_skip_teb(struct sk_buff *skb, unsigned int *off,
 				       __be16 *proto)
@@ -341,18 +353,31 @@ static inline bool virtio_net_skip_teb(struct sk_buff *skb, unsigned int *off,
 	return true;
 }
 
+/* How many encapsulations deep the inner headers are followed.  The
+ * stack itself goes no deeper: GRO takes one UDP tunnel (encap_mark in
+ * udp_gro_receive()), and the GENEVE GRO hint describes the one tunnel
+ * nested in it (struct geneve_opt_gro_hint has a single nested network
+ * and transport header).  Neither bound is from a specification.
+ */
+#define VIRTIO_NET_ENCAP_MAX_DEPTH	2
+
 /* Where does the VXLAN header at *@off put the inner network header?
  *
- * RFC 7348 5: the I flag, the other bits reserved.  The two extensions
- * that leave the inner packet where the header itself says are followed
- * too, as laid out in <net/vxlan.h>: GBP (the G flag; an inner Ethernet
- * frame as before) and GPE (the P flag and a next protocol of IPv4, IPv6
- * or Ethernet, version 0 and no OAM, as vxlan_parse_gpe_proto() takes).
- * Remote checksum offload is not: it has a GSO type of its own, which
- * the virtio header cannot carry.
+ * RFC 7348 5: the I flag, the other bits reserved.  With any of them
+ * set this is an extension, or not VXLAN at all: vxlan_rcv() drops what
+ * it has no extension enabled for.
+ *
+ * With @ext the two extensions that leave the inner packet where the
+ * header itself says are followed too, as laid out in <net/vxlan.h>:
+ * GBP (the G flag; an inner Ethernet frame as before) and GPE (the P
+ * flag and a next protocol of IPv4, IPv6 or Ethernet, version 0 and no
+ * OAM, as vxlan_parse_gpe_proto() takes).  Remote checksum offload is
+ * not: it has a GSO type of its own, which the virtio header cannot
+ * carry.
  */
 static inline bool virtio_net_vxlan_inner(struct sk_buff *skb,
-					  unsigned int *off, __be16 *proto)
+					  unsigned int *off, __be16 *proto,
+					  bool ext)
 {
 	const struct vxlanhdr_gpe *gpe;
 	const struct vxlanhdr *vxh;
@@ -367,12 +392,12 @@ static inline bool virtio_net_vxlan_inner(struct sk_buff *skb,
 
 	if (flags == VXLAN_HF_VNI) {
 		*proto = htons(ETH_P_TEB);
-	} else if (flags & VXLAN_HF_GBP &&
+	} else if (ext && flags & VXLAN_HF_GBP &&
 		   (flags & ~(VXLAN_HF_GBP | cpu_to_be32(VXLAN_GBP_MASK))) ==
 		   VXLAN_HF_VNI) {
 		*proto = htons(ETH_P_TEB);
-	} else if ((flags & ~cpu_to_be32(0xff)) ==
-		   (VXLAN_HF_VNI | VXLAN_HF_NP)) {
+	} else if (ext && (flags & ~cpu_to_be32(0xff)) ==
+			  (VXLAN_HF_VNI | VXLAN_HF_NP)) {
 		/* The low byte is the next protocol. */
 		gpe = (const void *)vxh;
 		*proto = tun_p_to_eth_p(gpe->next_protocol);
@@ -407,8 +432,42 @@ static inline bool virtio_net_geneve_inner(struct sk_buff *skb,
 }
 
 /* Where does the tunnel header behind the UDP header at @th put the
- * inner network header of a packet the sender says is a UDP tunnel (a
- * tunnel GSO type in the virtio header)?  The port does not say what
+ * inner network header?  Only the IANA ports of VXLAN and GENEVE are
+ * known.  Returns 1 with *@off and *@proto set, 0 for another port,
+ * -EINVAL if the tunnel header is truncated or not one that is followed
+ * here.
+ */
+static inline int virtio_net_udp_tnl_inner(struct sk_buff *skb,
+					   unsigned int th, unsigned int *off,
+					   __be16 *proto)
+{
+	const struct udphdr *uh;
+
+	*off = th + sizeof(*uh);
+	if (!pskb_may_pull(skb, *off))
+		return -EINVAL;
+	uh = (const void *)(skb->data + th);
+
+	switch (ntohs(uh->dest)) {
+	case IANA_VXLAN_UDP_PORT:
+		if (!virtio_net_vxlan_inner(skb, off, proto, false))
+			return -EINVAL;
+		break;
+	case GENEVE_UDP_PORT:
+		if (!virtio_net_geneve_inner(skb, off, proto))
+			return -EINVAL;
+		break;
+	default:
+		return 0;
+	}
+
+	if (*proto == htons(ETH_P_TEB) && !virtio_net_skip_teb(skb, off, proto))
+		return -EINVAL;
+	return 1;
+}
+
+/* The same for a packet the sender says is a UDP tunnel (a tunnel GSO
+ * type in the virtio header), on any port: the port does not say what
  * the tunnel is, the header does.  Followed are VXLAN with the
  * extensions above, GENEVE, and bareudp, which puts the IP header right
  * behind the UDP header.
@@ -445,7 +504,7 @@ static inline bool virtio_net_udp_tnl_hdr_inner(struct sk_buff *skb,
 		return true;
 	}
 
-	if (!virtio_net_vxlan_inner(skb, off, proto) &&
+	if (!virtio_net_vxlan_inner(skb, off, proto, true) &&
 	    !virtio_net_geneve_inner(skb, off, proto))
 		return false;
 	if (*proto == htons(ETH_P_TEB))
@@ -453,11 +512,72 @@ static inline bool virtio_net_udp_tnl_hdr_inner(struct sk_buff *skb,
 	return *proto == htons(ETH_P_IP) || *proto == htons(ETH_P_IPV6);
 }
 
+/* Where is the inner network header of an IPIP, IPv6-in-IP, GRE, or
+ * VXLAN or GENEVE (IANA port) packet whose transport header is at
+ * @th?  Each is worked out from the headers in the packet, not from
+ * anything the sender claims.
+ */
+static inline bool virtio_net_encap_inner(struct sk_buff *skb,
+					  unsigned int th, int ip_proto,
+					  unsigned int *off, __be16 *proto,
+					  unsigned int *end)
+{
+	const struct udphdr *uh;
+	const __be16 *greh;
+	unsigned int ulen;
+	__be16 flags;
+
+	*end = skb->len;
+	switch (ip_proto) {
+	case IPPROTO_IPIP:
+		*off = th;
+		*proto = htons(ETH_P_IP);
+		return true;
+	case IPPROTO_IPV6:
+		*off = th;
+		*proto = htons(ETH_P_IPV6);
+		return true;
+	case IPPROTO_GRE:
+		if (!pskb_may_pull(skb, th + 4))
+			return false;
+		greh = (const void *)(skb->data + th);
+		flags = greh[0];
+		/* As gre_parse_header(): no routing, version 0
+		 * (RFC 2784 2.1); checksum, key and sequence number
+		 * (RFC 2890) are 4 bytes each.
+		 */
+		if (flags & (GRE_VERSION | GRE_ROUTING))
+			return false;
+		*proto = greh[1];
+		*off = th + 4 + (flags & GRE_CSUM ? 4 : 0) +
+		       (flags & GRE_KEY ? 4 : 0) + (flags & GRE_SEQ ? 4 : 0);
+		if (*proto == htons(ETH_P_TEB))
+			return virtio_net_skip_teb(skb, off, proto);
+		return true;
+	case IPPROTO_UDP:
+		if (virtio_net_udp_tnl_inner(skb, th, off, proto) <= 0)
+			return false;
+		/* The length is from the frame: the datagram can end
+		 * before the frame does, and what is behind it is not
+		 * the inner packet.
+		 */
+		uh = (const void *)(skb->data + th);
+		ulen = ntohs(uh->len);
+		if (ulen < sizeof(*uh) || ulen > skb->len - th)
+			return false;
+		*end = th + ulen;
+		return true;
+	default:
+		return false;
+	}
+}
+
 static inline bool
 virtio_net_csum_partial_ok(struct sk_buff *skb, bool has_eth,
 			   u8 hdr_gso_type)
 {
-	int nhoff;
+	unsigned int thoff, inner, end, min_end = skb->len;
+	int nhoff, ip_proto, depth;
 	__be16 proto;
 
 	if (!virtio_net_l3_start(skb, has_eth, &nhoff, &proto))
@@ -471,8 +591,42 @@ virtio_net_csum_partial_ok(struct sk_buff *skb, bool has_eth,
 	    !virtio_net_nsh_l3_start(skb, &nhoff, &proto))
 		return false;
 
-	return virtio_net_csum_partial_ok_at_offset(skb, hdr_gso_type, nhoff,
-						   proto);
+	/* The outer headers are walked once, for both cases below. */
+	if (!virtio_net_l4_start(skb, nhoff, proto, &thoff, &ip_proto))
+		return false;
+
+	if (skb_checksum_start_offset(skb) <= thoff)
+		return virtio_net_csum_partial_ok_l4(skb, hdr_gso_type, proto,
+						     thoff, ip_proto);
+
+	/* A guest without tunnel offload, but with NETIF_F_HW_CSUM, leaves
+	 * the inner checksum of IPIP, GRE or UDP tunnel packets partial:
+	 * csum_start is at the inner transport header, behind the outer
+	 * one.  That is not a mismatch, so look inside, and inside that
+	 * once more: a tunnel in a GENEVE tunnel with the GRO hint is
+	 * merged by GRO only while its inner checksum is still partial.
+	 * Not for GSO, where segmentation would need the tunnel GSO type.
+	 */
+	if ((hdr_gso_type & ~VIRTIO_NET_HDR_GSO_ECN) != VIRTIO_NET_HDR_GSO_NONE)
+		return false;
+
+	for (depth = 0; depth < VIRTIO_NET_ENCAP_MAX_DEPTH; depth++) {
+		if (!virtio_net_encap_inner(skb, thoff, ip_proto, &inner,
+					    &proto, &end) ||
+		    !virtio_net_l4_start(skb, inner, proto, &thoff, &ip_proto))
+			return false;
+		min_end = min(min_end, end);
+		if (skb_checksum_start_offset(skb) > thoff)
+			continue;
+		/* The checksum field is in the inner packet the outer
+		 * headers describe, not behind it.
+		 */
+		return virtio_net_csum_partial_ok_l4(skb, hdr_gso_type, proto,
+						     thoff, ip_proto) &&
+		       skb_checksum_start_offset(skb) + skb->csum_offset +
+		       sizeof(__sum16) <= min_end;
+	}
+	return false;
 }
 
 /*
-- 
2.54.0 (Apple Git-157)

