Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526460;
	b=eVp6GW5QOifYxlgrEMD6ptTcGyCwQbrz337zeYqittJqBP2IBxuM5l71CLYIBARAa1QC
	 liiiIHQboqiisoHvBnsDweh0eagsk5D0dJjEKuRkPpKwfBueiUlgHaY0P5ioBQuKWvab8
	 TaN4Xg1PzIaZzUU3BGeew6/Yj5D8G67UUM9UtIu0JWHDHdpouXUX5O5IQBmyCy6t2fXed
	 YVPCWBQffkX4WU33VgoskSswBwjRdcz642DoTGvVeqRC9ChCm9fo15t2f3plZ1q+Xghmu
	 5qxvsD0v4pTKRpZPyIDE106tcAAMmcUtaqfreHlYMasgFgKD+zZ/IBANunQPAj4hpjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526460;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=N5TK7BviUeQb6A9nEdQtPoQV/ae0o2lonq0vhsL5a5Y=;
	b=0A0O2IFMdT3IeZGn5euE+ENdjmZl4TkJs0yfSIqfmqubAqcwJEDle9lQOF92w7WfR1Mo
	 pebifylv5L0ZLdFqk9pQrSw/S8PhAYsdAVmluNJ8D1lX2F1rLR3T7ua5EKmrKvI+hFDBe
	 E2VwyZX/iafSCNuKuDDeGEIrAA5Sls9sgJfFVzJ0G/gQlxMVgf//+PkpC1vnwSaFvmh6i
	 1WGwfdRW3r0pi/3mjdPL5NEsG59FHHaUg3sbQZJlqJJmPgDrpZJz4dv/5f94jbxfT97je
	 Y/SzM1Z7+mIZTGgwkISnu1PHl5SWkAyk0gTCSjPc128uGr+wh7eniXlEXlZinHelC6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 43D5260A2623
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43D5260A2623
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 1689CC93A0; Fri, 18 Dec 2026 01:54:16 +0900 (JST)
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
Subject: [PATCH RFC net v14 15/15] selftests: net: tun: check what becomes of a virtio checksum request
Date: Fri, 18 Dec 2026 01:54:15 +0900
Message-ID: <20261217165415.20980-16-zakinko@snowrabbit.org>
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

Write frames into a tap and a tun device with
VIRTIO_NET_HDR_F_NEEDS_CSUM and look at them from a packet socket on
the same device, whose own virtio header says whether the skb is still
CHECKSUM_PARTIAL.  The request has to survive where csum_start and
csum_offset are those of a TCP header the kernel finds from the frame,
and the checksum has to be completed where they are not.

The cases are the ones that are easy to get wrong once the frame is
encapsulated.  Without a tunnel GSO type, VXLAN and GENEVE are followed
on their own ports only, and behind a plain header.  With one, the
tunnel is told by its header on any port: a GSO packet whose
inner_nh_offset is elsewhere is dropped, as is a tunnel in a tunnel,
and one behind a header that is not followed, GUE for one, is taken
when its offsets agree with the frame.  NSH is followed on a device
without an Ethernet header, where struct tun_pi alone names the
protocol.

teql0 has no header_ops and a hard_header_len of LL_MAX_HEADER: a short
frame from a packet socket is laid out with its network header at 0,
and the slave reads it from its own link layer header on.  Its checksum
has to be completed before the frame is handed on, which the test sees
from a u32 filter on the egress hook of teql0, set up over the tc
netlink family.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 tools/testing/selftests/net/Makefile         |   1 +
 tools/testing/selftests/net/config           |   1 +
 tools/testing/selftests/net/tun.c            | 684 +++++++++++++++++++
 tools/testing/selftests/net/tuntap_helpers.h | 110 +++
 4 files changed, 796 insertions(+)

diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index 875ce0443814..de6eb4b9684d 100644
--- a/tools/testing/selftests/net/Makefile
+++ b/tools/testing/selftests/net/Makefile
@@ -240,6 +240,7 @@ YNL_GENS := \
 	rt-link \
 	rt-neigh \
 	rt-route \
+	tc \
 # end of YNL_GENS
 
 include ynl.mk
diff --git a/tools/testing/selftests/net/config b/tools/testing/selftests/net/config
index 3e7ce41bd64d..313439eb3793 100644
--- a/tools/testing/selftests/net/config
+++ b/tools/testing/selftests/net/config
@@ -108,6 +108,7 @@ CONFIG_NET_SCH_HTB=m
 CONFIG_NET_SCH_INGRESS=m
 CONFIG_NET_SCH_NETEM=y
 CONFIG_NET_SCH_PRIO=m
+CONFIG_NET_SCH_TEQL=m
 CONFIG_NET_TEAM=y
 CONFIG_NET_VRF=y
 CONFIG_NF_CONNTRACK=m
diff --git a/tools/testing/selftests/net/tun.c b/tools/testing/selftests/net/tun.c
index 041bba5952cd..ea3b7b6862ee 100644
--- a/tools/testing/selftests/net/tun.c
+++ b/tools/testing/selftests/net/tun.c
@@ -1139,4 +1139,688 @@ XFAIL_ADD(tun_vnet_udptnl, 6in4_over_maxbytes, recv_gso_packet);
 XFAIL_ADD(tun_vnet_udptnl, 4in6_over_maxbytes, recv_gso_packet);
 XFAIL_ADD(tun_vnet_udptnl, 6in6_over_maxbytes, recv_gso_packet);
 
