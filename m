Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827988;
	b=jD5kwzDs35pRWlTZuYhCGwoR189wzq6bu6a2q9GUsTRUgItKt2sjZ93YQP/WFnSPUXzH
	 YLudnu3Bv23bstiGXOY2yqkvtZupzD9Wb9+PKW876G17QAqQ6SRnMbMoySuZiQhG0Gto2
	 l78PRypPfP2w3ECxTahu3f7GZrxwIIazdacHrNlj3XYy99Q0nd9JOBEnUkaZWRZstv+Pw
	 5VuG1x6Rcb+T1O9ke5eJigyEU+6InkAlQ5Kao3nRksZFRYDcg8TWwv/QQcT6RzrQZwM8o
	 urQhO+w4IfuwLieEVMnAVmOhQLM3n/ngHzEFFhugQFLi+rCGxrkTuFTBoXCCSbtLC3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y5mQzqONS8kudk721Od5JCcwuMojc1CHRdVhhXitCso=;
	b=f5tQKjRzNUe0Ux0O4CuoCDtFUcpvSXzOHUPTEjkwJWocCi0iDQ/8hwIcGzpHB3MGA0+v
	 V44VRrxRb5rhkNQEMaw+o+8b6XWDvVE6njYNL56winoRgUhBfzq99uvsuAYNGHSzLJLUr
	 nKbCaC79+ikBKbk0/EC6bTmaSPfbx8An1ZSuicHsQDMk94HFOlw5+yxi7S/+S6yaD837l
	 ITSHlJFH4F2lonVkoax1RV/CcTAa7seOt3dQxwKPW3a7eGxJIr0xdpNtXHAn/dmOD0Ry/
	 Bugo8eoLXGWZRwIno7uS6QujpIZyG5+V3VpqFiU/xxD7GltKymjyxGkdVLXXHC5fcxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJJ8RKHF;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC05360A263F
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 14:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC05360A263F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJJ8RKHF
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f02ee04378so9407205ad.1
        for <virtualization@lists.linux.dev>; Wed, 09 Dec 2026 06:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827986; x=1797432786; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y5mQzqONS8kudk721Od5JCcwuMojc1CHRdVhhXitCso=;
        b=gJJ8RKHFbedcXQb8EuSRdLLqqrLDBRj4Cb52QTBwtzOjfgxSiPNnkNn7gx6sppgyY5
         NVyDY3VONu/CPemTi9jlyWQH4O22kBK3wh3qCW1HGGOMUusrlfgV9VnkdJ+ik/5EnPh7
         sfdjX7mMq4/2pMbSqcNh0Xfa50MKue7joxZjNZggYFZtw08OJtwXjumT7F43xoFKQ1VD
         v3/qKtsfq4iHydhcGvvt3hCxQLVa5lrarHt2+RY4O9XxMYE+VQkq5qbDkbmErwbbOiBM
         /ryNt52vLZJS80NoqAEO4w3XUySfhO/BsMe/m4hkd10blAOit33ewQUnteSA2zsRub+I
         ReTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827986; x=1797432786;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y5mQzqONS8kudk721Od5JCcwuMojc1CHRdVhhXitCso=;
        b=Lk+lpkuYczNgZyt0zW2eI7M+sj2g7+GMyOJRjJqTP+0d1oHA4usGJAogmPIkqN9YHM
         8ilpxeHKPs1XQmcJMnzWDZh2uEbkZJlCI5NwpJXCsIWR67FZC9zlVSN+ahGwJfLyWyCK
         mdJzRTdQs72Rwkj+c24rcomS3r+GTgU18YvkVX/9VF4haGJCy2xxzQ9Pjmqf1xEGCktf
         ME3ssa1pPDzeOHPW3+aTCq+m2tSigzvlf7CdZAhRvleVzd7Fq2Ckfp8T38Uel6ZvNEh9
         utGIVnFKxsVm0YhmQO8heGkZOJpB08zni9AKvnnC/9yjb1AT6x9t5QQPRVdBbTXWORTe
         TiVw==
X-Forwarded-Encrypted: i=1; AL+hErHVkGhnf9FHR3BvgjYQoM17WDV1fW3I9+f2OXv64f8R4sevmtLUqs/iVePNGuO9515JQRpnW+66TMVJaVM3lg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFspqpFZnhuTRWBPy/xm85KkSFObPPI2pC6y5q88uWUYx3m917P
	V7sx5xmiRUCy7TyRKu0B+jeJKObnNRW1xl3LAKEr2CMIV2D0uNr7sMpV
