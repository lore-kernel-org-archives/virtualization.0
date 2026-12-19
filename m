Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797657050;
	b=3PjuZUndcWlDeVL5x05Tr5p6AXm1ar33E4TVrqiYVFK9mewpnAXmUYoldEpzf35oTaEb
	 3b2UbENzuluPDJKMqhJrp311l2MUjSk4v/zWaaDt/6SC83w3Ix97t2s10w6Muc/D8hUQQ
	 /f6/oMVnhroXkML7ggdPqtO3my9PuFzBW0+2cm7fLHnyiq4rFRJ+278ecELFiEjxG4MKB
	 fzWC60IOMpG8fp8PhXhuTLpHYyvt9toh2Gp+woCuI7NtjXa8193yDBJUiAFg81O3BFm3K
	 F87mNQj+koZM4y9vEOIOnjRfuK8DBaJQvsacPw/3q8RczcBfR2qMdQq7r/QqQIJe9Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797657050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rvE1mTi7HpZlSAt9QBAMt2sIum5Qz1kUIVsgQ2hOtx8=;
	b=qRCG+GlaC13VMU2yzF1t6VucbQ4tdzGoaFRx5sdm4irC73l4aJI3p81D91Yn4GPALlXP
	 9858ShsCqGLRy690QrMzT+N7AH1+Um9wZZ+COlFgncmuEpVKJchQc4F2lfVoLeq9FByPA
	 5kT44lUMwaj0EcRbvh/TuQlUpNSYmbyrEDZ/9atqiPLk6JHqHYqe2h2ImisQ9JY3LEgFL
	 GwLCW+7lWOF/HXZ2dBjbjsNeXMi7JeZGMpwcQkucf0jAvKb0SYvl9PJzKC0ShV+RBQl8T
	 tm2pWMvdlMBCS2FRIsyre+MjxVB2FC8f7EVF6u0YwH8IT3F9UqAKDF0Z8j4/BfIyn+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=pLiNeU7z;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8502E606A32D
	for <virtualization@lists.linux.dev>; Sat, 19 Dec 2026 05:10:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8502E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=pLiNeU7z
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1ded16011so1526406a12.1
        for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 21:10:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797657049; x=1798261849; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rvE1mTi7HpZlSAt9QBAMt2sIum5Qz1kUIVsgQ2hOtx8=;
        b=pLiNeU7zn2DbKC24jJshb0hT/njiHRHZ4gywsQmMNHlqxCwgKauEJ2yBKPkAhGja62
         tk8gC/BeuPEDh+L8OgE+2KL8Db8/2QcguhAMr3KR4hVxC+kviFsfx8D5gESBnipX6LbZ
         Byrj1bjZFhlafPT7qgrMALX6/wKU2eK4zDaUhaXHIAb53id03kUvMS58aN+yPd2AjQDU
         kGdkhVhlLvjXhxzbD7BauDcbNrMuiVxwmo8mH5C53XCCm3881DPjMz9xPRCIT3xRDqIq
         GcriywNACirBXG1jVsIiRCH3CF1iyQkDSWYI6umtkPx45qNi/kiq4b7e1bwfYZ6N5/Xw
         9rvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657049; x=1798261849;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rvE1mTi7HpZlSAt9QBAMt2sIum5Qz1kUIVsgQ2hOtx8=;
        b=v9ckCAnB7ffTtTg0EsA01w9BlouOvM6/j9jgBBLYcGKKs2YpMXSjyBqGbP4L4Pg7If
         56Z72y9r9el9TajA5uDsxKnHvsNH57/ZXVBA7l/ISR6/iH/VpX1N/EOovgSZmoOvrXdE
         cqmNPGMpfI6m6NFqBcF66BILkePCurG1tUyn6eLEG3lGxdBMRe8fDLiQCFS3I92lc2sM
         3X7nL7i8lGVmVtQyRCEc2dzmazpvdyofLmh1d8cnQkFHUMZzrha6014kkvw9GakR9baz
         yT9MKg/MXP4MzYnhZXEKtMbRbOsjMtGsdZpFgLJjX0nXjgXMmm2uWiOjPZpo/U4cwj0/
         VrrQ==
