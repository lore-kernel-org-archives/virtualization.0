Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811551;
	b=VQw5PttVrPS7mgGhS1wEj32XOxOawhFPfTJQYlWPgm7dhxyJjDDAsW9Mwam1PhnvXvue
	 081HIC01ZCTwW9eTaPwdZU67iejaVEtnJMiTFUr7Odhf1T3qBhgytNhe5R1BilIovGEec
	 YNA7G56I5fetcuXU+zWhqJFcYPwEF4aDDBMv8QhykkAMqY//4zYGK3Kct6LsWb9NGchTA
	 YN95q0BY0LE9VW+s51Mcn9DR5C4a2PKEcM39SmY+MNg3pdnlulv7h1sn4hh1rsKHqS84f
	 VNH9BERR+cBGJyTmo/wklh92q3ZTfo5tEvtzp3tks8AfeoH5LSAfGhXnL5eE6Ua6D1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811551;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eMJSmOucACLcgoHW/1OP9FmOt4PDHngqZeQvZYRPiOU=;
	b=Jj1igYzLnheExygHrErVGVWeAQHppMvquhyjkM4TwxgSAIQxRtAK6hcfjRR+3Av7VI84
	 MZ5hQRdJDMUi/6zI2BAv/hBWidvCSajYE6U7NGuUP3yG6TSac42b84aEOzW4lDxAD1/1i
	 XL0lw/rk6ocWxbYBB4Kd4lsyQ42ZAgoWM74Q1j5YGtGINJ9YklOo/qF5d5D9x4/2W2qgk
	 /2PtUZV9fPvp7c8JAzxTv/u2L9+W5Nb3WYxYZ//T2eh2dY/5ztis9n3hof3CCGnQZ8T/x
	 s+39IZb/e0AUzIMtXEvqM0jKFn3QdmjJ5fmjylftYYNagCzOV4YKPUHQ5jtGKSq80Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 127C1606A692
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 10:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 127C1606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 8C3D6C936D; Wed,  9 Dec 2026 19:19:10 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Michael S. Tsirkin <mst@redhat.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>,
	netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	David S. Miller <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	Eugenio Pérez <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chris Arges <carges@cloudflare.com>,
	Paulos Yibelo <habte.yibelo@gmail.com>,
	Björn Töpel <bjorn@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>,
	virtualization@lists.linux.dev,
	linux-um@lists.infradead.org,
	linux-doc@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH RFC net v13 08/10] virtio_net: validate checksum metadata
 behind NSH headers
Date: Wed, 09 Dec 2026 19:12:35 +0900
Message-ID: <20261209.rfcv13.71530.8.zakinko@snowrabbit.org>
In-Reply-To: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
References: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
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

The checksum validation only finds a transport header behind IPv4 or
IPv6, so a GSO packet with NSH in front of the IP header never matches
and is dropped.  The stack can segment such a packet: nsh_gso_segment()
skips the NSH headers and hands the rest to the GSO handler of the next
protocol.  tools/testing/selftests/net/nsh_gso.sh sends exactly this
through a packet socket with a vnet header, and fails.

Skip NSH headers the same way before looking for the IP header.  Only
IP directly behind NSH is followed; an inner Ethernet frame is left
unvalidated as before, so it is dropped when GSO and gets its checksum
completed otherwise.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 include/linux/virtio_net.h | 41 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
index f002c556004c..972f5f773f8b 100644
--- a/include/linux/virtio_net.h
+++ b/include/linux/virtio_net.h
@@ -12,7 +12,9 @@
 #include <net/ip.h>
 #include <net/ip6_checksum.h>
 #include <net/ipv6.h>
+#include <net/nsh.h>
 #include <net/tcp.h>
+#include <net/tun_proto.h>
 #include <net/udp.h>
 #include <uapi/linux/tcp.h>
 #include <uapi/linux/virtio_net.h>
@@ -114,6 +116,37 @@ static inline bool virtio_net_hdr_validate_disabled(struct sk_buff *skb)
 	return disabled;
 }
 
+/* nsh_gso_segment() gives up once the GSO recursion count passes
+ * IP_TUNNEL_RECURSION_LIMIT, and the IP header behind NSH counts too.
+ */
+#define VIRTIO_NET_NSH_MAX_DEPTH	4
+
+/* Skip NSH headers as nsh_gso_segment() does, to the IP header behind
+ * them.  An Ethernet frame or MPLS behind NSH is not followed.
+ */
+static inline bool
+virtio_net_nsh_l3_start(struct sk_buff *skb, int *nhoff, __be16 *proto)
+{
+	int depth;
+
+	for (depth = 0; *proto == htons(ETH_P_NSH); depth++) {
+		const struct nshhdr *nsh;
+		unsigned int len;
+
+		if (depth == VIRTIO_NET_NSH_MAX_DEPTH)
+			return false;
+		if (!pskb_may_pull(skb, *nhoff + NSH_BASE_HDR_LEN))
+			return false;
+		nsh = (const struct nshhdr *)(skb->data + *nhoff);
+		len = nsh_hdr_len(nsh);
+		if (len < NSH_BASE_HDR_LEN)
+			return false;
+		*proto = tun_p_to_eth_p(nsh->np);
+		*nhoff += len;
+	}
+	return true;
+}
+
 /* Where does the L3 header start, and what protocol is it?
  * With @has_eth, the frame starts with an Ethernet header, possibly
  * followed by VLAN tags. Otherwise the L3 header starts at the network
@@ -284,6 +317,14 @@ virtio_net_csum_partial_ok(struct sk_buff *skb, bool has_eth,
 	if (!virtio_net_l3_start(skb, has_eth, &nhoff, &proto))
 		return false;
 
+	/* Here only: virtio_net_l3_start() is shared with the UDP tunnel
+	 * GSO checks, and a tunnel GSO packet behind NSH is not one the
+	 * stack segments.
+	 */
+	if (proto == htons(ETH_P_NSH) &&
+	    !virtio_net_nsh_l3_start(skb, &nhoff, &proto))
+		return false;
+
 	return virtio_net_csum_partial_ok_at_offset(skb, hdr_gso_type, nhoff,
 						   proto);
 }
-- 
2.54.0 (Apple Git-157)