+/* What the stack is handed when a frame is written into a tun or tap
+ * device with a virtio header that asks for a checksum
+ * (VIRTIO_NET_HDR_F_NEEDS_CSUM).  A packet socket with PACKET_VNET_HDR
+ * on the same device shows it: the virtio header it reports says whether
+ * the skb is still CHECKSUM_PARTIAL, and where.  The request is kept
+ * when csum_start and csum_offset are those of a TCP or UDP header the
+ * kernel finds itself, and the checksum is completed on the spot when
+ * they are not.
+ */
+#define VNET_CSUM_DONE 0
+#define VNET_CSUM_KEPT 1
+
+#define VNET_CSUM_SPORT 40000
+#define VNET_CSUM_MAX_FRAME 4096
+
+static int dev_set_up(const char *dev, bool up)
+{
+	struct ifreq ifr = { 0 };
+	int sk, ret;
+
+	sk = socket(PF_INET, SOCK_DGRAM, 0);
+	if (sk < 0)
+		return -1;
+
+	strcpy(ifr.ifr_name, dev);
+	ret = ioctl(sk, SIOCGIFFLAGS, &ifr);
+	if (!ret) {
+		if (up)
+			ifr.ifr_flags |= IFF_UP;
+		else
+			ifr.ifr_flags &= ~IFF_UP;
+		ret = ioctl(sk, SIOCSIFFLAGS, &ifr);
+	}
+	close(sk);
+
+	return ret;
+}
+
+static int vnet_csum_psock(const char *ifname)
+{
+	struct sockaddr_ll sll = {
+		.sll_family = AF_PACKET,
+		.sll_protocol = htons(ETH_P_ALL),
+	};
+	struct timeval tv = { .tv_usec = TIMEOUT_USEC };
+	int fd, one = 1;
+
+	fd = socket(AF_PACKET, SOCK_RAW, htons(ETH_P_ALL));
+	if (fd < 0)
+		return -1;
+
+	sll.sll_ifindex = if_nametoindex(ifname);
+	if (setsockopt(fd, SOL_PACKET, PACKET_VNET_HDR, &one, sizeof(one)) ||
+	    setsockopt(fd, SOL_SOCKET, SO_RCVTIMEO, &tv, sizeof(tv)) ||
+	    bind(fd, (struct sockaddr *)&sll, sizeof(sll))) {
+		close(fd);
+		return -1;
+	}
+
+	return fd;
+}
+
+/* Write @frame behind the @hdrlen bytes of virtio header at @vh, and @pi
+ * in front if the device takes one.  Returns VNET_CSUM_KEPT or
+ * VNET_CSUM_DONE for the frame as @psock saw it come in, or a negative
+ * errno: that of the write, EAGAIN if the frame was not seen, EBADMSG
+ * if it is still CHECKSUM_PARTIAL but not as it was sent.
+ */
+static int vnet_csum_fate(int fd, int psock, const struct tun_pi *pi,
+			  const struct virtio_net_hdr *vh, int hdrlen,
+			  const uint8_t *frame, int len)
+{
+	uint8_t pkt[sizeof(*pi) + TUN_VNET_TNL_SIZE + VNET_CSUM_MAX_FRAME];
+	uint8_t rcv[sizeof(*vh) + VNET_CSUM_MAX_FRAME];
+	struct virtio_net_hdr *rvh = (void *)rcv;
+	struct sockaddr_ll sll;
+	socklen_t slen;
+	int off = 0, ret, i;
+
+	if (pi) {
+		memcpy(pkt, pi, sizeof(*pi));
+		off = sizeof(*pi);
+	}
+	memcpy(pkt + off, vh, hdrlen);
+	memcpy(pkt + off + hdrlen, frame, len);
+	if (write(fd, pkt, off + hdrlen + len) < 0)
+		return -errno;
+
+	for (i = 0; i < MAX_RETRIES; i++) {
+		slen = sizeof(sll);
+		ret = recvfrom(psock, rcv, sizeof(rcv), 0,
+			       (struct sockaddr *)&sll, &slen);
+		if (ret < 0)
+			return -errno;
+		if (sll.sll_pkttype == PACKET_OUTGOING ||
+		    ret != (int)sizeof(*rvh) + len ||
+		    memcmp(rcv + sizeof(*rvh), frame, ETH_HLEN))
+			continue;
+		if (!(rvh->flags & VIRTIO_NET_HDR_F_NEEDS_CSUM))
+			return VNET_CSUM_DONE;
+		if (rvh->csum_start != vh->csum_start ||
+		    rvh->csum_offset != vh->csum_offset)
+			return -EBADMSG;
+		return VNET_CSUM_KEPT;
+	}
+
+	return -EAGAIN;
+}
+
+/* IPv4 and TCP with @payload_len bytes, the checksum field holding the
+ * sum of the pseudo-header.
+ */
+static int build_tcpv4_csum_packet(uint8_t *buf, int payload_len)
+{
+	struct tcphdr tcph = { 0 };
+	uint8_t *cur = buf;
+	uint32_t sum;
+
+	cur += build_ipv4_header(cur, IPPROTO_TCP, sizeof(tcph) + payload_len,
+				 &param_ipaddr4_inner_src,
+				 &param_ipaddr4_inner_dst);
+
+	tcph.source = htons(12345);
+	tcph.dest = htons(80);
+	tcph.seq = htonl(1);
+	tcph.doff = sizeof(tcph) / 4;
+	tcph.ack = 1;
+	tcph.window = htons(65535);
+
+	sum = add_csum((const uint8_t *)&param_ipaddr4_inner_src,
+		       sizeof(param_ipaddr4_inner_src));
+	sum += add_csum((const uint8_t *)&param_ipaddr4_inner_dst,
+			sizeof(param_ipaddr4_inner_dst));
+	sum += htons(IPPROTO_TCP) + htons(sizeof(tcph) + payload_len);
+	tcph.check = ~finish_ip_csum(sum);
+	memcpy(cur, &tcph, sizeof(tcph));
+	memset(cur + sizeof(tcph), PKT_DATA, payload_len);
+
+	return sizeof(struct iphdr) + sizeof(tcph) + payload_len;
+}
+
+/* Ethernet, IPv4, UDP to @dport, the @tnl_len bytes of tunnel header at
+ * @tnl, then an inner Ethernet header if @inner_eth, and IPv4 and TCP.
+ * The outer UDP checksum is 0.  Returns the length; @inner_nh is where
+ * the inner IPv4 header starts.
+ */
+static int build_udp_encap_frame(uint8_t *buf, uint16_t dport,
+				 const uint8_t *tnl, int tnl_len,
+				 bool inner_eth, int payload_len,
+				 int *inner_nh)
+{
+	int inner_len = sizeof(struct iphdr) + sizeof(struct tcphdr) +
+			payload_len + (inner_eth ? ETH_HLEN : 0);
+	uint8_t *cur = buf;
+
+	cur += build_eth(cur, ETH_P_IP, param_hwaddr_outer_src,
+			 param_hwaddr_outer_dst);
+	cur += build_ipv4_header(cur, IPPROTO_UDP,
+				 sizeof(struct udphdr) + tnl_len + inner_len,
+				 &param_ipaddr4_outer_src,
+				 &param_ipaddr4_outer_dst);
+	cur += build_udp_header(cur, VNET_CSUM_SPORT, dport,
+				tnl_len + inner_len);
+	memcpy(cur, tnl, tnl_len);
+	cur += tnl_len;
+	if (inner_eth)
+		cur += build_eth(cur, ETH_P_IP, param_hwaddr_inner_src,
+				 param_hwaddr_inner_dst);
+	*inner_nh = cur - buf;
+	cur += build_tcpv4_csum_packet(cur, payload_len);
+
+	return cur - buf;
+}
+
+static const uint8_t vnet_csum_vxlan[] = { 0x08, 0, 0, 0, 0, 0, VN_ID, 0 };
+/* VXLAN-GPE: the I and P flags, next protocol IPv4 */
+static const uint8_t vnet_csum_vxlan_gpe[] = { 0x0c, 0, 0, 1, 0, 0, VN_ID, 0 };
+static const uint8_t vnet_csum_vxlan_oam[] = { 0x09, 0, 0, 0, 0, 0, VN_ID, 0 };
+/* GUE: no optional fields, IPIP is next */
+static const uint8_t vnet_csum_gue[] = { 0, IPPROTO_IPIP, 0, 0 };
+/* VXLAN, an Ethernet, an IPv4 and a UDP header, VXLAN again */
+static const uint8_t vnet_csum_vxlan_vxlan[] = {
+	0x08, 0, 0, 0, 0, 0, VN_ID, 0,
+	2, 0, 0, 0, 0, 2, 2, 0, 0, 0, 0, 1, 0x08, 0x00,
+	0x45, 0, 0, 0, 0, 0, 0, 0, 64, IPPROTO_UDP, 0, 0,
+	192, 0, 2, 1, 192, 0, 2, 2,
+	0x30, 0x39, 0x12, 0xb5, 0, 0, 0, 0,
+	0x08, 0, 0, 0, 0, 0, VN_ID, 0,
+};
+static const uint8_t vnet_csum_vxlan_ver1[] = { 0x18, 0, 0, 0, 0, 0, VN_ID, 0 };
+static const uint8_t vnet_csum_geneve[] = { 0, 0, 0x65, 0x58, 0, 0, VN_ID, 0 };
+static const uint8_t vnet_csum_geneve_oam[] = {
+	0, 0x80, 0x65, 0x58, 0, 0, VN_ID, 0
+};
+
+static const uint8_t vnet_csum_geneve_opt[] = {
+	2, 0, 0x65, 0x58, 0, 0, VN_ID, 0, 0, 0, 0, 0, 0, 0, 0, 0
+};
+
+FIXTURE(tun_vnet_csum)
+{
+	char ifname[IFNAMSIZ];
+	int fd;
+	int psock;
+};
+
+FIXTURE_SETUP(tun_vnet_csum)
+{
+	int flags = IFF_TAP | IFF_NO_PI | IFF_VNET_HDR;
+
+	if (unshare(CLONE_NEWNET))
+		SKIP(return, "Cannot create network namespace: %s",
+		     strerror(errno));
+
+	memset(self->ifname, 0, sizeof(self->ifname));
+	self->fd = tun_open(self->ifname, flags, TUN_VNET_TNL_SIZE, 0, NULL);
+	ASSERT_GE(self->fd, 0);
+
+	self->psock = vnet_csum_psock(self->ifname);
+	ASSERT_GE(self->psock, 0);
+}
+
+FIXTURE_TEARDOWN(tun_vnet_csum)
+{
+	if (self->psock >= 0)
+		close(self->psock);
+	if (self->fd >= 0)
+		close(self->fd);
+}
+
+/* The checksum of the inner TCP header of a UDP-encapsulated frame, asked
+ * for by a sender that has no tunnel offload: no tunnel GSO type, no
+ * tunnel offsets.
+ */
+static int vnet_csum_encap_fate(FIXTURE_DATA(tun_vnet_csum) * self,
+				uint16_t dport, const uint8_t *tnl,
+				int tnl_len, bool inner_eth, int ulen)
+{
+	struct virtio_net_hdr_v1_hash_tunnel vh_tnl = { 0 };
+	struct virtio_net_hdr *vh = (void *)&vh_tnl;
+	uint8_t frame[VNET_CSUM_MAX_FRAME] = { 0 };
+	struct udphdr *udph;
+	int len, inner_nh;
+
+	len = build_udp_encap_frame(frame, dport, tnl, tnl_len, inner_eth, 64,
+				    &inner_nh);
+	if (ulen) {
+		udph = (void *)(frame + ETH_HLEN + sizeof(struct iphdr));
+		udph->len = htons(ulen);
+	}
+
+	vh->flags = VIRTIO_NET_HDR_F_NEEDS_CSUM;
+	vh->csum_start = inner_nh + sizeof(struct iphdr);
+	vh->csum_offset = offsetof(struct tcphdr, check);
+
+	return vnet_csum_fate(self->fd, self->psock, NULL, vh,
+			      TUN_VNET_TNL_SIZE, frame, len);
+}
+
+TEST_F(tun_vnet_csum, tcp)
+{
+	struct virtio_net_hdr_v1_hash_tunnel vh_tnl = { 0 };
+	struct virtio_net_hdr *vh = (void *)&vh_tnl;
+	uint8_t frame[VNET_CSUM_MAX_FRAME] = { 0 };
+	int len;
+
+	len = build_eth(frame, ETH_P_IP, param_hwaddr_outer_src,
+			param_hwaddr_outer_dst);
+	len += build_tcpv4_csum_packet(frame + len, 64);
+
+	vh->flags = VIRTIO_NET_HDR_F_NEEDS_CSUM;
+	vh->csum_start = ETH_HLEN + sizeof(struct iphdr);
+	vh->csum_offset = offsetof(struct tcphdr, check);
+	EXPECT_EQ(vnet_csum_fate(self->fd, self->psock, NULL, vh,
+				 TUN_VNET_TNL_SIZE, frame, len),
+		  VNET_CSUM_KEPT);
+
+	/* Not at the TCP header */
+	vh->csum_start += 4;
+	EXPECT_EQ(vnet_csum_fate(self->fd, self->psock, NULL, vh,
+				 TUN_VNET_TNL_SIZE, frame, len),
+		  VNET_CSUM_DONE);
+
+	/* At the TCP header, with the offset of the UDP checksum field */
+	vh->csum_start -= 4;
+	vh->csum_offset = offsetof(struct udphdr, check);
+	EXPECT_EQ(vnet_csum_fate(self->fd, self->psock, NULL, vh,
+				 TUN_VNET_TNL_SIZE, frame, len),
+		  VNET_CSUM_DONE);
+}
+
+TEST_F(tun_vnet_csum, encap_vxlan)
+{
+	/* RFC 7348 on the IANA port: followed to the inner TCP header */
+	EXPECT_EQ(vnet_csum_encap_fate(self, 4789, vnet_csum_vxlan,
+				       sizeof(vnet_csum_vxlan), true, 0),
+		  VNET_CSUM_KEPT);
+
+	/* The port Linux used before 4789 was assigned: not known */
+	EXPECT_EQ(vnet_csum_encap_fate(self, 8472, vnet_csum_vxlan,
+				       sizeof(vnet_csum_vxlan), true, 0),
+		  VNET_CSUM_DONE);
+
+	/* Anything but the I flag is an extension, or not VXLAN: VXLAN-GPE
+	 * carries an IPv4 packet with no Ethernet header behind this one.
+	 */
+	EXPECT_EQ(vnet_csum_encap_fate(self, 4789, vnet_csum_vxlan_gpe,
+				       sizeof(vnet_csum_vxlan_gpe), false, 0),
+		  VNET_CSUM_DONE);
+	EXPECT_EQ(vnet_csum_encap_fate(self, 4789, vnet_csum_vxlan_gpe,
+				       sizeof(vnet_csum_vxlan_gpe), true, 0),
+		  VNET_CSUM_DONE);
+	EXPECT_EQ(vnet_csum_encap_fate(self, 4789, vnet_csum_vxlan_oam,
+				       sizeof(vnet_csum_vxlan_oam), true, 0),
+		  VNET_CSUM_DONE);
+	EXPECT_EQ(vnet_csum_encap_fate(self, 4789, vnet_csum_vxlan_ver1,
+				       sizeof(vnet_csum_vxlan_ver1), true, 0),
+		  VNET_CSUM_DONE);
+}
+
+TEST_F(tun_vnet_csum, encap_geneve)
+{
+	EXPECT_EQ(vnet_csum_encap_fate(self, 6081, vnet_csum_geneve,
+				       sizeof(vnet_csum_geneve), true, 0),
+		  VNET_CSUM_KEPT);
+	EXPECT_EQ(vnet_csum_encap_fate(self, 6081, vnet_csum_geneve_opt,
+				       sizeof(vnet_csum_geneve_opt), true, 0),
+		  VNET_CSUM_KEPT);
+
+	/* An OAM packet is not a data packet */
+	EXPECT_EQ(vnet_csum_encap_fate(self, 6081, vnet_csum_geneve_oam,
+				       sizeof(vnet_csum_geneve_oam), true, 0),
+		  VNET_CSUM_DONE);
+
+	/* GENEVE on the VXLAN port is read as VXLAN, and is not VXLAN */
+	EXPECT_EQ(vnet_csum_encap_fate(self, 4789, vnet_csum_geneve,
+				       sizeof(vnet_csum_geneve), true, 0),
+		  VNET_CSUM_DONE);
+}
+
+TEST_F(tun_vnet_csum, encap_udp_len)
+{
+	/* The datagram ends behind the VXLAN header by its own length
+	 * field: the checksum asked for is not in it.
+	 */
+	EXPECT_EQ(vnet_csum_encap_fate(self, 4789, vnet_csum_vxlan,
+				       sizeof(vnet_csum_vxlan), true,
+				       sizeof(struct udphdr) +
+				       sizeof(vnet_csum_vxlan)),
+		  VNET_CSUM_DONE);
+
+	/* A length below the UDP header */
+	EXPECT_EQ(vnet_csum_encap_fate(self, 4789, vnet_csum_vxlan,
+				       sizeof(vnet_csum_vxlan), true, 4),
+		  VNET_CSUM_DONE);
+}
+
+/* The same frames with the tunnel GSO type and the tunnel offsets of
+ * the virtio header.  The UDP port does not say what the tunnel is, the
+ * tunnel header does: on any port inner_nh_offset has to be where a
+ * VXLAN or GENEVE header in front of it puts the inner packet.  A packet
+ * for which it is not is dropped if it is GSO, and has its checksum
+ * completed if it is too small to segment.  Behind a header that is
+ * neither, a GSO packet is taken with the offsets it comes with.
+ */
+static int vnet_csum_tnl_fate(FIXTURE_DATA(tun_vnet_csum) * self,
+			      uint16_t dport, const uint8_t *tnl, int tnl_len,
+			      bool inner_eth, int payload_len)
+{
+	struct virtio_net_hdr_v1_hash_tunnel vh_tnl = { 0 };
+	struct virtio_net_hdr *vh = (void *)&vh_tnl;
+	uint8_t frame[VNET_CSUM_MAX_FRAME] = { 0 };
+	int len, inner_nh;
+
+	len = build_udp_encap_frame(frame, dport, tnl, tnl_len, inner_eth,
+				    payload_len, &inner_nh);
+
+	vh->flags = VIRTIO_NET_HDR_F_NEEDS_CSUM;
+	vh->gso_type = VIRTIO_NET_HDR_GSO_TCPV4 |
+		       VIRTIO_NET_HDR_GSO_UDP_TUNNEL_IPV4;
+	vh->gso_size = 1000;
+	vh->csum_start = inner_nh + sizeof(struct iphdr);
+	vh->csum_offset = offsetof(struct tcphdr, check);
+	vh_tnl.outer_th_offset = ETH_HLEN + sizeof(struct iphdr);
+	vh_tnl.inner_nh_offset = inner_nh;
+
+	return vnet_csum_fate(self->fd, self->psock, NULL, vh,
+			      TUN_VNET_TNL_SIZE, frame, len);
+}
+
+TEST_F(tun_vnet_csum, tnl_gso_any_port)
+{
+	static const uint8_t zero[8];
+
+	EXPECT_EQ(vnet_csum_tnl_fate(self, 4789, vnet_csum_vxlan,
+				     sizeof(vnet_csum_vxlan), true, 3000),
+		  VNET_CSUM_KEPT);
+	EXPECT_EQ(vnet_csum_tnl_fate(self, 6081, vnet_csum_vxlan,
+				     sizeof(vnet_csum_vxlan), true, 3000),
+		  VNET_CSUM_KEPT);
+	EXPECT_EQ(vnet_csum_tnl_fate(self, 8472, vnet_csum_vxlan,
+				     sizeof(vnet_csum_vxlan), true, 3000),
+		  VNET_CSUM_KEPT);
+	EXPECT_EQ(vnet_csum_tnl_fate(self, 4789, vnet_csum_geneve,
+				     sizeof(vnet_csum_geneve), true, 3000),
+		  VNET_CSUM_KEPT);
+	EXPECT_EQ(vnet_csum_tnl_fate(self, 4789, vnet_csum_geneve_opt,
+				     sizeof(vnet_csum_geneve_opt), true, 3000),
+		  VNET_CSUM_KEPT);
+	EXPECT_EQ(vnet_csum_tnl_fate(self, 4789, vnet_csum_vxlan_gpe,
+				     sizeof(vnet_csum_vxlan_gpe), false, 3000),
+		  VNET_CSUM_KEPT);
+	EXPECT_EQ(vnet_csum_tnl_fate(self, 4790, vnet_csum_vxlan_gpe,
+				     sizeof(vnet_csum_vxlan_gpe), false, 3000),
+		  VNET_CSUM_KEPT);
+
+	/* The GPE header says IPv4 is next, not an Ethernet frame */
+	EXPECT_EQ(vnet_csum_tnl_fate(self, 4790, vnet_csum_vxlan_gpe,
+				     sizeof(vnet_csum_vxlan_gpe), true, 3000),
+		  -EINVAL);
+
+	/* A tunnel in the tunnel: segmentation would leave the lengths of
+	 * the one in between as they are
+	 */
+	EXPECT_EQ(vnet_csum_tnl_fate(self, 4789, vnet_csum_vxlan_vxlan,
+				     sizeof(vnet_csum_vxlan_vxlan), true, 3000),
+		  -EINVAL);
+
+	/* Neither VXLAN nor GENEVE: nothing says where the inner header
+	 * is, and the offsets agree with the frame
+	 */
+	EXPECT_EQ(vnet_csum_tnl_fate(self, 4789, vnet_csum_vxlan_oam,
+				     sizeof(vnet_csum_vxlan_oam), true, 3000),
+		  VNET_CSUM_KEPT);
+	EXPECT_EQ(vnet_csum_tnl_fate(self, 6081, vnet_csum_geneve_oam,
+				     sizeof(vnet_csum_geneve_oam), true, 3000),
+		  VNET_CSUM_KEPT);
+	EXPECT_EQ(vnet_csum_tnl_fate(self, 6080, vnet_csum_gue,
+				     sizeof(vnet_csum_gue), false, 3000),
+		  VNET_CSUM_KEPT);
+	EXPECT_EQ(vnet_csum_tnl_fate(self, 53, zero, sizeof(zero), true, 3000),
+		  VNET_CSUM_KEPT);
+}
+
+TEST_F(tun_vnet_csum, tnl_not_gso)
+{
+	static const uint8_t zero[8];
+
+	EXPECT_EQ(vnet_csum_tnl_fate(self, 4789, vnet_csum_vxlan,
+				     sizeof(vnet_csum_vxlan), true, 64),
+		  VNET_CSUM_KEPT);
+	EXPECT_EQ(vnet_csum_tnl_fate(self, 6081, vnet_csum_geneve,
+				     sizeof(vnet_csum_geneve), true, 64),
+		  VNET_CSUM_KEPT);
+	EXPECT_EQ(vnet_csum_tnl_fate(self, 8472, vnet_csum_vxlan,
+				     sizeof(vnet_csum_vxlan), true, 64),
+		  VNET_CSUM_KEPT);
+	EXPECT_EQ(vnet_csum_tnl_fate(self, 4789, vnet_csum_geneve,
+				     sizeof(vnet_csum_geneve), true, 64),
+		  VNET_CSUM_KEPT);
+	EXPECT_EQ(vnet_csum_tnl_fate(self, 4789, vnet_csum_vxlan_gpe,
+				     sizeof(vnet_csum_vxlan_gpe), false, 64),
+		  VNET_CSUM_KEPT);
+
+	/* Not GSO, and nothing says where the inner header is */
+	EXPECT_EQ(vnet_csum_tnl_fate(self, 4789, vnet_csum_vxlan_oam,
+				     sizeof(vnet_csum_vxlan_oam), true, 64),
+		  VNET_CSUM_DONE);
+	EXPECT_EQ(vnet_csum_tnl_fate(self, 53, zero, sizeof(zero), true, 64),
+		  VNET_CSUM_DONE);
+}
+
+/* NSH on a device without an Ethernet header: only the protocol in
+ * struct tun_pi says that the packet starts with NSH.
+ */
+FIXTURE(tun_vnet_nsh)
+{
+	char ifname[IFNAMSIZ];
+	int fd;
+	int psock;
+};
+
+FIXTURE_SETUP(tun_vnet_nsh)
+{
+	if (unshare(CLONE_NEWNET))
+		SKIP(return, "Cannot create network namespace: %s",
+		     strerror(errno));
+
+	memset(self->ifname, 0, sizeof(self->ifname));
+	self->fd = tun_open(self->ifname, IFF_TUN | IFF_VNET_HDR, 0, 0, NULL);
+	ASSERT_GE(self->fd, 0);
+
+	self->psock = vnet_csum_psock(self->ifname);
+	ASSERT_GE(self->psock, 0);
+}
+
+FIXTURE_TEARDOWN(tun_vnet_nsh)
+{
+	if (self->psock >= 0)
+		close(self->psock);
+	if (self->fd >= 0)
+		close(self->fd);
+}
+
+/* RFC 8300 2.2: MD type 2 without metadata, next protocol IPv4 */
+static const uint8_t vnet_csum_nsh[] = { 0, 0x02, 0x02, 0x01, 0, 0, 1, 255 };
+
+TEST_F(tun_vnet_nsh, tcp)
+{
+	struct tun_pi pi = { .proto = htons(ETH_P_NSH) };
+	uint8_t frame[VNET_CSUM_MAX_FRAME] = { 0 };
+	struct virtio_net_hdr vh = { 0 };
+	int len;
+
+	memcpy(frame, vnet_csum_nsh, sizeof(vnet_csum_nsh));
+	len = sizeof(vnet_csum_nsh);
+	len += build_tcpv4_csum_packet(frame + len, 64);
+
+	vh.flags = VIRTIO_NET_HDR_F_NEEDS_CSUM;
+	vh.csum_start = sizeof(vnet_csum_nsh) + sizeof(struct iphdr);
+	vh.csum_offset = offsetof(struct tcphdr, check);
+	EXPECT_EQ(vnet_csum_fate(self->fd, self->psock, &pi, &vh, sizeof(vh),
+				 frame, len),
+		  VNET_CSUM_KEPT);
+
+	vh.csum_start += 4;
+	EXPECT_EQ(vnet_csum_fate(self->fd, self->psock, &pi, &vh, sizeof(vh),
+				 frame, len),
+		  VNET_CSUM_DONE);
+}
+
+TEST_F(tun_vnet_nsh, tcp_gso)
+{
+	struct tun_pi pi = { .proto = htons(ETH_P_NSH) };
+	uint8_t frame[VNET_CSUM_MAX_FRAME] = { 0 };
+	struct virtio_net_hdr vh = { 0 };
+	int len;
+
+	memcpy(frame, vnet_csum_nsh, sizeof(vnet_csum_nsh));
+	len = sizeof(vnet_csum_nsh);
+	len += build_tcpv4_csum_packet(frame + len, 3000);
+
+	vh.flags = VIRTIO_NET_HDR_F_NEEDS_CSUM;
+	vh.gso_type = VIRTIO_NET_HDR_GSO_TCPV4;
+	vh.gso_size = 1000;
+	vh.csum_start = sizeof(vnet_csum_nsh) + sizeof(struct iphdr);
+	vh.csum_offset = offsetof(struct tcphdr, check);
+	EXPECT_EQ(vnet_csum_fate(self->fd, self->psock, &pi, &vh, sizeof(vh),
+				 frame, len),
+		  VNET_CSUM_KEPT);
+
+	/* A GSO packet cannot be completed: it is dropped */
+	vh.csum_start += 4;
+	EXPECT_EQ(vnet_csum_fate(self->fd, self->psock, &pi, &vh, sizeof(vh),
+				 frame, len),
+		  -EINVAL);
+}
+
+/* A packet socket on teql0.  The device has no header_ops and a
+ * hard_header_len of LL_MAX_HEADER: a frame shorter than that plus 40
+ * bytes is sent with its network header at 0, while the slave reads it
+ * from its own link layer header on.  The checksum request of such a
+ * frame is not one to keep, and has to be completed before anything
+ * looks at the frame.
+ *
+ * teql0 has no checksum offload, so its transmit path completes what is
+ * still asked for: the slave cannot tell.  The egress hook of teql0 can.
+ * A filter there drops the frames whose checksum field still holds what
+ * the sender put in it, and the test looks for the frame on the slave, a
+ * tap that is read from its file descriptor.
+ */
+#define VNET_TEQL_CSUM_SEED 0xbeef
+
+FIXTURE(tun_vnet_teql)
+{
+	char ifname[IFNAMSIZ];
+	int fd;
+	int psock;
+};
+
+FIXTURE_SETUP(tun_vnet_teql)
+{
+	struct sockaddr_ll sll = {
+		.sll_family = AF_PACKET,
+		.sll_protocol = htons(ETH_P_IP),
+	};
+	int flags = IFF_TAP | IFF_NO_PI | IFF_VNET_HDR;
+	int one = 1;
+
+	self->fd = -1;
+	self->psock = -1;
+
+	/* teql0 is in the initial network namespace only */
+	sll.sll_ifindex = if_nametoindex("teql0");
+	if (!sll.sll_ifindex)
+		SKIP(return, "No teql0 device (CONFIG_NET_SCH_TEQL)");
+
+	memset(self->ifname, 0, sizeof(self->ifname));
+	self->fd = tun_open(self->ifname, flags, 0, 0, NULL);
+	ASSERT_GE(self->fd, 0);
+	ASSERT_EQ(fcntl(self->fd, F_SETFL, O_NONBLOCK), 0);
+
+	ASSERT_EQ(tc_qdisc_add(self->ifname, "teql0", TC_H_ROOT, 0), 0);
+	ASSERT_EQ(tc_qdisc_add("teql0", "clsact", TC_H_CLSACT,
+			       TC_H_MAKE(TC_H_CLSACT, 0)), 0);
+	ASSERT_EQ(tc_egress_drop_u16("teql0", sizeof(struct iphdr) +
+				     offsetof(struct tcphdr, check),
+				     VNET_TEQL_CSUM_SEED), 0);
+	ASSERT_EQ(dev_set_up("teql0", true), 0);
+
+	self->psock = socket(AF_PACKET, SOCK_RAW, htons(ETH_P_IP));
+	ASSERT_GE(self->psock, 0);
+	ASSERT_EQ(setsockopt(self->psock, SOL_PACKET, PACKET_VNET_HDR, &one,
+			     sizeof(one)), 0);
+	ASSERT_EQ(bind(self->psock, (struct sockaddr *)&sll, sizeof(sll)), 0);
+}
+
+FIXTURE_TEARDOWN(tun_vnet_teql)
+{
+	if (self->psock >= 0)
+		close(self->psock);
+	if (self->fd >= 0) {
+		dev_set_up("teql0", false);
+		tc_qdisc_del("teql0", TC_H_CLSACT, TC_H_MAKE(TC_H_CLSACT, 0));
+		close(self->fd);
+	}
+}
+
+/* Send @len bytes that start with IPv4 and TCP through teql0, asking for
+ * the TCP checksum.  Returns 1 if the frame reached the slave, 0 if not,
+ * or the negative errno of the send: ENOBUFS is how the socket reports
+ * the drop at the egress hook.
+ */
+static int vnet_teql_send(FIXTURE_DATA(tun_vnet_teql) * self, int len)
+{
+	uint8_t pkt[sizeof(struct virtio_net_hdr) + VNET_CSUM_MAX_FRAME];
+	uint8_t rcv[sizeof(struct virtio_net_hdr) + VNET_CSUM_MAX_FRAME];
+	struct virtio_net_hdr *vh = (void *)pkt;
+	uint8_t *frame = pkt + sizeof(*vh);
+	struct tcphdr *tcph;
+	int payload_len, ret, i;
+
+	payload_len = len - sizeof(struct iphdr) - sizeof(struct tcphdr);
+	memset(pkt, 0, sizeof(pkt));
+	build_tcpv4_csum_packet(frame, payload_len);
+	tcph = (void *)(frame + sizeof(struct iphdr));
+	tcph->check = htons(VNET_TEQL_CSUM_SEED);
+	vh->flags = VIRTIO_NET_HDR_F_NEEDS_CSUM;
+	vh->csum_start = sizeof(struct iphdr);
+	vh->csum_offset = offsetof(struct tcphdr, check);
+
+	if (send(self->psock, pkt, sizeof(*vh) + len, 0) < 0)
+		return -errno;
+
+	for (i = 0; i < MAX_RETRIES; i++) {
+		ret = read(self->fd, rcv, sizeof(rcv));
+		if (ret < 0) {
+			if (errno != EAGAIN)
+				return -errno;
+			usleep(TIMEOUT_USEC / 10);
+			continue;
+		}
+		if (ret == (int)sizeof(*vh) + len &&
+		    !memcmp(rcv + sizeof(*vh), frame, sizeof(struct iphdr)))
+			return 1;
+	}
+
+	return 0;
+}
+
+TEST_F(tun_vnet_teql, short_frame)
+{
+	int hlen = sizeof(struct iphdr) + sizeof(struct tcphdr);
+
+	/* Below hard_header_len the socket refuses the frame: find it */
+	while (hlen < 512 && vnet_teql_send(self, hlen) == -EINVAL)
+		hlen += 4;
+	ASSERT_LT(hlen, 512);
+
+	EXPECT_EQ(vnet_teql_send(self, hlen), 1);
+	EXPECT_EQ(vnet_teql_send(self, hlen + 20), 1);
+	EXPECT_EQ(vnet_teql_send(self, hlen + 39), 1);
+}
+
 TEST_HARNESS_MAIN
