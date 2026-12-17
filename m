Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466535;
	b=oeUlsUtd7F8BLpGLIV8vEJWbm8lpA3F7ZmRaMRpGOEJGVkZAIxzCSKPlhkoUsjbBnG5+
	 axN9XsQJ4G+aZFKLRoKQc/ZGGKtb+p9FUp2WlmqBpXz6y0w9xlB94cRv+xwkuU7Qn4key
	 I0HdWi2d1FwoWD4FF1m6zZlXmDuREkYLFHAy3KTGdPqhBhyQPESvdUrK5ZLyLsZgSEfyQ
	 8qU6e93JLxf1z6CLLqSadrVpWG7FC1W9U+xvJ920ywuH+5O/7Y2LN14HJBvc28PDVaiw6
	 biJj+Rz6A8nh3wqRpnpj3yZjgl1YTC31fWee7dS+1z02zYnbIFcD4BahIltGTpGITog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AW+qQSAbN3HZcEJSLaLId7wAStPIwKsublc761Yj+i4=;
	b=JGSghiAus1isgqPaiqJhuOfvZJ6vGRKcnfRdmxfkdDXgzFOISqC2+yCJRrYdq55664Ch
	 CurYiC98r7oGP9Q3hQIbws/p+1mZ6baDoiIGESfQS+n7skT2IGvAheKFhLK/wT25WHyvC
	 OUEpphl7hkCXD7+miHLRlhbAoiGp3bA531Qc9Zi1O+GGiDAPZJWvdAY9xhO4LCFEkmQRb
	 YX++GbJo9Ho6kGXcO206P4BZoH9JXywpUxF13rt61QvhkOgZIpESRKAAwnnFwaVa2dtu/
	 +SkkNt+0ZLmc1/4u0j0Yhp7demhgRL2ewbsK/eLnXDCTUH3BHadYybp5KLbfiH9nOuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=rWt3JffU;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85D3F606A320
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 00:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85D3F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=rWt3JffU
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-387486ad5abso223157eec.0
        for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 16:15:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797466534; x=1798071334; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AW+qQSAbN3HZcEJSLaLId7wAStPIwKsublc761Yj+i4=;
        b=rWt3JffU3epKYWIhWellGBjZMkDDnMqVo5xXgtNbAWLxQ1XIA7BrKTZ/8umkPee2Js
         wPrVjOiH4O5/nj3Ir0eQRBCSn8DLvHZxbd2GtOIVOMyKlZogsDSHiUttQLAQ/i/eDfIw
         dtl+hiCgF6FcSoyoazOVUdVN4jFtQBqbwJbROYXZSphtjwwcyL+qhGjkuYmFr2jVW+A6
         u+pRHZEoxyJo5KCF1Cl1/8r1absaU5zef0jodeHscRwd6jpC1zeU5OuPx1+8lPvtqSbQ
         flaTHkvVBqC2Vvw0NKsLt0aMs+CGvWKCWPpwQhTU1v+0JYJ7uGitW3lgRPogysJpZB3F
         0Z7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466534; x=1798071334;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AW+qQSAbN3HZcEJSLaLId7wAStPIwKsublc761Yj+i4=;
        b=Yg0ZjkhWRm+CHE0FqkcEKqLvfpBqfHGQRe0PbyziONork4h6M6Ih2Hsc1JSZnzVXGC
         56iPOuNUg/IythW9fSNSlWn9PiP7a8KIsesVC4mRzZT4yN6e4BwMe1N/TCrawrurxgxe
         h9q00d4vXZwe2qYiW0MzzO79FjCFyOOpnaJK3xNEclVT8kAmZhHSMs/+k75tb23/qEJR
         nBkyE5M7s5NXG0ICTt9MK3LllfdN2cFaFUciiNnnJy5EDM92RLAbggbkVlqD2qOgrVmm
         BTIgzkh43HdzMMF+vlmbEpBff6KGgXCwA3K44rZF5Pb5iXqwmYZgZz1JdFCSjuKG9b2T
         oKYw==
X-Forwarded-Encrypted: i=1; AL+hErG9ejqBalx0z+cHsGQcXFEy8PUfjAkjQaJ3PH5dd0wLSzQHfbyR1Ab9nbiq2+3KXFmU6Mvy5HwnivGmNBJTIg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEmWuZ7GmH6pwbYWmGbpREMavZyeyk32j/zO2g6nrfBE5sAA+7y
	3UlVYusDaj+SrVW9vp7A71y4hSxDZ2ES8038vYeqD+XS7pSpRVckgZ82RiOLKcDwvKIOnTrDxIu
	l18xKW3TI
