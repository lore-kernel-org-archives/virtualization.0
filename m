Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957872;
	b=CFMKPcGBNBw+CS9Zlj9DN2iyuSNvMPOUsvVbHGkXIbIpuEfD0fBXAD4ze2ZjapiVC0QR
	 d+A6HaTexhbb0Y4AwVvPgBuDzzajHrxO67345n+d7gniAa64X/0q/WH0jSc+ChFZp1thv
	 Ro7fsjwOVesNPCTnYMRY4+pHXU2bj5I6j77YfkYnL84Er4w8W329ervHRkzf3dEc69bhG
	 9OC73PdNnh0Ez3tkKOp/yLXG/Qrju2VFbt593D2JElY0lXBMBqtLRRdd5uzsfg4pGo8+9
	 0rdSmoQlc7axvIofMC1wYEqWXBlRdfRbGb4xISorEujuw3UO79tRoZkudqBn9vLOsvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nYB7ejJe4YoKK/Cug0IQdkTuPYKY39aBAVGxkZxfH5M=;
	b=e6gBSuO/aOdD1GV5Q7bG2/Z0qeaD6TgcjmPAO9d/RFZCH36NcM/62eAxjeY7bzaRr27G
	 QRgeRZN2sylcX6lXz4+ciE1A9/U0iLqDxbNJf7PO4rpCo3fzsZTeqGf4tU4Wa6RkSEe+9
	 qzJQ2l4+TvFMWyMzwfisEOl1W3uSCtNJkAV0ZvZQ1SaqusSdBJ9mD/Yqh9l9aisEigwnb
	 JH4jdymMzjQScMc3rW2HGWHKayqdft+nwTfZvWwA53NwF7/Vn+FiS2aU/UXSKDfJl/2nx
	 /YZVgVGAhihLcY4dF3wYmHIc1vmzV797zYgkOIkJfOOJFFON7+62UZt+ZqhANJ7iQfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ATrx8O8H;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA2E606A327
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 02:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EA2E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ATrx8O8H
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3874cf36e63so637918eec.0
        for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 18:57:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957872; x=1797562672; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nYB7ejJe4YoKK/Cug0IQdkTuPYKY39aBAVGxkZxfH5M=;
        b=ATrx8O8Hwnu/29M17zR5k1M5zN5pURRWbOAnRVXbf53HwTbz6E6ZCgrIloWSCctE/N
         ktQ3Sy2z9ThmSjOg2kV4WdLBSYriJJf5p/5rQ/YY57ocjBrkOqIQCMJZz/bFarUk6Gf7
         Y8nKWaxRKDf7U4AtOfK5jZGlVkl/AAiZ1lwPTVgoxMKriq8NxtGryClvnfrftIX+WhVe
         SJ7+lkzqAvSLA/7yMseigv4oLLX3DeE3LgSkZWPkHCiNsUERpv8Tv4B84eyLPatnQ+tH
         sHB0RH4jjjVcYNBulhNLcxlDOIM1R8MPdJp2byISY83QICO5YlbkWE+SOCadELTwcpEf
         AMoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957872; x=1797562672;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nYB7ejJe4YoKK/Cug0IQdkTuPYKY39aBAVGxkZxfH5M=;
        b=OJDZ4DY8CnPhTNPRL8V/AFsl6QTDd/NV7htQjPQnY+/5ExMLtinvp6fdzc0Mkz1AzD
         SqcKSz3XxVJK2OUgzPZkXNscMbC5kYnikU71QnuX4W3/4EBvB1QyGydz4N+wF73YfnN9
         aYgwsv+GinVqPcWVPkNRn9nPxupQadJMcEvxufE4YI8gC0o55r3Pf1HxeF5VXXFxZUrp
         EMtVsq+aaGM6zv0ymhM2ztsbroo8bWyJP0wkPjcRlWu89300cdMphq4bJvX8TM4zPsAm
         +DfXO15ozAU6KF6S/ZFeJcxR+4Gw3ivKCpG3UkLLnQW4oJVrQ55XBF9H7uboXpsR/cC2
         5fNg==
X-Forwarded-Encrypted: i=1; AL+hErFaVWRUgL2qsy5TSk1KKKk4pXHPxtWBU8GiJGOphq4gF357Q51M6jx0JMDg4YRdwtUpXGJ9R0S9n3ukIOY6fg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGF+Xqj1/3yOqyzKUQ1RTRMC8Tx2lyLNXupnFSx7bmOLubch/XX
	4SXg2dJhbQM/SI6MIfweg4McqC5v5Lt0puPii+kG6Pgt1WUSGcEUWFI0
X-Gm-Gg: AZFdTZfnGYSIRjf7mX2fjH/kAjFMGkxKBePzLD8wlB+My8Dsf8LT5QbeemLo9SSx/4p
	6BkZNAK9BZH4/TAEZI3G1lgwmNYisQQeyMycGRwIaxSAAgkh29j4DawpIeSF54LTCu0exzOR60B
	c4RskFBISuevMCZvTPAzvffcl8BC5GSqkJKJE2n3hgCBir7yJDMhff7piHaF9jdki61+IGtPpOF
	AatOvw8mSLbLVTHO5aqSxopuv5oad5y9qewlRwgUY34f9fNOI9lWrfy0Rc3asMkiaYo08gPz4jL
	Y4Joz0wduJ6apWNw91YnmP1TEk9N/wAyrPyminIex0PkH7akgjvxlINsk00utX4K9w2Ekld4hUt
	LR72pUh3/+reIz+NVnOBL+MI3TqMCbTvDvy8vzShoK7ezvGtq7Z2PCDVyWVVjz/c3ymeLE29f5p
	xtf8R7YuJC4OgyMuPXjx0xA1Ujc74C3COv8mnw6/QpyFQxqKBkpzRsbJJ9kFbrS6tTMUFBSbbJq
	rMVrWxZZk/rpTijRwuqMY38xbdB09/Y4Xs02qxRqWZWlNDi/V5gl+oUOSdMHCDmYO5zbBnragXc
	FN3rWOj9yjVzmUv6RBhhVjGREOHf
X-Received: by 2002:a05:7300:ed0a:b0:386:b99:8ff9 with SMTP id 5a478bee46e88-389e36af9c5mr1328664eec.40.1796957871175;
        Thu, 10 Dec 2026 18:57:51 -0800 (PST)
Received: from dbg-srv ([111.194.74.218])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e776d434sm975543eec.13.2026.12.10.18.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:57:50 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Stefano Garzarella <sgarzare@redhat.com>,
	Bobby Eshleman <bobbyeshleman@gmail.com>
Cc: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v9 2/3] vsock: factor out connected socket matching
Date: Fri, 11 Dec 2026 02:56:54 +0000
Message-ID: <20261211025655.17892-3-physicalmtea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211025655.17892-1-physicalmtea@gmail.com>
References: <20261211025655.17892-1-physicalmtea@gmail.com>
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
Reviewed-by: Bobby Eshleman <bobbyeshleman@meta.com>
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

