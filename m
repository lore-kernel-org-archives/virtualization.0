Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697826;
	b=1oPzUQmWdplDsdpgrunGJjHG43809GdxZcDQDwCqWafhmvf6dRSbaYNzJp4hsyzKAqn2
	 hUx45ILvL2bT3RZgGNMl0KKfFMrbkADhfiT1vnsI1102DMHkKoYV1Rg4v2OlAVXECeMxr
	 q+yUCVaXY2VDcdRQOErHtaTF3GZJHXyV38mSrQDXRQ6SxNT1Q91/a7gFjDg2/Hs/kmjbg
	 fz/0lzCOJWOaLoGmb34xixnO92md1ltgEJa4vLiFsjfPCB+SkEXhgqJEbDqdmDQd+MMJP
	 XnS0MZNyyxiAAzipdaA8lOL5WjSizrL9RlZub2qOhyPJGTdO1Ct/qVT4bT6au1ofe+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697826;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=26eyt89mk1MHzw6sr2OyV8OBLebPhqQK3at3Z/aNQt0=;
	b=3n+aqbvzwxeN1AYgx4KK9ngYXEoJzGWKAkMUMOF8Lw4TdPdSycnhwqvCCBNxuiH/w6Wm
	 2ER2PvCgOePDEwdQC7r1OXH1U9SLvTvZCyZ6XKYVCPTucIwU33+Z0xiIfdSQ4vxnlKFUF
	 SWKxOCmK0fcMgpzgPnoUI5OZI8TVUgsoTIsP+9l8R320lxotxu4g3Sm5V04l4bQraW6OC
	 8QvkT9Ak6iLMKiY3//x2LoZ41Ym/gGe8Vy0gIEGNjFutZi263waSMJ1Zp6/eWanPn0U+I
	 jAJVGhlWqNRmgZ/QVddGnRws/uIhatblpqkJEFToo/vC0yM5P6LJEBYfDLPkH7bXNQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=oxACWHD0;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 710E6606A69A
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 02:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 710E6606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=oxACWHD0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=oxACWHD0W4dmAJ/E2TMLK75TEzUOSpJMEL5jLimlyn1LgH1lTrrZIsV4sFxCtC8VxGGI4tos121Uy
	 INN22hy0EuuGgxuEK0FwSyFsGLoly8hVjr4bj91Dv3HKxXIq0IVGY46gSqFMPm8MC52X+p5Csylkan
	 X+xlEgx9fm+nvVBA=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app07-12007 (RichMail) with SMTP id 2ee76b176ed7ca8-c2852;
	Tue, 08 Dec 2026 10:43:36 +0800 (CST)
X-RM-TRANSID:2ee76b176ed7ca8-c2852
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[104.224.130.48])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b176ecb225-12f1a;
	Tue, 08 Dec 2026 10:43:36 +0800 (CST)
X-RM-TRANSID:2ee96b176ecb225-12f1a
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jiaming Fan <fan.jiaming@hotmail.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Yunjian Wang <wangyunjian@huawei.com>,
	Zhao Gongyi <zhaogongyi@bytedance.com>,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 0/2] vhost_net: do not spin on TX errors that a retry cannot fix
Date: Mon,  7 Dec 2026 18:43:20 -0800
Message-ID: <20261208024322.10786-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207085801-mutt-send-email-mst@kernel.org>
References: <20261206132636.17250-1-yanhaishuang@cmss.chinamobile.com> <20261207085801-mutt-send-email-mst@kernel.org>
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

[Resending with the lists on Cc, the first copy reached Michael only.]

On Mon, Dec 07, 2026 at 08:58:01AM -0500, Michael S. Tsirkin wrote:
> So we are trading a ton of performance for ... what exactly?
>
> You send a ton of bad packets, break your networking. Why is this an issue?

Fair point for patch 1. It costs throughput in exactly the case the
retry was added for, and the case it fixes only hurts the guest that
sends the oversized frame. As Jiaming pointed out, Zhao Gongyi's tun
patch [1] makes tun reject such a frame with -EMSGSIZE, which both
handle_tx_copy() and handle_tx_zerocopy() already drop. So I will drop
patch 1.

Patch 2 has no such cost: -ENOMEM still falls back to the single packet
path, and only -EINVAL/-EFAULT from vhost_net_build_xdp() are dropped.
The reason I still think it is worth having is that the same malformed
header is handled differently depending on sndbuf. With a limited
sndbuf, tun returns -EINVAL and vhost drops the packet. With the
default unlimited sndbuf (XDP batching), the descriptor is put back and
retried forever, so a single bad packet, e.g. from a guest driver bug,
stops that TX queue until the device is reset, and the worker spins
meanwhile. The guest only hurts itself, agreed, but the batching mode
should not turn a dropped packet into a dead queue.

If that is acceptable, I will send v2 with patch 2 alone (also fixing
the missing \n Jiaming noticed and the now unneeded vhost_tx_batch()
call before the drop).

[1] https://lore.kernel.org/netdev/20261129020508.70428-1-zhaogongyi@bytedance.com/

--
Haishuang


