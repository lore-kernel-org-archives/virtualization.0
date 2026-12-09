Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811546;
	b=RyhASuIFmU4zPQNWWhqi97sHGPZz1VtXpM4QktrRJCAWBTO4Tc48iGhynnboh7payeJZ
	 auKBcFhIMBF4Apwq6hzOlRycj51BVl8Dd7KVK9WmJDnVb7xPcX1GZ7oTr3ka02NfqBbO+
	 HrGwJ588GxszPrqM00DInVt9NDG4XeGy7flTDpmnXtNrTcXssRz7FodLQJ5npetlPkooE
	 dyFjfsDKp5wR/SeiN95oEkO0/vtDYjQCClyu2Rur1lKj3z+ZYikxrH7PlCeljkkw6cQQO
	 Ulbae9UcO+wGXPedYrCMtyhdfiLgVjur6hr+S31fp6YzXLs+0fxQc9LMFqFdNmnQjig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811546;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gh6ezY/v1MVzth8bU1xwDQtIM1bNRCJ/tRlEpjSu4dM=;
	b=HnDuPWx7fauzZ0OxXNz2va30OzXh6U2zdBPafzm750fTPYqaQUK0X7HLDcD7V212ixTE
	 WWWKoZYL6h1scCm9gczLZ99GxW7gAbgc8XpCQYlfGPQPBgVTNy4eokq2kVpgjWyGDk8ih
	 vjFCdL2vkTZkjHSuRaB+18uZ/loKCRSWx++C4/rTIHNwMhrnS7YPxy1dDr++sIuDD56nj
	 QHeX2ub2h1QY7H2J7jyQku5H7ENW6JLHLL46v5QUSVxgNI0Tf1gW1gSqa+hC1QdJGqPnt
	 lgGAp4qdlIoB99B9wq+akLSprL0d2g1wyALxbwgu5khcNHOc+/ZiFgFwmMglq9K38TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E6FDC606A33A
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 10:19:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6FDC606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 47D56C9361; Wed,  9 Dec 2026 19:19:04 +0900 (JST)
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
Subject: [PATCH RFC net v13 05/10] team: wait for senders when the device type
 changes
Date: Wed, 09 Dec 2026 19:12:35 +0900
Message-ID: <20261209.rfcv13.71530.5.zakinko@snowrabbit.org>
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

A team device changes its type, header_ops and hard_header_len to
those of the first port added to it, while it stays up.  af_packet
decides from them how to validate the virtio net header of a frame,
without a lock: a frame validated as Ethernet could then be sent
through a port of another type that was just added, with its
checksum offsets never checked against what that port parses.

Write the fields with WRITE_ONCE() for the lockless readers, and
synchronize_net() after the change, before the port is enabled.
af_packet holds the RCU read lock from validation until the frame is
queued, so no sender that saw the old type transmits through the new
port.  A bond closes the device across the change, which waits for
senders already.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 drivers/net/team/team_core.c | 18 +++++++++++++-----
 net/packet/af_packet.c       |  4 ++--
 2 files changed, 15 insertions(+), 7 deletions(-)

diff --git a/drivers/net/team/team_core.c b/drivers/net/team/team_core.c
index 65ac25e97ae3..277c7146ece5 100644
--- a/drivers/net/team/team_core.c
+++ b/drivers/net/team/team_core.c
@@ -2319,13 +2319,14 @@ static void team_setup_by_port(struct net_device *dev,
 {
 	struct team *team = netdev_priv(dev);
 
+	/* Read without locks by af_packet (packet_vnet_hdr_to_skb()). */
 	if (port_dev->type == ARPHRD_ETHER)
-		dev->header_ops	= team->header_ops_cache;
+		WRITE_ONCE(dev->header_ops, team->header_ops_cache);
 	else
-		dev->header_ops	= port_dev->header_ops ?
-				  &team_header_ops : NULL;
-	dev->type = port_dev->type;
-	dev->hard_header_len = port_dev->hard_header_len;
+		WRITE_ONCE(dev->header_ops, port_dev->header_ops ?
+					    &team_header_ops : NULL);
+	WRITE_ONCE(dev->type, port_dev->type);
+	WRITE_ONCE(dev->hard_header_len, port_dev->hard_header_len);
 	dev->needed_headroom = port_dev->needed_headroom;
 	dev->addr_len = port_dev->addr_len;
 	dev->mtu = port_dev->mtu;
@@ -2364,6 +2365,13 @@ static int team_dev_type_check_change(struct net_device *dev,
 	dev_uc_flush(dev);
 	dev_mc_flush(dev);
 	team_setup_by_port(dev, port_dev);
+	/* The device stays up across the change, unlike a bond, which
+	 * closes it.  af_packet decides how to validate a frame from the
+	 * device type and keeps the RCU read lock until the frame is
+	 * queued: wait for such senders before the port is enabled, so
+	 * that none that saw the old type transmits through it.
+	 */
+	synchronize_net();
 	call_netdevice_notifiers(NETDEV_POST_TYPE_CHANGE, dev);
 	return 0;
 }
diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
index 329fdcc7e4d1..1f4f03cd60a0 100644
--- a/net/packet/af_packet.c
+++ b/net/packet/af_packet.c
@@ -2794,8 +2794,8 @@ static int packet_vnet_hdr_to_skb(struct sk_buff *skb,
 				  const struct virtio_net_hdr *vnet_hdr)
 {
 	const struct net_device *dev = skb->dev;
-	/* Neither RTNL nor RCU is held and team changes both on a live
-	 * device: read each once.
+	/* RTNL is not held, and team changes these on a live device
+	 * (team_setup_by_port()): read each once.
 	 */
 	const struct header_ops *ops = READ_ONCE(dev->header_ops);
 	unsigned short type = READ_ONCE(dev->type);
-- 
2.54.0 (Apple Git-157)