X-Gm-Gg: AZFdTZdb4dT50192sxMgiwIK5DzyMDe1KZ/zZ04PNN+E844xGCm1vPR3Uj4NBAJ9sbc
	itppgZ9hQPkvXprMU7HKdBJcKw66xfvt05Z5AmyGdFiksVcE+5/N0xHXwludMgzNUGQw/q5k/+d
	jpCqbLIoibg9OEY45iXiKhzQL5XfVAFttkj1ka9IAgOa+fNDXbUPNuyVo6ExMfK1QYC5Z1V2bZJ
	vdgQztlEOBeT4H1ZlcbCvtmK9D/THUrwQwNeVt1LPBgF82kZu86THdwPopZ1p5z8A04XFUV8+8X
	ZC071Z7lLYLDHAUVufMEjjszfo+t+dbFByyt+Zd/NQWKxYn5GwHe8wkedYLk7zkEgPRkFHiE+xm
	d5KmQ3lDmtsabLY7GbyfX3lc2yR087Yw2EO8fN1m7Cjpdt7PPfZRZBR9/TfyDHe8lippUg6PCDG
	jddOEp8X1ETE1VNDjyjLcilpTS8ZoIyJ1A9SnJp8GxIJ5JqYB3yYhgRadoQghtsyyNLgpjKJekK
	ycHpm13F7/o3hCvXT7dz1Pbs43fF61GndB9fYB+P8E5sH4AbUSpXgV05zP6O3beSBQMKJjIRVR6
	4izuluzjjSNAsi/t6z/ceKddQ0au
X-Received: by 2002:a17:903:985:b0:2e2:d77b:e587 with SMTP id d9443c01a7336-2f42c3f9a66mr32900565ad.18.1796827985666;
        Wed, 09 Dec 2026 06:53:05 -0800 (PST)
Received: from dbg-srv ([111.194.74.218])
        by smtp.googlemail.com with ESMTPSA id d9443c01a7336-2f42c3f6b08sm18220715ad.64.2026.12.09.06.53.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:53:05 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	virtualization@lists.linux.dev
Cc: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Bobby Eshleman <bobbyeshleman@gmail.com>,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jia Jia <physicalmtea@gmail.com>
Subject: [PATCH net-next v8 2/3] vsock: factor out connected socket matching
Date: Wed,  9 Dec 2026 14:52:48 +0000
Message-ID: <20261209145249.143330-3-physicalmtea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209145249.143330-1-physicalmtea@gmail.com>
References: <20261209145249.143330-1-physicalmtea@gmail.com>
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

Extract the connected socket lookup predicate into vsock_connected_match()
so the virtio RX batching path can reuse the same matching rules.

Keep the peer address, local port and network namespace checks unchanged.

Suggested-by: Bobby Eshleman <bobbyeshleman@gmail.com>
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
 include/net/af_vsock.h   | 10 ++++++++++
 net/vmw_vsock/af_vsock.c |  9 ++-------
 2 files changed, 12 insertions(+), 7 deletions(-)

diff --git a/include/net/af_vsock.h b/include/net/af_vsock.h
index 5549298c1ec6b..e2fe5c0390dae 100644
--- a/include/net/af_vsock.h
+++ b/include/net/af_vsock.h
@@ -330,4 +330,14 @@ static inline bool vsock_net_check_mode(struct net *ns0, struct net *ns1)
 	 */
 	return mode0 == VSOCK_NET_MODE_GLOBAL && mode0 == mode1;
 }
+
+static inline bool vsock_connected_match(struct vsock_sock *vsk,
+					 const struct sockaddr_vm *src,
+					 const struct sockaddr_vm *dst,
+					 struct net *net)
+{
+	return vsock_addr_equals_addr(src, &vsk->remote_addr) &&
+	       dst->svm_port == vsk->local_addr.svm_port &&
+	       vsock_net_check_mode(sock_net(sk_vsock(vsk)), net);
+}
 #endif /* __AF_VSOCK_H__ */
diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 44cee74519555..52640f7e15565 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -324,13 +324,8 @@ __vsock_find_connected_socket_net(struct sockaddr_vm *src,
 
 	list_for_each_entry(vsk, vsock_connected_sockets(src, dst),
 			    connected_table) {
-		struct sock *sk = sk_vsock(vsk);
-
-		if (vsock_addr_equals_addr(src, &vsk->remote_addr) &&
-		    dst->svm_port == vsk->local_addr.svm_port &&
-		    vsock_net_check_mode(sock_net(sk), net)) {
-			return sk;
-		}
+		if (vsock_connected_match(vsk, src, dst, net))
+			return sk_vsock(vsk);
 	}
 
 	return NULL;
-- 
2.53.0