X-Forwarded-Encrypted: i=1; AL+hErF5IV620Go4fZKykCSY2E16cFbZSM7dTmllD1OS1R0j088LkCaCavQZ+PzjcckfwOi4cKRe99P6nwj9BXnG4w==@lists.linux.dev
X-Gm-Message-State: AB4q+uGm/XjIjrTHgQkGxLQRfvmQcI4V50sgYN9zLhLrzxq4/8CI33rk
	dwaQzxmLvNEqqNQDxmBefUU0+cjwJCqk8WKPSDVfk7VElFOG3Au11WuH8YKnOVy+jsvg
X-Gm-Gg: AZFdTZel6y8n2wYtq6fwSwqqQS2MXA/EbsnqYQAQbW417bJAb58DIBgupssbNr7J36S
	rMwReD93utJHxelVjvhYzIYU15P3KjTpQfmACM13Uq2uHOev4XZC18crA9k94619N4Iikypmq17
	eaF5IGFZReosFW+CJLIs1RNQMDhEPcFHQ5Gri657nOJVPeenC84g0kbcu/mPUj2VXfok2x+ujx4
	lhwPcObKPZzVmsfFo25PIrb1OyFm2omeyJVtmGCIbeb7RKmwRFbqUIWbET6S0tDdQ6jbApnidwy
	rnF8Yj5P5+j7LqDeJEtRmSm91z+nFOXgCdtrH+womtPgdD9w/IwrfwpLp3g1N5t9p7dSH0mTw77
	Xb6fD3aekGxpkehpZT9eemZPypPA68MuLJI9dWC/Id8EmPqp0rTMwbjY/1CJ0dSBK0pUBNvPsdq
	3V2zIHcQTLBanJerkTHqU/9Y6CokAZaJs/Yk9cNfqFyCKkKJ69QIOzDC08xJ2bKmZ9QHsZFiLkv
	qXztFPdaNlDtYsvYzDJhuScbpmRJ805SLtF/5hCfrcrErofVhl8fGnqMsPwA1IoxgfpGEnQj4p4
	XPXY8JYi20lG8b13tX7l5gtdxpHqfGB+btSkES4oYV8wpMQF9k6osTV/y4KTE7g57nzpIGxePvi
	nYI1pJDEPuTyO+Sx1a0YMMM/dI5vqI4ZcpkaMac1bHLu3TvBoO86OgjCxMxaCypCWWXwuT2nRiV
	hBT4iT8P3Ch1QaRNsMpnuOjSfj95Yr0XGZ
X-Received: by 2002:a17:90b:1846:b0:3b9:740e:bef5 with SMTP id 98e67ed59e1d1-3b9b6969662mr494656a91.49.1797657048838;
        Fri, 18 Dec 2026 21:10:48 -0800 (PST)
Received: from gx81.localdomain ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd248besm1121897a91.2.2026.12.18.21.10.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:10:48 -0800 (PST)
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
Subject: [PATCH net v4 1/3] vsock: avoid narrowing the receive queue length to int
Date: Sat, 19 Dec 2026 14:08:53 +0900
Message-ID: <20261219050855.188253-2-ryosuke@ikotaslabs.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219050855.188253-1-ryosuke@ikotaslabs.com>
References: <20261219050855.188253-1-ryosuke@ikotaslabs.com>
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

Virtio stream sockets can queue more than INT_MAX bytes.
vsock_connectible_has_data() returns an s64, but
vsock_connectible_wait_data() returns the count as an int. A positive
count can therefore become negative, which both callers interpret as an
error.

On hardened-v1-7.2-rc5 with 2,147,549,184 bytes queued, a one-byte
MSG_PEEK returned -2147418112 before this change and 1 after it.

Neither caller needs the byte count. Return 1 when data is available and
preserve the existing zero and -ENOMEM cases.

Found in an LLM-assisted review of the vsock code for kernelCTF.

Fixes: b3f7fd54881b ("af_vsock: separate wait data loop")
Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
---
 net/vmw_vsock/af_vsock.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 782bcb2eb956..360e1c3d4fae 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -2480,7 +2480,7 @@ static int vsock_connectible_wait_data(struct sock *sk,
 	if (data < 0)
 		return -ENOMEM;
 
-	return data;
+	return data > 0;
 }
 
 static int __vsock_stream_recvmsg(struct sock *sk, struct msghdr *msg,
