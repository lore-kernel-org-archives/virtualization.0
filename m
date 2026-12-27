Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798338549;
	b=11TvAvva1awlBuYHj6rGkH+hq891cqM+selQu4rc+FOodfRRxYrSsea9A3EJqicrDCYt
	 YdPIGQPQTUkbX3/9WJgPqGbw+XsebgGfvb5EqctIyG5etBE4yZztBlrFvQgy1xcEPZvIE
	 7AYSyj2TOGwV8r4y1rKZrB9rGq7GiL9cwOXhiI7bgA1r2Q2fpbT8aj5NiCqJKElEroRD4
	 8W7nDitaQQP0S4nJXrkkyUN2y9KZfJgzd8irQ6w17LGCBbyc3QKju868/8eYg3BLT3EdL
	 k6dzy8IWdMa78Kii0CiVl4iPBTiMfSe7JWXFBhTKsDzxQJf6ICc+lA231J0VTpX8sXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798338549;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+Bpr0E5Dq4EKvPs+DXfEhF0Z5zCqq3ykvbhPe+owxNo=;
	b=BhtnQYbQbAl3b72iKlfXPc0Z08QkGaKo50JlMd2XtIWFAoGB/5c4jIScVuUcPVCrTinT
	 g8Gs0RpwKHr+UOdBwj42LFMhgkrPJT96fI7UDIb19J0prQ/Mt/yRVpprgleQ+Hu3kuICO
	 /vycvo5m5B7nzHFqGrjs4g6ooV94IGcnB0nxfzjt75wxa94Ot0mI1JCtpQZ8bePkCY/CT
	 BTq4ni6DXSvVhaWF29xVcp9ZGcdH/dkLtkaBiHzmNRrkZ8Zdt5RGEpsdZWHwEmE5AH79i
	 3PNS30YQfyA0XnKYxu1fJBLPpKr3n5b77HYx4jQBTxw8PJDJcNPDspAOh46LZfHH/BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=v89UtaIZ;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9B74A606A322
	for <virtualization@lists.linux.dev>; Sun, 27 Dec 2026 02:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B74A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=v89UtaIZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=v89UtaIZJD8+KuEj4nTnICfUENkNzIOcHt2FmfC0mdj9+mOJDdAsqiZW4uxoiaudBhodsanU5R8l5
	 WSRctmO7JsvgwecIFYGBO5paPduXe0ywdxdTfrIwzh6VgjMKNvJ5FfP/ZVUmXhXttCkXdDQzSq7rbF
	 r6DsnsDB1HSWntzA=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app04-12004 (RichMail) with SMTP id 2ee46b3077e9f03-0eb28;
	Sun, 27 Dec 2026 10:28:59 +0800 (CST)
X-RM-TRANSID:2ee46b3077e9f03-0eb28
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr05-12005 (RichMail) with SMTP id 2ee56b3077e4b86-1193f;
	Sun, 27 Dec 2026 10:28:59 +0800 (CST)
X-RM-TRANSID:2ee56b3077e4b86-1193f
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
	Jiaming Fan <fan.jiaming@hotmail.com>,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v6 0/3] virtio_net: restore the receive filters and XDP on resume
Date: Sat, 26 Dec 2026 18:28:49 -0800
Message-ID: <20261227022852.12286-1-yanhaishuang@cmss.chinamobile.com>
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
restores the default MAC address and empties the VLAN filter table, and
the driver drops an attached XDP program. Patch 1 restores the MAC, patch
2 the VLAN table, patch 3 keeps the XDP program and AF_XDP pools.

Patch 3 is a new approach. v2-v5 saved the program aside and guarded each
path that could reach the freed queue arrays; now the arrays are kept.

Tested with KASAN and lockdep, s2idle on arm64 (TCG), S3 and hibernation
on x86 (KVM): MAC, VLAN, bridge VLAN filtering, XDP_DROP/PASS/TX, AF_XDP
zero-copy traffic, XDP_REDIRECT into the device during 16 suspend cycles,
and removing the program and the AF_XDP pool after a failed restore. The
virtio_net selftest passes. Only tested with QEMU's virtio-net.

After a failed restore, another suspend still hangs, as before. Jiaming
Fan's patch [1] fixes that. It touches the same code; I ported it on top
of this series and tested both together.

The issues were found with the help of an AI coding assistant.

[1] https://lore.kernel.org/netdev/OS3PR01MB10251117FA7F17F9A35C844D4E7512@OS3PR01MB10251.jpnprd01.prod.outlook.com/

v6:
- patch 2: restore before taking RTNL, one warning instead of one per VLAN
  ID, plain kfree() (Sashiko).
- patch 3: keep the queue arrays; wait for running ndo_xdp_xmit() calls
  before deleting the virtqueues (Sashiko); also fixes AF_XDP.
- Rebased.
v5: https://lore.kernel.org/netdev/20261223093744.5708-1-yanhaishuang@cmss.chinamobile.com/
v4: https://lore.kernel.org/netdev/20261220130103.12506-1-yanhaishuang@cmss.chinamobile.com/
v3: https://lore.kernel.org/netdev/20261214082314.15115-1-yanhaishuang@cmss.chinamobile.com/
v2: https://lore.kernel.org/netdev/20261212140643.47640-1-yanhaishuang@cmss.chinamobile.com/
v1: https://lore.kernel.org/netdev/20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com/

Haishuang Yan (3):
  virtio_net: restore the MAC address on resume
  virtio_net: restore the VLAN filter table on resume
  virtio_net: keep the XDP program across suspend

 drivers/net/virtio_net.c | 249 +++++++++++++++++++++++++++++----------
 1 file changed, 188 insertions(+), 61 deletions(-)


base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
-- 
2.43.0



