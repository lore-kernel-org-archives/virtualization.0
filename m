Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365555;
	b=VXmTAyl2kgQdGoCS/QgqDtmciD39kcjC6uwe0i9QcGNghsHaTGfaKD3TmV00uw7VYVaP
	 LY54bIJktyqdGP+nO/X8iNonKOTR2srnV4TuhXuoswvtjb9jLm2EDvxPjuO9N/K+7lw34
	 G0D2WwWoKk4UM1VqqGq815Kdi2QrMRbnZOyxlysAOUJH7CCjiEVHNIKiFnKF/AomiQgCr
	 oSKarGbNgAT9ARfJy476gGY9qQ51oW5Y4rTAfQzP5pLskmDpXe8ljY2IWUMsV0FMNrL26
	 JgUzAQBR7OM+RZoaF5ihmgMadcpGjDkEzKtq6kIEhez6DTWqtQM5TU2ZeoVKqRawQhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rvE1mTi7HpZlSAt9QBAMt2sIum5Qz1kUIVsgQ2hOtx8=;
	b=T125TRh3QR3yp7u9DpNwJGitYTYZw3TyR65IfNxHOeDCcyhterdr2HkdRo2mU3MpHitk
	 y5xPAEPCm2SmaRoScWlZkDxBJXdq7VR0Z/9qEm+vhmQv8lwESV6aAzLkSbWvmXXeCkVEW
	 +2a2e0MXtzOLDbLwH5O0A1tI8APF0P9KOeD5Bn6NrKqVTDTBkhrCoYMBHb972+RMmePxC
	 L9hvwyD5J117EUttWxWnD0y45FQRtS4qSCEF3ypEo8WaACN1o3LpKfjQdzzwMOyrXjbAr
	 A3AYTAX71/ur1oEjpEoT8rDaq0rQj2tkFcNzRWaRiafE/GAhDXDnawVGgM9ykrqsknw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=oi7pD2mJ;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF502606A332
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 20:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF502606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=oi7pD2mJ
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso490478a12.3
        for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 12:12:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797365553; x=1797970353; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rvE1mTi7HpZlSAt9QBAMt2sIum5Qz1kUIVsgQ2hOtx8=;
        b=oi7pD2mJv/iYjJz88RgPzAea9c17MboiIwuMqZ/K1ZpFztoHbdEWgrFkhijvufdKfD
         vOjoWU44oW9Tl2N34YmDmXAzOHUJTrR0gsDAQx6gH3J0FX9LfujBHy0t3cW2WKh5MeIK
         /A7NJJEP8MhEUaOUnOYZiozwWq47CIwXp4crymJ9TXBslGw7+EhokzBV7D89tycRDGi2
         kPGiKl9IwX3Rhdq3TOXsFKaxR+74pAbO4U7jMDCl0FSuBB5pU8lozvabR/4gP8/1tSCh
         DhGEALP5Tj7kxRiVFH57tlXM/dhG//zlJW5N2w+JhkntsvPfE/3fU8ieKLH1OqMJ9f0U
         8UAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365553; x=1797970353;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rvE1mTi7HpZlSAt9QBAMt2sIum5Qz1kUIVsgQ2hOtx8=;
        b=K97TSJmBOzx/BVvitLPBbp4at7xuEGaZO5O0O7dPcQlu8pMYVRxF2PE2gAno+8dTrj
         +Mbth8oTjmn0FsItfz6E5p4xyoXsjnNJZ6K/M/VJ9XVCpMKpyZZ3XiH4uLLWosFC8wGm
         SAIxxtHMCMKQYm4bXokDA5h0YfLr/ySckkVE7aBemS2ddmUbFdtD/+10OqWu/6G+61Xx
         y5qQ1OwdX1mHMoApr/Wjnymb6c2fuYpGcBE1g4ImCxg2R3woUNUg1IeazqEDVBYyDdkc
         1W7PChGqcuCGQloO3JMmLSdMRyfeRAXgryOOiqbGHzGxlxXyAUMBzq2xvRgYfPLD98EK
         JTZw==
X-Forwarded-Encrypted: i=1; AL+hErFuWi23w7l9Nx11/xgasBquv2gdVOy3H3TUr261KXF+33+Zlapy0Z8YNyL8mPkhicoU+U3NqKfjh+tTCJN9Ng==@lists.linux.dev
X-Gm-Message-State: AB4q+uHSVUo/OzwdLqE6xGqTSd6IO7ty4G/WYxhx9svkY6WTgQf6DrXI
	GXC2qu1DY1wLu3/t8szi3cu2+wIpl0J161xfS6orGa6L3s3mhsfTrQvu12MFKrfkGX08
X-Gm-Gg: AZFdTZeeoLbA2/t693er4pNUtuUp3w/iHLkZ4Dv+Emvr9sEMRwTuxrTn/D1d+xDyLs/
	FnD5BQIpcS5gZDCQY2vVXdMAZaE136NanmsbMXZRKBp2VC5l/Bs/PHrmItMJrgEUG+h45m8Ut/6
	vjb/1vIWGMpsOeBtbllzBfQ/sKrswv9Cqgneive8UVFsGFwLbv/MIDgTv2jhjC67qqCZGnyMDHf
	kDO3vrmTCzlW9V7Dz5vfp4XZe2wAi73Ni+btmv//703JcPuTI8UztCxxpEp3Iq7mcIUjhz+Lsq+
	bBIdKe3mFo33Q++cIAJAkg59r/T2pLByeacDafdnpXsogG3ECW758dDpdpYklJAiKjM1fZHb2l3
	7BZs6lXP68X5xHUt5RoaDY7m8vIrKkEKbJS9Ac3nKjJytJTfGNrKVyUVDgUPHb8GndXXM9vlY2E
	+7oJw9kEFvmbVtDgflDcH1/+fUL8OCszotkKyxP6YNfUuqCttu/umd6BEAX9sDfALRLcoNjo7oL
	TlPFFUTXdX1FDsrCgexwe/wnGGF4AaL9ij/nHKzM+27C9GC++9JtZYoDJhzHoAVJVFP2NGFKYbX
	G9s2/ooMnDqo5UtcUpahHaVt55b+P7z7ErlCZXkAuTwAPcSEVvsR3SHeDzkHLNthg+zYI3bYqWX
	KGPAyAm4U2AprGEZh63/wXeSos4vx8IlUrDi3rcIWmqc1uvKeadCnGZ4GWtD4/NJcrBpjHSBS/F
	fx4AY29RgzZK4=
X-Received: by 2002:a05:6a21:8281:b0:424:d0bf:e02d with SMTP id adf61e73a8af0-4282fd08d07mr412474637.19.1797365553124;
        Tue, 15 Dec 2026 12:12:33 -0800 (PST)
Received: from gx81.localdomain ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da589ae3sm268413a12.0.2026.12.15.12.12.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:12:32 -0800 (PST)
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
	satoki@ikotaslabs.com
Subject: [PATCH net v2 1/3] vsock: avoid narrowing the receive queue length to int
Date: Wed, 16 Dec 2026 05:11:41 +0900
Message-ID: <20261215201143.1215653-2-ryosuke@ikotaslabs.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215201143.1215653-1-ryosuke@ikotaslabs.com>
References: <20261215201143.1215653-1-ryosuke@ikotaslabs.com>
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