diff --git a/tools/testing/selftests/net/tuntap_helpers.h b/tools/testing/selftests/net/tuntap_helpers.h
index 6fa213f4d5d1..6aa05e368cb8 100644
--- a/tools/testing/selftests/net/tuntap_helpers.h
+++ b/tools/testing/selftests/net/tuntap_helpers.h
@@ -20,6 +20,7 @@
 #include "rt-addr-user.h"
 #include "rt-neigh-user.h"
 #include "rt-link-user.h"
+#include "tc-user.h"
 
 #define GENEVE_HLEN 8
 #define PKT_DATA 0xCB
@@ -215,6 +216,115 @@ static inline int ip_link_del(const char *dev)
 	return ret;
 }
 
+static inline int tc_qdisc_add(const char *dev, const char *kind,
+			       __u32 parent, __u32 handle)
+{
+	struct tc_newqdisc_req *req;
+	struct ynl_sock *ys;
+	int ret = -1;
+
+	ys = ynl_sock_create(&ynl_tc_family, NULL);
+	if (!ys)
+		return -1;
+
+	req = tc_newqdisc_req_alloc();
+	if (!req)
+		goto err_req_alloc;
+
+	tc_newqdisc_req_set_nlflags(req, NLM_F_REQUEST | NLM_F_CREATE |
+					 NLM_F_EXCL);
+	req->_hdr.tcm_ifindex = if_nametoindex(dev);
+	req->_hdr.tcm_parent = parent;
+	req->_hdr.tcm_handle = handle;
+	tc_newqdisc_req_set_kind(req, kind);
+
+	ret = tc_newqdisc(ys, req);
+	tc_newqdisc_req_free(req);
+err_req_alloc:
+	ynl_sock_destroy(ys);
+	return ret;
+}
+
+static inline int tc_qdisc_del(const char *dev, __u32 parent, __u32 handle)
+{
+	struct tc_delqdisc_req *req;
+	struct ynl_sock *ys;
+	int ret = -1;
+
+	ys = ynl_sock_create(&ynl_tc_family, NULL);
+	if (!ys)
+		return -1;
+
+	req = tc_delqdisc_req_alloc();
+	if (!req)
+		goto err_req_alloc;
+
+	tc_delqdisc_req_set_nlflags(req, NLM_F_REQUEST);
+	req->_hdr.tcm_ifindex = if_nametoindex(dev);
+	req->_hdr.tcm_parent = parent;
+	req->_hdr.tcm_handle = handle;
+
+	ret = tc_delqdisc(ys, req);
+	tc_delqdisc_req_free(req);
+err_req_alloc:
+	ynl_sock_destroy(ys);
+	return ret;
+}
+
+/* Drop, at the egress hook of @dev, every frame that has the 16 bits
+ * @val at @off bytes from its network header.  @off is a multiple of 4,
+ * and @dev has a clsact qdisc.
+ */
+static inline int tc_egress_drop_u16(const char *dev, int off, __u16 val)
+{
+	char buf[sizeof(struct tc_u32_sel) + sizeof(struct tc_u32_key)] = { 0 };
+	struct tc_gact gact = { .action = TC_ACT_SHOT };
+	struct tc_u32_sel *sel = (void *)buf;
+	struct tc_newtfilter_req *req;
+	struct tc_act_attrs *acts;
+	struct ynl_sock *ys;
+	int ret = -1;
+
+	ys = ynl_sock_create(&ynl_tc_family, NULL);
+	if (!ys)
+		return -1;
+
+	req = tc_newtfilter_req_alloc();
+	if (!req)
+		goto err_req_alloc;
+
+	/* The request numbers the actions from 0 and the kernel reads them
+	 * from 1: the first one is left empty.
+	 */
+	acts = calloc(2, sizeof(*acts));
+	if (!acts)
+		goto err_acts_alloc;
+	tc_act_attrs_set_kind(&acts[1], "gact");
+	tc_act_attrs_set_options_gact_parms(&acts[1], &gact, sizeof(gact));
+
+	sel->flags = TC_U32_TERMINAL;
+	sel->nkeys = 1;
+	sel->keys[0].mask = htonl(0xffff0000);
+	sel->keys[0].val = htonl((__u32)val << 16);
+	sel->keys[0].off = off;
+
+	tc_newtfilter_req_set_nlflags(req, NLM_F_REQUEST | NLM_F_CREATE |
+					   NLM_F_EXCL);
+	req->_hdr.tcm_ifindex = if_nametoindex(dev);
+	req->_hdr.tcm_parent = TC_H_MAKE(TC_H_CLSACT, TC_H_MIN_EGRESS);
+	req->_hdr.tcm_info = TC_H_MAKE(1 << 16, htons(ETH_P_ALL));
+	tc_newtfilter_req_set_kind(req, "u32");
+	tc_newtfilter_req_set_options_u32_sel(req, buf, sizeof(buf));
+	__tc_newtfilter_req_set_options_u32_act(req, acts, 2);
+
+	ret = tc_newtfilter(ys, req);
+err_acts_alloc:
+	tc_newtfilter_req_free(req);
+err_req_alloc:
+	ynl_sock_destroy(ys);
+	return ret;
+}
+
 static inline size_t build_eth(uint8_t *buf, uint16_t proto, unsigned char *src,
 			       unsigned char *dest)
 {
-- 
2.54.0 (Apple Git-157)

