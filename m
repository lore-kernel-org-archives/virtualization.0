Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432766;
	b=kePKv5VZSKKcP6u5+D5qYaArxi1B8QeuuvHfvRY54a45nr7tly1EvdxHOpTsJeNOIFlX
	 IFSkkesNNFCeaixYdgU8d3qVydIlhK4eNnVpMJsPiFUAkoMyLSERLa9+JhwhRfHGKDzzU
	 671wzMjtFpf+4Ws1RLsm185Q0ORpQSCpdB4FLxNZPByuiiAfZsMRlcnDvkynabOJVBgvX
	 lmdqrHh+rS8Bl0kUmRpQgd4PKTl41I/zM3VQ9So/hbcULtOjJoYpZ9l/D6YaWJR6tg+X+
	 B6o0qxQnUfbg0NhOSK4RR1ZClvkoO6tmoHEVvOiTj6kFPRYCp/3W/Vk0QphOeAqK4rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432766;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pyVbClbREeWTetw3WclPEe4M5nAqiywzsGDFpGgqc1g=;
	b=df+988YgudpZclSv6MpB3VVmKy2nZhuQQFhcJKniaG/8J/1YOxnmCVIKs180/ORDnrlR
	 zdQy7PbfcYCRqESQym3tFH0npvtoeOh8nvuY/BZnDG+IGs4kL7DbW8f6hZwJlMGx/bhn4
	 FAHA24B0IVSIIYp1U57jmVIPGYZiD1CJiHM1rM/oDm8mjfadCtCM+7OgUs6i0nG2ZJeih
	 qWXYrX1QT2+OSKZum0sPE7uUl3uemNbhygxtCabM8qx9iqTQgiFWH0+3/fDiJj/EYocu6
	 wtuXcEJ0Ffvn+34hSiONHEIkbWI4aSzI6oLHwu1gluLJDxNkgGIvAkR35fcK5iy8m2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=F2t342hF;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8AB97606A31D
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 14:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AB97606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=F2t342hF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=F2t342hFIgPt/DaXN6vA3cuFb0RKn/m+FwXC1XC6ZJfVc//9NotK2JWKqlhRTFV++8a/18vmSRVJ9
	 5KeeSNrdSdzkn28zu6DCz2CRVz++uLPKAvtAbgsIKUI1HOxrjV4Y0zcRtBE3vZzE75IzyFej6BRebd
	 /lp4tTo2vd4fA2qw=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app09-12009 (RichMail) with SMTP id 2ee96b22a5b4855-18399;
	Wed, 16 Dec 2026 22:52:40 +0800 (CST)
X-RM-TRANSID:2ee96b22a5b4855-18399
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr05-12005 (RichMail) with SMTP id 2ee56b22a5b604e-8e9c6;
	Wed, 16 Dec 2026 22:52:40 +0800 (CST)
X-RM-TRANSID:2ee56b22a5b604e-8e9c6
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
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3 3/3] virtio_net: keep the XDP program across suspend
Date: Wed, 16 Dec 2026 06:52:36 -0800
Message-ID: <20261216145238.10339-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-270202@kernel.org>
References: <20261214082314.15115-4-yanhaishuang@cmss.chinamobile.com> <sashiko-outbox-270202@kernel.org>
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

Most of these need an XDP attach or detach while the device is frozen.
Freeze and restore only run during system sleep, after user space has
been frozen and before it is thawed, so that needs a link release that
was already queued on a work item when the system went to sleep.

On Tue, Dec 15, 2026 at 08:26:29AM +0000, sashiko-bot@kernel.org wrote:
> - [Medium] virtio_net: restore error paths drop XDP without resetting
>   driver XDP state
> - [Medium] virtio_net: virtnet_xdp_set() frozen_xdp_prog guard allows
>   UAF on freed queues

The queues were already freed in these states before this patch: after
a failed restore, or while suspended with no program kept. A failed
restore also leaves the device unusable anyway.

> - [Medium] virtio_net: virtnet_restore_up() enables XDP before
>   virtnet_set_queues()

The device is attached and opened before virtnet_set_queues() too, so
normal TX has the same short window. This patch does not change the
order.

> - [Low] virtio_net: virtnet_restore_xdp() skips clearing guest offloads
>   after reset

This is part of the guest offloads not being sent again after a reset,
which predates this patch. I plan to fix that in a separate patch.

> - [Medium] virtio_net: virtnet_freeze() rtnl gap races xdp detach with
>   virtnet_xdp_xmit()
> - [Medium] virtio_net: RTNL gap in virtnet_restore_up() deadlocks
>   napi_disable()

These need that detach from a work item during system sleep. If the
maintainers want them closed, I can clear the queues' program under the
same rtnl section in v4.


