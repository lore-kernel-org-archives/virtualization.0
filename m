Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797771694;
	b=rcBNIauswrHzecmYtrjVA3QNFvq/kIOpJA2GIbJVws43/yjRJzSGI99YTi5fwmOqNObU
	 eFp2aFOMDCL6Jmczv4FJRfNWY5XQ9rSiz+vHkmhtkmjgARkLy8QTuAyEeeAFtNSRlSF0I
	 4HUIxF56bmdq8pA5za7Ea4rkna4ogNVRwcO+wSVlohB8VszDfDq1cwQNdy34rq6xXYWn1
	 W6oIxvzEhzqwdmT/GSDP0nbKGsouwYZJPe87e9IyhzJvCR/0iE1MCF11alCis+Fp7XmxK
	 6IOF7/ya7CZYSRmMgq+Lfkf9q3CbgiXappiXYnrJnwB2atxggubcTxWKM2T8yZDeAsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797771694;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=l58hrJRZ+84sbSUahsUyPpgtPSXUYooTH09Oo1q7XcY=;
	b=GSu7V7B7LkIFTfe2/cVQhZ/G1wGDjlFM6X0BquNSPQT6PYH7EUaOdKYB3i3hqZdOzrXO
	 S7e8+roRmPW67MpbRKN6bRskhqKK1wCKKf9sknA5JyE8aG0rc4tCmxVmR3/fDSRTC10oB
	 mDN2Jo7w17aATQORpdB7ynBwTSQcbfDxLUdEMPc9Qlor7hbHffuqNwfDrstr/UuUesYNf
	 hfkSuwUSHBJHWi+aQMw8iSDxzNsk8fuNscLVl58Vw9GtKQ/Mv2YM+jBHtNrAtjbeK1DJD
	 xSGxW26bJoz0TA9WRA00QHsycv7bpXBqXI+PI+lEUG2ISembTz/kWpG78IYdDnfYwAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=mVtO5bN4;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5C708606A32F
	for <virtualization@lists.linux.dev>; Sun, 20 Dec 2026 13:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C708606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=mVtO5bN4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=mVtO5bN41K04KzQSI23FH5Mb/2jUXlpubevq6xFNHH1VMZQ/cHxCOprJQ9qgnxIxE1OumeJ4yZHMf
	 r/0Rg/GO3JOtldp1fgR6oU1dLgwryMm2CZZvM67lE4L1CAWd+Cdfez3zeC+XVS/e46YdhynW8bEGII
	 S9Uc4KQc9isqtph0=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app01-12001 (RichMail) with SMTP id 2ee16b27d1a1229-0f1b9;
	Sun, 20 Dec 2026 21:01:23 +0800 (CST)
X-RM-TRANSID:2ee16b27d1a1229-0f1b9
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr04-12004 (RichMail) with SMTP id 2ee46b27d18ee6d-ce094;
	Sun, 20 Dec 2026 21:01:22 +0800 (CST)
X-RM-TRANSID:2ee46b27d18ee6d-ce094
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	netdev@vger.kernel.org
Cc: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Kees Cook <kees@kernel.org>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	bpf@vger.kernel.org
Subject: [PATCH net v4 0/3] virtio_net: restore the receive filters and XDP on resume
Date: Sun, 20 Dec 2026 05:01:00 -0800
Message-ID: <20261220130103.12506-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A virtio_net interface can lose traffic after suspend/resume: the reset
restores the default MAC address, empties the VLAN filter table and drops
an attached XDP program, and the driver doesn't put them back. Patch 1
restores the MAC, patch 2 the VLAN table, patch 3 keeps the XDP program.

Tested with s2idle on arm64 (TCG), KASAN and lockdep on, 8021q as a
module. Before the fixes, after resume a new unicast MAC, a VLAN device
and a VLAN-filtering bridge (8021q.ko not loaded) each got 0/5 ARP
replies; with them, 5/5. With XDP_DROP, ping gets 0/5 after resume with
patch 3 (5/5 without), at 1 and 4 queue pairs. v2 was also tested with S3
and hibernation on x86 (KVM); not repeated since. The restore error paths
and a detach while suspended were not tested.

The issues were found with the help of an AI coding assistant.

v4:
- patch 3: Cc: stable, since leaving xdp_queue_pairs set without a
  program after resume lets "ethtool -L" trigger a TX watchdog, block
  further attach, or divide by zero in virtnet_rss_update_by_qpairs()
  (an oops); reported and Tested-by Kees Cook.
- patch 2: move active_vlans to the cold tail of struct virtnet_info, and
  keep restoring the remaining VLAN IDs if one add fails, matching
  ndo_vlan_rx_add_vid() (Sashiko).
- Tested-by: Kees Cook on the series.
v3: https://lore.kernel.org/netdev/20261214082314.15115-1-yanhaishuang@cmss.chinamobile.com/
v2: https://lore.kernel.org/netdev/20261212140643.47640-1-yanhaishuang@cmss.chinamobile.com/
v1: https://lore.kernel.org/netdev/20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com/

Haishuang Yan (3):
  virtio_net: restore the MAC address on resume
  virtio_net: restore the VLAN filter table on resume
  virtio_net: keep the XDP program across suspend

 drivers/net/virtio_net.c | 146 +++++++++++++++++++++++++++++++--------
 1 file changed, 118 insertions(+), 28 deletions(-)


base-commit: 035e8551018552be3eb2fd78c886a0f09d24363e
-- 
2.43.0