X-Gm-Gg: AZFdTZeLK/oWOzvg5t0fRNNTLWPWFPgviitWz1XxVk8in7cWWZBcPrt2qN0+afj9fad
	E3/8as749HTNkHio5CmQH3SLs0sgH3XLcvwqXo0PWYnAYV06tUo9Ki8eXtTHXt9rdgTjlOGfT+G
	feu/WEBBZv0wmP/OjWubc7wZhJZ6WlFgIl8PUMpohKz03pEM5cdhSSm7i+cVNS4ZbpxmnfEzVqK
	LLX317uPxmJg1Drz4u2RZxd2p6XQ2YiGvQFd4ISUcm0uk/lNz3X4o3qh7gIPofov0L9hTNcQ3xM
	4ICUqckhojAcUUpuvmTLqs/FkdLGKBKHZTYUWIMd1P2/JEa3otBjC9/o4fsNHShS8UeRkFnaKFb
	CiUQvlTphQ4vd+HW4bi8WKRxkfBaxnTIZ0oZTp/RGJ1SXJSmwjqm3vIqs/Vqxwoj2NIwYaaq9zo
	KF2/mPKsxQmQl65fLkcp3XGd3O+aDG8htVW6rjkNeMevF78xgXEYqSMeXXSMQ7j8eeQkZkpu6Dw
	cj41T/BYrJS0IKweoDl7oUD972t1n4Vl6MT0tLuBaqDSAp+jxoGTeR1NRelTIS2rdkkC5UKLV7O
	Zp2k/AzmjU8W87uWEexECOkXqS+HivqrBqdJ9dPshKFFCR/XMcOpaCIeO0pfAbWoouO6KMsgTeU
	X820r9u3zPrxc8HOXdDICIYeXb5KbYSFYqjCNqEkmrRtaMIC9fSGCC2Prp/qWM133VKPNOSds1d
	YFpGdjCOIOBdN76yS0PoI59rR28mwvXaK7
X-Received: by 2002:a05:701a:cc14:10b0:1b5:d515:d2e with SMTP id a92af1059eb24-1bc0a410681mr26231c88.5.1797466534463;
        Wed, 16 Dec 2026 16:15:34 -0800 (PST)
Received: from gx81.localdomain ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm13819299c88.6.2026.12.16.16.15.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:15:34 -0800 (PST)
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
To: sgarzare@redhat.com
Cc: bobbyeshleman@meta.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	arseny.krasnov@kaspersky.com,
	yudai@ikotaslabs.com,
	satoki@ikotaslabs.com,
	leonardi@redhat.com,
	niuxuewei.nxw@antgroup.com
Subject: [PATCH net v3 2/3] vsock: clamp SIOCINQ count to INT_MAX
Date: Thu, 17 Dec 2026 09:13:29 +0900
Message-ID: <20261217001330.2669971-3-ryosuke@ikotaslabs.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217001330.2669971-1-ryosuke@ikotaslabs.com>
References: <20261217001330.2669971-1-ryosuke@ikotaslabs.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

SIOCINQ writes the queued byte count to a userspace int, but a virtio
stream socket can queue more than INT_MAX bytes. In vsock_do_ioctl(),
the s64 count can already be truncated when stored in ssize_t on 32-bit
systems. Even on 64-bit systems, copying the count to an int can produce
a negative value.

With INT_MAX + 2 bytes queued on an unmodified x86-64 kernel, the ioctl
returned 0 but wrote -2147483647.

Keep the count as an s64 and clamp it to INT_MAX at the userspace
boundary. Preserve errors and leave the allowed socket buffer sizes
unchanged. With the clamp, the same ioctl returns 0 and writes INT_MAX.

The Sashiko AI review agent found this issue during review of the
SOCK_STREAM receive fix.

Fixes: f7c722659275 ("vsock: Add support for SIOCINQ ioctl")
Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
---
 net/vmw_vsock/af_vsock.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 360e1c3d4fae..f53f58b6f1dc 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -1591,7 +1591,7 @@ static int vsock_do_ioctl(struct socket *sock, unsigned int cmd,
 
 	switch (cmd) {
 	case SIOCINQ: {
-		ssize_t n_bytes;
+		s64 n_bytes;
 
 		if (!vsk->transport) {
 			ret = -EOPNOTSUPP;
@@ -1609,7 +1609,7 @@ static int vsock_do_ioctl(struct socket *sock, unsigned int cmd,
 			ret = n_bytes;
 			break;
 		}
-		ret = put_user(n_bytes, arg);
+		ret = put_user(min_t(s64, n_bytes, INT_MAX), arg);
 		break;
 	}
 	case SIOCOUTQ: {
