Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315592;
	b=PpJJyRXdHOR360RwDKmAJDvt9CB/HNvJrSlkTDuhyjhjQ9Y4v5ekyXgeIcRVxJru9ub5
	 y8OSDmgfDT/0pSM42hiZ5VTP+S+N15/1ZXTcDHBA8oXpZ0tW4b+5MXSiBbMF7p2X/owwr
	 bv/o/3TBt9tE8EQ3ipEyBt8T2D0h5+mBNqxwNQPB6barXfkkB+NIDmIk7+YEX3TXsDXdm
	 HmvWPrNAWqySfvf1ZuyhU7F8emc+pq4z4d8n1l6NzcT3/HO2QZKz3k+JYjkEQ2nBH7s0T
	 GN4Mvf7bC9OF4IBENg1zED+AWxD59yFvO13xN+TTPiYD9vXPbBEh3qBo+BDAII0GY7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315592;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=R36hnTxpwWSF+ciW0JmcatW9T80YCpkJOTloqqH5EYQ=;
	b=QnivUuhgnFJ9wXORLhKjySGIOwxghNEQnqNLHMlmrAfLAfomKOOAnW0k1Xp5jgmgB02l
	 Xf9pkVLYIzvXkjbuAX/VcdGncfAx0oI3byNvhvCpjEciHUj5GmrjTUjEvYjyFuo9TgdAn
	 HRBLv67gWzVil70lFIdr/u+VYTZL9/X+eOD+eZWWTr2nsFbGZENUjYYhenYfAE0b2nGtP
	 vKyOhTiMh0XtfM7LyaPaalUw6BMCqbTudeJLNa97CKnd+uxeNbngcaguyZDBSQZTofB0y
	 rZ18NSz/AnTJOY45Bx3/XDBASAucum8BcYKA6IbsolFdjuLU4cg1/xD+SXy6pvY3mqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b="MpWbqIM/";
	arc=none smtp.remote-ip=185.226.149.38
Received: from mailtransmit05.runbox.com (mailtransmit05.runbox.com [185.226.149.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC0C606A330;
	Thu,  3 Dec 2026 16:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FC0C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=MpWbqIM/
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit05.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xZ9k3-001810-Ek; Thu, 03 Dec 2026 17:33:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Cc:To:In-Reply-To:References:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From;
	bh=R36hnTxpwWSF+ciW0JmcatW9T80YCpkJOTloqqH5EYQ=; b=MpWbqIM/BEdcRhwEncfnI0bum/
	jqlSFd/3ItMJ6VA3fCr/dKfM3KvLSiZ3MpZhQoerPK9+YH1/bhl6olIcZ9unx3bKOchzgDmGQmMpp
	jSY/LicCbsyjpuXniH9CiGus2AUPWShruaDPwet41Yx2u/GNxxzGmgBWvABPqed0Ti2G722dXY+wx
	ic5GLbF5wCq71GaiSg01xqITCbKzmncGSWB0xX34lu/dkc2hZsEBQ9l9v9O4OyOpI3m9JulO08LBb
	DGiPnL5sGOU1Ag1kAsijoe8rq4yFlsmFCfACyOmnUP2ukfmO1DTscbwvGn7gYzIefzkoe7ymbOH1G
	kfAmAmgg==;
Received: from [10.9.9.73] (helo=submission02.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xZ9jv-0005Rk-J9; Thu, 03 Dec 2026 17:32:59 +0100
Received: by submission02.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xZ9ji-000rIn-6K;
	Thu, 03 Dec 2026 17:32:46 +0100
From: Michal Luczaj <mhal@rbox.co>
Date: Thu, 03 Dec 2026 17:32:21 +0100
Subject: [PATCH net-next RFC 5/5] vsock/hyperv: constify hvs_transport
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-vsock-constify-transports-v1-5-ed0c08ca9e0c@rbox.co>
References: <20261203-vsock-constify-transports-v1-0-ed0c08ca9e0c@rbox.co>
In-Reply-To: <20261203-vsock-constify-transports-v1-0-ed0c08ca9e0c@rbox.co>
To: Stefan Hajnoczi <stefanha@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Bobby Eshleman <bobbyeshleman@meta.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Bryan Tan <bryan-bt.tan@broadcom.com>, 
 Vishnu Dasa <vishnu.dasa@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Dexuan Cui <decui@microsoft.com>
Cc: virtualization@lists.linux.dev, kvm@vger.kernel.org, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-hyperv@vger.kernel.org, Michal Luczaj <mhal@rbox.co>
X-Mailer: b4 0.15.2

Struct is never modified. Add `const` qualifier, let it be moved to
read-only section.

No functional change intended, compile tested only.

Signed-off-by: Michal Luczaj <mhal@rbox.co>
---
 net/vmw_vsock/hyperv_transport.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/vmw_vsock/hyperv_transport.c b/net/vmw_vsock/hyperv_transport.c
index 551eabe69014..274b707e0da3 100644
--- a/net/vmw_vsock/hyperv_transport.c
+++ b/net/vmw_vsock/hyperv_transport.c
@@ -862,7 +862,7 @@ int hvs_notify_set_rcvlowat(struct vsock_sock *vsk, int val)
 	return -EOPNOTSUPP;
 }
 
-static struct vsock_transport hvs_transport = {
+static const struct vsock_transport hvs_transport = {
 	.module                   = THIS_MODULE,
 
 	.get_local_cid            = hvs_get_local_cid,

-- 
2.56.1

