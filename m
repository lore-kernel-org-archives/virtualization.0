Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511177;
	b=w7Q8guuDl++pFCZVegCBaUqv/OA1KoI3X0oyDVOSXzrbaoSHqWPVVjGPS9DEiiZ+Dvhv
	 2EuayNzES5YFkcq8xxbUc+lP7iE2aez8Q9tx50tCeFWHcOya6dZhVFasaT52PuIyouF05
	 zGuqyvCVHeR3jfIIu2pcJXlDCybm8omIdlA/a2v5tehikiQA0hV27S/vZnaB4LuQN2ZFJ
	 vMLJdbLxiOM7ZAwY8f0ccqoG6vHo1FeTFEuyhfNBuHVsYn7heU2ncVlapIz7a+NhGBt9A
	 AtL/kQOc/KTR7FX/1PbyJgrdDbjBUyy7OvgBPK67XjsWrycbxmXIOBHKMqanfpq89MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511177;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DqsPI9ZeScpf4bXPV2zcrU97eL/ozxNi86MZov431JY=;
	b=a50tebQwyFaaoJ163cEmQESzTV0GUsVXOlj9glL0LjfmiJicS3CIqRyZ9Iw3qo0NaXHA
	 kPb7TZuJ1yt9zfrRkB3DsCY4Rfxuv7RWxh5kIT2gh2nazntC9uALtlF931SW6mfAtIqoa
	 R8fXzJhS/60jG41DzYPuVaAfp9OzpkkK+wIulbQdn1JkPFnOGStAlwpwCZJQKba/pBMgw
	 PEzLVI1lnCTqOG9r0cmIOceGBynLP2xXuJymdmQ76U27I6oal0bmHnuJJnzMwIdZgZNdX
	 63cW/USDzfPdkj00CsLmh9/I2WnItrT0bygr+cuwRsKtq5jLNhB0Tx7yafFvQC4/5aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=lxns+GOg;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 760E9606A33F
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 12:39:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 760E9606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=lxns+GOg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=lxns+GOgPrjV/ndUS7+HgwvNx5+0hQV/QPpl7aIA1YUrDzYQzDNlL6Ihb1PeY3WeKcKI8lCJriB/k
	 BWY/YwcBKzUgxbFga98+LWFZvvi8G6mAYI3C21ZQK9YkapklgKWMzNXQQGCPwhjLF/pM0UExBZwgoO
	 7eOjo5UMgd8NSkGQ=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app04-12004 (RichMail) with SMTP id 2ee46b23d7fb0ae-bd865;
	Thu, 17 Dec 2026 20:39:25 +0800 (CST)
X-RM-TRANSID:2ee46b23d7fb0ae-bd865
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b23d7eafaa-b5947;
	Thu, 17 Dec 2026 20:39:25 +0800 (CST)
X-RM-TRANSID:2ee96b23d7eafaa-b5947
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	Yunjian Wang <wangyunjian@huawei.com>,
	Zhao Gongyi <zhaogongyi@bytedance.com>,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	David Laight <david.laight.linux@gmail.com>
Subject: Re: [PATCH net v2] vhost_net: make the XDP batch path drop bad TX packets like sendmsg()
Date: Thu, 17 Dec 2026 04:39:02 -0800
Message-ID: <20261217123907.15186-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217040410-mutt-send-email-mst@kernel.org>
References: <20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com> <20261217040410-mutt-send-email-mst@kernel.org>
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

On Thu, Dec 17, 2026 at 04:24:54AM -0500, Michael S. Tsirkin wrote:
> > Fixes: 0a0be13b8fe2 ("vhost_net: batch submitting XDP buffers to underlayer sockets")
>
> More like dc9c9e72ff3b?

Yes, that is where the sendmsg() path started to drop such packets and
the batch path did not follow. As Paolo suggests this goes to net-next,
so v3 drops the tag and names dc9c9e72ff3b in the changelog.

> The only issue is that we have an existing buglet:
> sendmsg failures are retried but they increment the
> dropped counter in tun.
>
> With this, it will happen more on -ENOMEM.
>
> How to fix that? Probably a sendmsg flag saying "do not increment
> on ENOMEM"?

I'd rather not touch -ENOMEM here at all. v3 keeps the existing retry
for -ENOMEM from vhost_net_build_xdp(), so it never reaches sendmsg()
and the counter is not hit more often than today. Only -EINVAL and
-EFAULT are dropped.

Whether a retried sendmsg() failure should count as rx_dropped is a
separate question (Jiaming pointed out the if_link.h wording), so I'd
leave it out of this patch.


