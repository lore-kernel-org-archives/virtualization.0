Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798513917;
	b=WIZC+DtyIe9OrnG7Nxe3RZVNI2du4FolKRsn+YDmn53/oScwSdDhYdYoP09PHr17FDB9
	 yKN5KnCDgLUv4fbGjkWqr+9+GbFWC1uWT8v+Oa7s0LYDIwl1Tx90bLaqYh96WtoQluv6a
	 Nd3/tYLnacRqnFS1K4GDLGy5hrZTiGXU3yylyctsDSBCELdXDuumkET246JFJti/Uoq3B
	 m+W/Xalubzj/0Tda0QdSebEPzT8m65lXotMoYV/kxlDtZzqF2LK3U3GHMugO/ATjV/BUh
	 1/8CcsdtEaRXXRPBpfh9hfyRzdTkishmrrlb6cvky+loqdQNNQMO+ejshJQWvYXoBbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798513917;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+HNsOmlHAuSx7gAJB53dvOhGvm4sozyvslreEw8mFiQ=;
	b=vZ2NwR+XSiup1ZnoFlK2THk3IFkK7uLDkQqd5QcCDHh+gj3yXDtCWekyzUlU9M9Md0hF
	 DhmDjcQkREgJpXx39/Z4m2oJOmqbm/zRJ1HWE7SwrTtUStehUZCPk1oLy4B6ubWxjzGHK
	 yJ980fJrgdjDemathbpD5sjvK8ps4eE+whQozl14McvlyXudccfuti+DuXc1zHJEyOpuM
	 tt65hXJsPtp8fsh/mMBMYI5eFVTr01G3BqIYOgiqA4O6LCQInZHcKVjockPI14aseStZI
	 gBzBTi5ZsJIWSAss1JvELoo3s5OfKHiEt0hyNDYjN3cU0t+S+bKl8rNlNJMPYxteDZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=WILNS40I;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E7CB8606A31F
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 03:11:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7CB8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=WILNS40I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=WILNS40IxZFfDzvNo5NbU3jLXNp80kfEvo5h3fR6uN8Loah5bh6JnFe5Flej1U9o8iczSHrjNLMjk
	 wZ3VmNjt/pTV75uIew0k/qLTxhSK64G6bD/9d6XbyLOG4isRMZUBilxoDd5T8WtXihU3scvutuIlL+
	 Q/UdrFfXhg7K/FVk=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app02-12002 (RichMail) with SMTP id 2ee26b3324f6df5-bab47;
	Tue, 29 Dec 2026 11:11:51 +0800 (CST)
X-RM-TRANSID:2ee26b3324f6df5-bab47
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b3324f2955-96775;
	Tue, 29 Dec 2026 11:11:51 +0800 (CST)
X-RM-TRANSID:2ee76b3324f2955-96775
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: netdev@vger.kernel.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Kees Cook <kees@kernel.org>,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v7 0/2] virtio_net: restore the receive filters on resume
Date: Mon, 28 Dec 2026 19:11:45 -0800
Message-ID: <20261229031147.4958-1-yanhaishuang@cmss.chinamobile.com>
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
restores the default MAC address and empties the VLAN filter table.
Patch 1 restores the MAC address, patch 2 the VLAN table.

The XDP patch of v6 is dropped: it could write past the AF_XDP buffer
array on resume. I will send a reworked version separately.

Tested with KASAN and lockdep, s2idle on arm64 (TCG), S3 and hibernation
on x86 (KVM): MAC, VLAN, 802.1ad, bridge VLAN filtering, legacy devices
and vhost. The virtio_net selftest passes. Only tested with QEMU's
virtio-net.

Patch 1 conflicts with Jiaming Fan's fix [1] in virtnet_restore_up(). If
that goes in first, I will rebase.

The issues were found with the help of an AI coding assistant.

[1] https://lore.kernel.org/netdev/OS3PR01MB1025190F862B9F9BF43E20297E723A@OS3PR01MB10251.jpnprd01.prod.outlook.com/

v7:
- patch 2: also warn if the control virtqueue breaks (Sashiko).
- Drop the XDP patch.
- Rebased, patch 1 is unchanged.
v6: https://lore.kernel.org/netdev/20261227022852.12286-1-yanhaishuang@cmss.chinamobile.com/
v5: https://lore.kernel.org/netdev/20261223093744.5708-1-yanhaishuang@cmss.chinamobile.com/
v4: https://lore.kernel.org/netdev/20261220130103.12506-1-yanhaishuang@cmss.chinamobile.com/
v3: https://lore.kernel.org/netdev/20261214082314.15115-1-yanhaishuang@cmss.chinamobile.com/
v2: https://lore.kernel.org/netdev/20261212140643.47640-1-yanhaishuang@cmss.chinamobile.com/
v1: https://lore.kernel.org/netdev/20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com/

Haishuang Yan (2):
  virtio_net: restore the MAC address on resume
  virtio_net: restore the VLAN filter table on resume

 drivers/net/virtio_net.c | 114 ++++++++++++++++++++++++++++++---------
 1 file changed, 88 insertions(+), 26 deletions(-)


base-commit: 38541e1876059ae879107224d2e9e86d11bb7504
-- 
2.43.0



