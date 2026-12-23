Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018715;
	b=jGHVEfuW1jhUtKXLCacrXQ4h3+cJMD3JoTDdLaeGVh8vAKLNFR85PccGsbd8aobZ4HdX
	 6KVqFAMoVCJcre7KTn9fhDgrPO6Bltbo1hbbtGnwaD21PC1j/m3AILL6zTV4T2HWp9ZTX
	 tHgyyIwQutcqbGX6v52x5/VD3onkodpr7petd3ij+glUqNVBKL3eKLICyYWpHXbKCI3ZP
	 OSUL1dJAQne/VelkTrTnSwDAH+d1xgBkCmPhXR/SSnYJX9L8ZmuW0Ea1K/uoTmRUdZzMf
	 Cy1liMlukjTDo/09Up1fZjVioQEaiMJx6FkxeN3MeHXEC4G7+E2XOLzFknInhBDzHzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018715;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BEZ9fVM2XVdhMB5RFxZ9Aab4OiEQHYLwnwMQfoMoINc=;
	b=Fci4LnKzwRwWvWM5qlmR77/3navekiH2YPoMOA4Dh3NsouyTugMNnxTMm5CTReVVPUi6
	 x8EqTae2Mg/TrIphNhU2n1u2GArn14xibbfxQQNMUkABxJ2cK6FhacrdgNRGEhIRzzUeW
	 gDV6IhX+srL+z+X7O0JbDktgQ2eky7pQoSP6bPwmi4oBEgOMdQZcSIOlbDPDs8ltQ4+at
	 q+x4NXGKsUANd6ZopKOTbldTSu9ej0yWXFryMwHK3y4k5SeMFpe5eyRmeQzPXX4zrLzJD
	 gUui1cCwcAS2mQlBTXh20N/Oakpp38F/Cf2a6mAbfYsp1CJHTl773d05VkJTwwecWQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=qQUYKWiC;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DA891606A339
	for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 09:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA891606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=qQUYKWiC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=qQUYKWiCc8LewKqUX31UlViBb0N1cwtnpkxhFh1AqGhm23sHuyWmMMTtEzrKfhDU6qyp+ye13k/Py
	 Fpu8haZayJ1rrnA0MU0skb4ju9vPPQJHCR4/7N6kU3WEBqHPQJishP/CKE3Pb1/tOdOCkTMAdiV0Ms
	 bySDjqlS3uWh4glo=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app06-12006 (RichMail) with SMTP id 2ee66b2b966804d-1c76a;
	Wed, 23 Dec 2026 17:37:47 +0800 (CST)
X-RM-TRANSID:2ee66b2b966804d-1c76a
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr10-12010 (RichMail) with SMTP id 2eea6b2b9665cbf-802d6;
	Wed, 23 Dec 2026 17:37:47 +0800 (CST)
X-RM-TRANSID:2eea6b2b9665cbf-802d6
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: netdev@vger.kernel.org
Cc: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Kees Cook <kees@kernel.org>,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v5 0/3] virtio_net: restore the receive filters and XDP on resume
Date: Wed, 23 Dec 2026 01:37:41 -0800
Message-ID: <20261223093744.5708-1-yanhaishuang@cmss.chinamobile.com>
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
and a VLAN-filtering bridge each got 0/5 ARP replies; with them, 5/5.
XDP_DROP keeps dropping and XDP_TX keeps forwarding after resume, at 1 and
4 queue pairs, and rx-gro-hw can be turned off after a detach. The restore
error paths and an XDP command while suspended (needs
CONFIG_SUSPEND_FREEZER=n) were not tested.

The issues were found with the help of an AI coding assistant.

v5:
- patch 2: allocate the VLAN bitmap at probe instead of embedding it in
  struct virtnet_info; stop restoring when the control queue breaks
  (Sashiko).
- patch 3: use netif_device_present() to tell when the queues are gone,
  attach the device and release the program on restore failure under
  RTNL, refuse ndo_xdp_xmit() while detached, clear the offloads whenever
  they are capable (Sashiko).
- Dropped Eugenio's Acked-by on patch 2 and Kees's Tested-by on patches
  2-3, since the code changed.
v4: https://lore.kernel.org/netdev/20261220130103.12506-1-yanhaishuang@cmss.chinamobile.com/
v3: https://lore.kernel.org/netdev/20261214082314.15115-1-yanhaishuang@cmss.chinamobile.com/
v2: https://lore.kernel.org/netdev/20261212140643.47640-1-yanhaishuang@cmss.chinamobile.com/
v1: https://lore.kernel.org/netdev/20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com/

Haishuang Yan (3):
  virtio_net: restore the MAC address on resume
  virtio_net: restore the VLAN filter table on resume
  virtio_net: keep the XDP program across suspend

 drivers/net/virtio_net.c | 192 ++++++++++++++++++++++++++++++++++-----
 1 file changed, 167 insertions(+), 25 deletions(-)


base-commit: 035e8551018552be3eb2fd78c886a0f09d24363e
-- 
2.43.0



