Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832831;
	b=SVfIx06F9PAPjfMjHQNSKxqP5mo0W2w8nmd1qn+NN6QReact6Sc6we+gp63kKwP/1RES
	 cI3WP8eVfHEKZjqpdTtX3N4L03LikAD0cUkGhQaZHyzOaYoRsNICAZHxXmgKc1o0sXhro
	 PCMUNg15ZppSnv4Nctge22gXpp5o9yc4Q8i1N2rbdhNEtBemt7SJtK0RPFDucwdLsoUWv
	 g0pY1wjfOrYB9huP1RTQ8aJvaexrWV4KZjpVs+GRpJ6VMJpcmm2ai+pYjbIOlb8JcUL/j
	 A3ASGYKbF5m8tJt/yxXgxjq9cidJ+/CryYQMD/igJ1BNz8fNWMPRNtmWb3s3CAgQEQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5C+JC7Erf7X3bkDRZT6W3w58IHtlXVuSHfspJa4sVM0=;
	b=E6kqadJaY+tSV/n617a7WsctjK38dhSqxonbCPZ+smBjzwryZfCaXx9pfeVc4fkEaMY5
	 TvWRmLPZwM1OKkwnFlH9E87H097nuVYHzAXP7yP1RulxfVAcIkSry9TvPmNmw4bLfhmmg
	 xHSvPg9fjU4+4d+y6BNM0SyAFjRFDQIAXchKfVnibmUEoPa9iucPmZNve+Oae+GwipGAx
	 uiMWs5TD1ip6lTLiRmGRk1VmhxQEjSBG9JnYWmONJr+X1s2YLxZCmtkfQBdL8qfGaGyW1
	 7t/+eJP/1qvPeorxKNkD+tD29kMSATQ6CDt5PD8Vc0Gs3PGZcheGl3jwfanf/FGCN4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wjY40/DH";
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37BCC606A68A
	for <virtualization@lists.linux.dev>; Fri,  1 Jan 2027 19:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37BCC606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wjY40/DH
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3c4a50a7f89so63690731fa.2
        for <virtualization@lists.linux.dev>; Fri, 01 Jan 2027 11:47:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832829; x=1799437629; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5C+JC7Erf7X3bkDRZT6W3w58IHtlXVuSHfspJa4sVM0=;
        b=wjY40/DHrmxY6gHHTMFnk9xxe/vzHAJeueGQN10OO0hFun9NxbhWAu4lS2b2DVyO+c
         uLbguVkTucrQfC65HGEPQMLDWalnsdBzKJ30/4fvPeE3Fgd+o5Sqxf++A3VspMBW1B5t
         ZdJf+24f6/j2zqh+XA5tTo3ZwaNfxOQi8elNls0vuJYIC9RgKUw5fEz2pLX65G8IURJQ
         MJZ6R5ZZ4el+1dyLFCAa6/mju66SRG4fSpX/ZHNPx/9uB5W57/5DmDWxZ6h/K0RZx9Yg
         fUehyeRtPUvd2XeHzlLjA8A7kZyw164z58TQRSoFJVGfnO4j4bFJoUk37J2bZklPaswT
         Bsmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832829; x=1799437629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5C+JC7Erf7X3bkDRZT6W3w58IHtlXVuSHfspJa4sVM0=;
        b=iY1FPisa+Y3kcMWCsRE7Sx9FSiI/py28OYC9wT3UEG2OvWbt9LQvKcU3OHvrhKTgep
         WfIp7w3QJGlS2D645YLiczToAxad7Gl7VVWATCxlJ5u+wyOsXHJjPIWVO8MGSFnXJnmo
         QZ2j/kuXnnO8BeQGpJXs1i8xJ5NjcWMWO5lMuS7kmicQY76TU84MN9C4ZifyIbkiBkRd
         jAwdB2vPhOyMMdaKLZ7InjrpTNV8i80bFvLESsmteJ6YN+ZZNM8aEBX3i7RjAfxpiAlc
         3Fmrcpm87b9z/+8yNzMdha+T0s0KIn+4U1NHWh6pvmyKDuBcwjFUecS3U8aDIRxnGbLn
         QMLA==
