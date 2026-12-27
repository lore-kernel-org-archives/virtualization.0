Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798337200;
	b=Ey2WwJgekc4zfOn7nwD3lMNvEIURiiJTROQwoK+t9ftWLA7n4TME9CP+a8k3rEMfqrPA
	 NDRJpjWqBYfUX8FE9bZ8en9w8LzItkggaCKObUVPdxmq3mt/KfwC74PZKgFRV7hRj+3u6
	 RDOvj6EtjIcI1zvbp6hNlXLGXf1K1RWc7aTRk5n+LUEKqqEshDQWlKQStHH4Z8AAz/IdF
	 tIaiFO7vwU+/Pw10UA9Q1+4+ckjRNniYIcR+Z14wq+5GCOxg6WQGeue72o3NPW7YDW8bt
	 lW0dmozgu8c/ju5/SegTlSyo8nWbbv6uPx3kYIvLXM5Jf9EaAFqW2eDHggiBYNHgxFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798337200;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/VpJDOoYgfHYsd9qh58Panr+JYde4C1ug1g1Gfp0ypc=;
	b=H1dCIkQ2KMr6B4pytREriAABOXuSnMStzOAjqgUf10nlw+TAvpXCZI0J9N/bVsyNxBy7
	 q1Im/F+hUI6srahh/n4fdCaHTRKCBs/9W94d5I460VzOD4pEXliFUlk4Qw3RpK56uYTGs
	 tGTKklBD/6nLraeLZmtj2uWcQCG9Q0ABoBKQ/09nD5MCzT/FJMKH0qJXU35wvrdlsUxOI
	 OlGCTc+QkI5/xDU0cWc+35wrXkQAEro8FSifdFRh+Nk2CyEnuUq6M782BA6yUkMIcO6Zp
	 22p7h18UmOjB+ezOGOZt5VY0evhaYPHdNsNNcxEKcNOJFDdOCWgH3xAHzb7VSPo+8ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=U8JpVUBr;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 22E08606A31A
	for <virtualization@lists.linux.dev>; Sun, 27 Dec 2026 02:06:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22E08606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=U8JpVUBr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=U8JpVUBrZYviSh04I5zr/y9XOIwVuxZkDumHxYfVLS3PpXNHct/Cqls5PKQT+obmWDBVgHVDMXnbg
	 uPaXKFIeEIGV0t25KLfoFzRny+/Jn0AwIx/KUeL5KRc0qHOMm0zgMUmxyN+VfocbdUsz3V1q99/w0h
	 RevMPDQf/r/t3mig=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app05-12005 (RichMail) with SMTP id 2ee56b3072a515c-6a25b;
	Sun, 27 Dec 2026 10:06:29 +0800 (CST)
X-RM-TRANSID:2ee56b3072a515c-6a25b
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b30729461d-47d53;
	Sun, 27 Dec 2026 10:06:29 +0800 (CST)
X-RM-TRANSID:2ee76b30729461d-47d53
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
Subject: Re: [PATCH net v5 2/3] virtio_net: restore the VLAN filter table on resume
Date: Sat, 26 Dec 2026 18:05:48 -0800
Message-ID: <20261227020613.11057-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-287141@kernel.org>
References: <20261223093744.5708-1-yanhaishuang@cmss.chinamobile.com> <20261223093744.5708-3-yanhaishuang@cmss.chinamobile.com> <sashiko-outbox-287141@kernel.org>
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

> [Severity: Low]
> Can _vid be defined and initialized in a single statement after the early
> return instead of declaring it NULL at the top of virtnet_restore_vlans()?

v6 uses a plain kfree().

> [Severity: Low]
> Could this netdev_warn() flood the kernel log during resume if the device
> rejects VIRTIO_NET_CTRL_VLAN_ADD without breaking vi->cvq?

[ ... ]

> Ratelimiting the warning or logging a single summary count after the loop
> would avoid that.

v6 logs one count after the loop.

> [Severity: Medium]
> Does virtnet_restore_vlans() need to run under rtnl_lock()?

[ ... ]

> Calling virtnet_restore_vlans() after virtio_device_ready() and before
> rtnl_lock() would preserve ordering before virtnet_open() without holding
> RTNL across the loop.

No, it doesn't. Moved in v6 as suggested.


