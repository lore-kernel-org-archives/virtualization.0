Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466531;
	b=ZJjDBBM0nrsg2NP52v5ltILVTEZOGFuGCg3sbnmXeenVCqmsKMoQl0A1j5CgB2pCmjPU
	 HCGPuq0PKiqpYHLoBnwIvZRvYNqmqHc2sM1lM1W+XuXggBDd4MpMkmcrAI/8xV5rs8BpU
	 gXxgmX8hBxLglzFvaJx2XJXAdbtB4mQ8o8/57AqPmYvk+iv+LvwMFlIg4mL/2bU+lNw9A
	 jJ7NAeFbdow96VhkVTHPpCFhUcYYxH6nVFeLNNOqLYhcPmSqsiTnVWSkH1Q9acgsBM/nY
	 awkNivQH0itK/Cp0fOLeKHn3lAMkR/xUqDM4mez1Xi3H8p/1+YcfPRe82TQxL+9Dq7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rvE1mTi7HpZlSAt9QBAMt2sIum5Qz1kUIVsgQ2hOtx8=;
	b=5jTP5ReeLykp38b3yj8BG3OGRqfB5a8xuj/7ynebZwr1YCcjKh/+i1bCpT7yNlxG4jOu
	 ilwerArUqaD5eGUdi9sTF1H409ekmc0UUL7sFZRdjB5PwIkZfkn6sJ591dUbUs88I6ztM
	 n/0XI+bmu7xY2oMo0+uS2eC/Lx+dnPJ8x3L1iuVWQSEcTg2Rz3xOSxOoOrAt99dMSABH6
	 vIx5RjU7RtzIWXPcXq7MlfzC3Ni6WqMyEW4wz/O7Bi6rXlEImAD1L3UCUzXrBl2R1VwV4
	 YTJtkDHQ6Jo7S/gpaTDmi6tYav33PDtOFN9VIlf5XY9CskUIeZBQHm1VTwW4b3Ccwsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=aQWhAhki;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63860606A31D
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 00:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63860606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=aQWhAhki
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-170135e43c7so109628c88.0
        for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 16:15:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797466529; x=1798071329; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rvE1mTi7HpZlSAt9QBAMt2sIum5Qz1kUIVsgQ2hOtx8=;
        b=aQWhAhkimAyAjoU3vnF2fSC4Mf6vsmATW4+UR7aklF7w8KWz1nnuyf3933VDPqhWYO
         5TBmrasossiMQXym2ByK9LoaIcad4RrnYBl/F//4vXJh2okYS1c3KZAjzG41vyvLqYYG
         x2B1aMGuEsGKBYOuNCFDbvTY3tPMjRYUtiqapDk+h/EB/OoNvCRfdW+Xb0svIfBLnzoG
         9491RYG362q4Tp9mkZi4w/UM6TsKLqH0Kprh+xUAvbwJA3FkEyy7gB9ko3EgbKMtjlIh
         I/1PFI9bqjELlJzVGpX+pb5VFuY7yQxToHjRfcuvwAiEuET7yRatIW6XTX7pQ5HwUfLk
         QQ9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466529; x=1798071329;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rvE1mTi7HpZlSAt9QBAMt2sIum5Qz1kUIVsgQ2hOtx8=;
        b=CvEo5gT77562GrSsyFBwz30D4U+CT0wV5VpW1O6FsIShGH2G7pP+FV09Hkj7Zve3Vs
         AAKcTwzuXDFEdqjP9xWWlhPgYJeQREAYq66HmYIwkU0V3ueER+Qt9B4iU6txEpVGvcsk
         QVD8HuibWHsKnzRZ5zgMQBylrmxJrviIVri+3/08g8uyGWuzrsY25VNGNWHnf2fCgZRJ
         FzNcy8YUdH5JHUcSNmunF9zRO/gICouHH3p/EzxTxvpFJKL+YmQOHYJGDoe7jzbUhBFS
         YmQuH+iQ/jOryXBGCgb/5P+ZI0Scc0e6Ga6PR+3kjiwplvDJfFe7eCzdpwyhOwotmWuE
         c9vg==
X-Forwarded-Encrypted: i=1; AL+hErHn7HJoiE40uHthCWmy5Y1iPM2jKiRfUoBU7lFt1lEqH/vCEal3g++jj0c6jJlLTGzDR5Dh7bTc81x4fcfAGg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHGa6SpzM/+AWXxjiGfu40dRlvhH6M3n6VpYEbeSLJx1KgtmAv5
	sXO6gmyKSOrD+tgZvSdzxNA/sv26B7UBAqFKbVLwkEmYoZWFaLZ8BEkFSu5cniT/W3sN
X-Gm-Gg: AZFdTZct7elI100PBE8q98+jma9HfRzeunTzz1tMArzixGMIfa3pzE5SqZetqnC5w+O
	CA/hxlfn80LhjFT3zRV5N027JdOu35NQSWe+97KhlAxz8YHvUR0jM0/QPoRfjxzv0cgsigJoVgS
	mm+udFzcLef+j1elL7hPoFQfE2X7lLprEm0Rg4Kvy9xjW21u7dP0YwnIxaxli7ZfW54li7MrROZ
	NI1ZagIXh70tpvSboYIiv1gN+Avh2KufR8xdnkcNB/bKTrhKr9qBUYlFbZph1Nfa4f/zMX/uneS
	0ZeSe525jhYEug8pLnniSpLWz4GNarQfv73C0abwsu9YQmKCI4Zag23FokH0BFcoiDgn++QthdD
	8T3PKRYCNnsT04QKiET+uJyuw+mwxLZnEVj7Iri07hsstJXRGDZ9aufGUUfc51zgj1V58wdd+Lq
	kwHLpKMz1xZqlB90ZRP6x3RCh9XY1tC0QyobuK9n1ZSfZSYGmqXIBDnp17vpPfvx0xmEf11OuPB
	5k/cTBvADELiZlmG6JQcbV9t0Ny7HbVMwekBKOZh0kPUs0r552Pm97YNZwO9e0OEj/3YJsPguoj
	+wNcbS3CcVuWhN2erQWPornZk5IneTNNgaAn90mAMPiF9VAD+ZFQnnnEtuT+PeSQsHvt2O4GkLb
	i5Lgt8HOybztkDrqoP47JGglsR/TI2t4wecI13FiOkznvvKuTiBOcoEFG9xl4Rt6Hu2u52vEpYV
	JP0h/DrZZL7TzWoJuqy8bTU3lgLqHi8aRo
X-Received: by 2002:a05:701a:815c:20b0:1b9:5994:2faa with SMTP id a92af1059eb24-1bc0c201bd0mr17859c88.27.1797466529445;
        Wed, 16 Dec 2026 16:15:29 -0800 (PST)
Received: from gx81.localdomain ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm13819299c88.6.2026.12.16.16.15.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:15:29 -0800 (PST)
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
Subject: [PATCH net v3 1/3] vsock: avoid narrowing the receive queue length to int
Date: Thu, 17 Dec 2026 09:13:28 +0900
Message-ID: <20261217001330.2669971-2-ryosuke@ikotaslabs.com>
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
