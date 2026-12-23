Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019343;
	b=HBcYmo4BzsPGlohMyXX5wJoYTrFwGvmpOOWjn9jYQNdgXAQSeLlOTUo0BbgiMRtG6yD3
	 0h5tSSX35UrLxnB2EsOMWUYZc4MBuf/zoeIJwDGWqMRLHmk3ApasGIiHwyO0a66wSTgeS
	 jBTpHFD3iKWkCRNiPDP4iFQAiYwE8zylHBhLEpxrOPmNinQKSec6Teq7tWxArpxD41mU5
	 vvLcT5Oy4P01yJLpQoseqWpVKljfSmsleWCn/HxpiWnbnZkZGrbjlnm2/qDpOrVU1dgsM
	 O53FPVACMCtj1zUNvWiwsQlW9T9rGufpuenzDLZHRGwQq+55SuAWyYp+SfAwvOPqEAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019343;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4u45W7aGkjo2mYR2uox73iDG3OtBvmR1oLaJ7ehbwaI=;
	b=uw6sYYwqOUtFf6Sex8/cSqIRxUSljXi6RMxeSupFKPOWgRFZKuS4Dcnk3jpRIi5cOPr7
	 2kZBEnBZg8f69fnJI2+StBVQW0SoVf59aCzQjxlfPvITIr2+sQpSrFkS9kGu2ZFDA68Xu
	 kPhynOKE96RUuLlsTlMUixQXA/qJDFYqWStoTd3sRhX3yl6YlOJu9HTex7cACMY6Km30e
	 T2BqnAq96sYAkLtG+S3P7H+CHMoksDfib0rwc9ea/uY0TruHFzKrPQu3mqnTby01jCpZ4
	 tc8pauecP5SizOiOB4P1Wkh/kZzgvyHiAhAWAI0V/hOjHLjKkGj17zGt9ApRrqcCOug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=vq1DbUAh;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 49085606A333
	for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 09:49:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49085606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=vq1DbUAh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=vq1DbUAhCOawulU+nQnYp5f8+vuaOZ4pGCZZHkLtg78E5nBjSEDrUOqVgqylEb5aIHeOL2dbHAw6e
	 R2+E4xNU+GhIo6HL6xLjs/q7P+icEn4zmZTDuEMZPH8Dg82mFVfMt0fYX+vpz0lRsBly/lHxzw5O4o
	 uq2X//g85V/0B9Kg=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b2b990b87c-f13fa;
	Wed, 23 Dec 2026 17:48:59 +0800 (CST)
X-RM-TRANSID:2ee86b2b990b87c-f13fa
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr03-12003 (RichMail) with SMTP id 2ee36b2b99074ac-85025;
	Wed, 23 Dec 2026 17:48:59 +0800 (CST)
X-RM-TRANSID:2ee36b2b99074ac-85025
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
Subject: Re: [PATCH net v4 3/3] virtio_net: keep the XDP program across suspend
Date: Wed, 23 Dec 2026 01:48:49 -0800
Message-ID: <20261223094856.5925-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-281651@kernel.org>
References: <20261220130103.12506-1-yanhaishuang@cmss.chinamobile.com> <20261220130103.12506-4-yanhaishuang@cmss.chinamobile.com> <sashiko-outbox-281651@kernel.org>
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
> Can virtnet_clear_guest_offloads() skip clearing offloads that the reset
> re-enabled?

[ ... ]

> Checking
> vi->guest_offloads_capable instead of vi->guest_offloads avoids this.

Done in v5.

> [Severity: Medium]
> Does calling virtnet_restore_xdp() here enable XDP transmit before
> multiqueue pairs are activated on the reset device?

[ ... ]

> virtnet_xdp_get_sq() then submits and kicks TX virtqueues with index >= 1
> before VIRTIO_NET_CTRL_MQ_VQ_PAIRS_SET or RSS activates them, which can
> drop or stall XDP frames.

QEMU does detach the tap queues beyond the first one on reset until
VQ_PAIRS_SET, but tun still accepts writes on a detached queue (only a
closed fd gets -EBADFD), so nothing is lost. I checked it with a 2 s delay
inserted before virtnet_set_queues() and traffic sent while suspended: all
101 XDP_TX frames, sent on TX queue 1, reached the host. Normal transmit
has had the same ordering since multiqueue support was added, so matching
probe's order would be a net-next cleanup, not part of this fix.

On the second point: in v5, ndo_xdp_xmit() returns -ENXIO until the device
is attached, which is now done under the same RTNL section, after
virtnet_open() and the offload clearing.

> [Severity: Medium]
> Can releasing rtnl_lock() before handling a virtnet_open() error deadlock
> in napi_disable()?

[ ... ]

> Calling _free_receive_bufs(vi) before rtnl_unlock() on virtnet_open()
> failure closes this window.

Done in v5.

> [Severity: Medium]
> Do these restore error paths leave driver XDP state out of sync after
> dropping the program and freeing the queues?

> [Severity: Medium]
> Can virtnet_xdp_set() still dereference freed queues when
> vi->frozen_xdp_prog is NULL?

[ ... ]

> Gating on device presence
> (or clearing and checking vi->rq) instead of vi->frozen_xdp_prog would
> cover all no-queue states.

Done in v5: the guard is now !netif_device_present(), which is false
exactly while the queues are freed, including after a failed restore. In
that state a detach waits for running ndo_xdp_xmit() calls, drops the kept
program and resets xdp_enabled, xdp_queue_pairs, curr_queue_pairs, the RX
queue count and the NDO_XMIT feature; an attach is refused with -EBUSY;
and ndo_xdp_xmit() returns -ENXIO.

> [Severity: Medium]
> Can releasing rtnl_lock() before remove_vq_common() race an XDP detach
> with virtnet_xdp_xmit()?

The device is already detached at that point (virtnet_freeze_down()), so
in v5 ndo_xdp_xmit() returns -ENXIO and the detach takes the path above,
which calls synchronize_net() before changing the queue counts. The
snapshot is also taken only if XDP is still enabled, so a detach before it
is not undone at restore.