X-Forwarded-Encrypted: i=1; AL+hErHe1+dJvOzbSwRRDK7oZcb7Kl33cmFQZaTz4k/WR+2FxZ4cTlcWgV5yj+2IzFd9gjB+VkG5/1Ig39vnqbcBJQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGV21lBmeTwb/7kD1qEnQezMPPgkD43snkA1Tpf+LB0J4lKi2Mz
	4609KozDZ+El+1xxtTClo2Jg5AOUkUFbdFAY/NpbPAm/S9d9DTy76Kk7
X-Gm-Gg: AZFdTZcKGq5SkEf1FRHEv/mIRRb8EEUhEy044cysgtEz963/EzDZORYm2GlDrZLzp/1
	5uWKo6waPkS4jSPJQSrQwj264k/TlV0vnV/Gayfxcs4q8RBgBIC+iObJQb954y540THp0mNfsAa
	XYPdiAdrYLpeWrnG5njgMJ23oMfHxmbVNoU3ia6qUAK6fetu7hLXeM8segFE67s+SHss8DWel9m
	aojj84/FGRq/VFK8ZT/wtlWzha1nXUPFpzRjBg9+aXjLn3WwBFM+/hdn7DFb9gUXPNCoRejZfmr
	MV3MsMz2rvd8vrFbAxqC2+zSD15rgSyNdyMOjvVfRJsWL6HHzTuQtTXfwDXv6Q2kPD2fjsa9OFH
	wHeLL6SDV2fKpfmRxfQnpomx8y2FEolFezgqC+jaCPXxUWIOunEKpDo4BN1igSgbyFQ945Eit9W
	OTY475Gdig+3ptLB255WdhsQas/0RAwjuMoX5objFvmZYFiFDQwaXDnb5oJ/6TJ3dNDDuLE4FS1
	kgHpkBWghkPcEWF/hbZpvUeAbNz4VF8cMcRnDGiRv6NenLZrQTRLeRcTWtLlzJq46ddlkSAngYX
	pJytu6WXzl9yf2B+lkkcYX02WrpUtoJTR+q2BsT9Nd4YLuDgEEjb0daoH3N8DBqpT/+CE+Bu10h
	Mf2J/jzuQ8lM1PN3zzqJXPun6H7VT5a1uUcvHSsbBtmZx16OpHRAVQB6pEzsE/jWPsco7/cuQAm
	f5DeLf2vZ5//Co
X-Received: by 2002:a05:6512:304b:b0:5c7:8b41:330e with SMTP id 2adb3069b0e04-5c78b41341bmr395906e87.37.1798832829310;
        Fri, 01 Jan 2027 11:47:09 -0800 (PST)
Received: from laptop.tail250202.ts.net ([2a03:ec00:b98a:f004:775e:56ca:ded0:5997])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c7785fcf61sm634446e87.56.2027.01.01.11.47.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:47:08 -0800 (PST)
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	jasowangio@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mst@redhat.com,
	eperezma@redhat.com,
	horms@kernel.org,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: [RFC PATCH net-next 8/8] tun: advertise XSK zerocopy
Date: Fri,  1 Jan 2027 21:45:38 +0200
Message-ID: <20270101194538.934666-9-janislacis06@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101194538.934666-1-janislacis06@gmail.com>
References: <20270101194538.934666-1-janislacis06@gmail.com>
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

With AF_XDP TX zerocopy and pool teardown handling in place,
advertise NETDEV_XDP_ACT_XSK_ZEROCOPY on tap devices to allow
AF_XDP sockets to bind in zerocopy mode.

Signed-off-by: Janis Edvarts Lacis <janislacis06@gmail.com>
---

TAP currently supports zerocopy only for TX. An RX only or
bidirectional socket can bind with XDP_ZEROCOPY and report
XDP_OPTIONS_ZEROCOPY even though XSKMAP redirects still copy
received packets into UMEM.

I am not really sure how to ensure that only TX can use zerocopy.
---
 drivers/net/tun.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index 0fee4f027010..f611f134e668 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -1780,7 +1780,8 @@ static void tun_net_initialize(struct net_device *dev)
 		/* Currently tun does not support XDP, only tap does. */
 		dev->xdp_features = NETDEV_XDP_ACT_BASIC |
 				    NETDEV_XDP_ACT_REDIRECT |
-				    NETDEV_XDP_ACT_NDO_XMIT;
+				    NETDEV_XDP_ACT_NDO_XMIT |
+				    NETDEV_XDP_ACT_XSK_ZEROCOPY;
 
 		break;
 	}
-- 
2.43.0

