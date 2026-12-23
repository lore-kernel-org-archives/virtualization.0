Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019338;
	b=Hku9CBJvpL+503C+evbVbuVHpzE9cl7gCPrFjqQ0PVRrh/+iP+xh+P6KqgaVQp+HZB22
	 NyXw2bwdYnnfMQ3VyftmqKyaEU2sXs87bfWh63d1xKFU+IRfRGxgXvkWbD9YSMCJ71GKg
	 AYwXuKST2rKRpm3kfFWoWMiNgBQ0iB5mDARvU3cGyWF1m1AegGA1jCMfFd599/BdENv3B
	 fBXhSRZmOiHwi4HQ69jagXc6Uylv+byMpoUlSgv69VqGjm8FnR1AXi95ieWLO8Mpyh0Zn
	 ax9WC3i0gSR3bAbrSFOodU6dAFGHe9cYb1IXnet5mrAH2uNSiKAc34GNltkmR1M0TrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019338;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5Suka1pymGg+mzhS0nGZkE8GlRqgxHgSLLBWDH0zFCY=;
	b=Hkul8lwK717J57CngxPrzpvaQfrerqd2z4c2dIfIxMLHz+RSklkCldH+LKrwBBenRxuZ
	 63FZIuHe4Xje44mL+qxM2n/+GPnrEbK2BPs1pZQb1EAwUTztRybfKk+R2W0eRZwJGfIbg
	 TIBtFckjF85og2f/X2dVwcVwu7h3Idysa6M11kjTVQOufxt2jA5D/W2Pu8Q2fle+jmpsB
	 NeqvGeKg4w1aRK1tY7nXzwj3AvdLrxyJ3ucslnFKh7NMKGmu7JYWyu7jwPfPyU35bEZKR
	 Jgo2aZo+/0gAD8+1Hol5TNcFCbuUQCeyLYjh35PrbVOkRqCejVg/NwnKllAtzpeqJ9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=k6cWkSh+;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 01691606A31A
	for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 09:48:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01691606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=k6cWkSh+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=k6cWkSh+SQ9LmqTycZkXbBu+/jFpciD0WjuEXUKPIlt+2TKIRsoQ8GXzc18SXoJSBjgkJNLsKNX/Z
	 EWEVl6Z8dTrp2sbNgjcCGDfoxrvCeRkmShp9qi75cmFWIAw1UyA8CEVz5XtBjEDQ2FKBPGzHSmJMDF
	 p+OxcnCdvArIbpDg=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app03-12003 (RichMail) with SMTP id 2ee36b2b98fe4cd-1c972;
	Wed, 23 Dec 2026 17:48:49 +0800 (CST)
X-RM-TRANSID:2ee36b2b98fe4cd-1c972
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr10-12010 (RichMail) with SMTP id 2eea6b2b98f82a5-808cf;
	Wed, 23 Dec 2026 17:48:48 +0800 (CST)
X-RM-TRANSID:2eea6b2b98f82a5-808cf
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: sashiko-bot@kernel.org
Cc: netdev@vger.kernel.org,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Kees Cook <kees@kernel.org>,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v4 2/3] virtio_net: restore the VLAN filter table on resume
Date: Wed, 23 Dec 2026 01:48:39 -0800
Message-ID: <20261223094841.5899-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-281650@kernel.org>
References: <20261220130103.12506-1-yanhaishuang@cmss.chinamobile.com> <20261220130103.12506-3-yanhaishuang@cmss.chinamobile.com> <sashiko-outbox-281650@kernel.org>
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

> [Severity: Medium]
> Can embedding this 512-byte bitmap in struct virtnet_info push the
> alloc_netdev_mqs() allocation past PAGE_SIZE and break RSS DMA?

[ ... ]

> Allocating active_vlans via bitmap_zalloc() when VIRTIO_NET_F_CTRL_VLAN is
> negotiated avoids growing netdev_priv() past PAGE_SIZE, and moving
> rss_trailer to a kmalloc buffer like commit 12e571693837 ("virtio_net:
> split out ctrl buffer") did for vi->ctrl removes the underlying hazard.

Done in v5: active_vlans is allocated at probe when VIRTIO_NET_F_CTRL_VLAN
is negotiated, so struct virtnet_info does not grow. Moving rss_trailer out
is a separate, pre-existing issue and is left for another patch.

> [Severity: Low]
> Should virtnet_restore_vlans() stop looping if vi->cvq is broken or
> allocation fails?

[ ... ]

> Allocating _vid once before the loop and breaking out on -ENOMEM or
> virtqueue_is_broken(vi->cvq) would avoid the repeated allocations and
> warning storm.

Done in v5: the buffer is allocated once and the loop stops when the
control queue is broken.


