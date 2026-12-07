Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665863;
	b=fGy1HduyJpxc1Taeh4ui0uoKH6xIIkBfNoSY6v6AO5ftzHa2qiEqp7aeDu3E4FBqkFSv
	 lmXGvfLyP/vhlxDCxQWOGdRYaAmZjrQXcFBTYxMKth8+T05tyzlqD/Zrl1oCTy+xSD8LR
	 zIxUeFyhi4vV07q/OFHKAkSZEcZEX+0EvaRslm5PRpihgjhlQqgdLyKGqkeWXdHyoIuBS
	 4VHayZNjmUXhBNlez4ZVD/BBAHvFnS85htg/sWcwwmqtOKJtAqXPfxFhsbBwndAF1pmEr
	 qUaXYzX/oQJsUSwti1FwuZKJykFXUY1K9AqecvRbBS5EXyhxEpnvb9daG5DshA5pxww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665863;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fENU4/c4IL0MplulXG4xB8HPETHdupxJd4it7REzXOs=;
	b=0XSCJElXVYJOonvH+eaXKvj5tNADXXYUYR3Wnhb0OrEmDOzZxc1/VbNAumr4v2lIRkz9
	 1m8lPQsIfEOM82DRU/gExcubZWV+vl2Y2Zo2Xvu0TtzuzOuA+oEklObKufsrICn0zh3/A
	 SB/cSnz7bnZntpiFo7mGqtleuG5biLS8ogo5k7x/Nqlgoy2aXA485MtMHVJ9tpmEpEarM
	 I5SQ0b5/UvSpGGJ68+DWmDFofMMxs7ziEUVtgKYW4mtINEGSKK7dqchHkxXO9wu4M2e8u
	 2/dzB0FF316JZMPoyVqbpCP6msKGnxHeS3JzewhaBnG49y+zhIczcxqMP7XsMdn4I0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CFED3606A6BC
	for <virtualization@lists.linux.dev>; Mon,  7 Dec 2026 17:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFED3606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 23CF9C92F3; Tue,  8 Dec 2026 02:51:02 +0900 (JST)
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
	virtualization@lists.linux.dev,
	linux-um@lists.infradead.org,
	linux-doc@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH RFC net v12 7/7] virtio_net: validate checksum metadata behind
 NSH headers
Date: Tue, 08 Dec 2026 01:34:20 +0900
Message-ID: <20261207.rfcv12.87594.7.zakinko@snowrabbit.org>
In-Reply-To: <20261207.rfcv12.87594.0.zakinko@snowrabbit.org>
References: <20261207.rfcv12.87594.0.zakinko@snowrabbit.org>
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
 include/linux/virtio_net.h | 36 ++++++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
index 42a3ef34a0d6..199ede853602 100644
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
@@ -152,6 +185,9 @@ virtio_net_l3_start(struct sk_buff *skb, bool has_eth, int *nhoff,
 			if (!*proto)
 				return false;
 		}
+		if (*proto == htons(ETH_P_NSH) &&
+		    !virtio_net_nsh_l3_start(skb, nhoff, proto))
+			return false;
 	} else {
 		const struct iphdr *iph;
 
-- 
2.54.0 (Apple Git-157)

