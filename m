Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797657053;
	b=MUSpTiLGwVb+w7RyAcEMY4LYiAE3mvng6x1PtlWtiiBVZakeSNBfGV0QpDjA8ROmuF+p
	 3FzYu89l0YI4+faPpbm092YN8e1VIt0BMcmJD27tLF09VNLiPcN8WKYmn+e+kzORlLy0H
	 /rFHLU/vRNdD+lj9462wv99lvkovobYVDPKGvRhoprCn87XsldQ3ZlspHM0nCfZMp1ieJ
	 85CsjMVbZgWo3MnKB/HMi3KgOz+RW5blCR7Fxytouehqu3fVPq8f9LcOoKDpq/FDwbvQd
	 ghMPGC7fiAu0D4Gceh2ILEaOkN5dq5ENB+rp9t2BuLJclyEnGsjZvi2/s9AcgxWMvQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797657053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AW+qQSAbN3HZcEJSLaLId7wAStPIwKsublc761Yj+i4=;
	b=PV1W9g289QyjrnBZFIB8c5hF+wXAbBm/eBpxRB00RFsXy/icdTNuJFAOFkvkdBdiJ2I5
	 /IvAU6ijVCbLlUX3ou/r07oVKLsUkPSSwlu/jZ/PNi43Sosngv5It/LS+htM1J531r8+T
	 /BvXb6YQxhWpcnfoOXI1WAk3ZztB2X/QfGuCM5g5ADpL+HebevFxIa4pXDWZSRN/B4zvk
	 5IDTmso1YDCbVJazEikdRBeuFTM2OithFKj0cA5raiWIVnma10/h/Bc+7eQQ2ZmG6ellN
	 CEAauPQDzQAzbQyRlGECnTLPmvl54txOh1Ou2gK3gQBm0WXH0wwv9QML3JH2tGmX9Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=sRo1oAo8;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B325606A332
	for <virtualization@lists.linux.dev>; Sat, 19 Dec 2026 05:10:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B325606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=sRo1oAo8
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so2500261a91.0
        for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 21:10:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797657052; x=1798261852; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AW+qQSAbN3HZcEJSLaLId7wAStPIwKsublc761Yj+i4=;
        b=sRo1oAo8FCUvXlI7JwttMvQprh2wjAuShyLIk+pFpOnhaOVP2QVqRFt1mfyQV0UCxr
         IWacbEpeVM6Y6yFGw5+kHKav6bbwLbi0gRELxu2+Z+pMjnszEX1XzVw8kFOm6vgQ1DFb
         vH/do7TnIwdLxkCQpwz01vH89hXl95ViXZa94f4ZwLxNTqhFkU4nJvn5G5ZPmiSo2Zsf
         t2B7UCYAFghkRZ+rjEcmcXp9tfn8lkf+l5EExedw4fsH5F97vnHQvML16ls60oztyoco
         s8I1nyDweHP690KZ7qjzm6ghUKU9YUPe815Ea4LWTJo2rmlz6ofdggfz1hH7l7DizGQy
         E8CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657052; x=1798261852;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AW+qQSAbN3HZcEJSLaLId7wAStPIwKsublc761Yj+i4=;
        b=jYVj6ptAGZPTlIJ1jiKg9Mae9Ay9BUMlwRnmfOFE4XB2o3aYv9U7ZfHScU7GrEdfrR
         gAdUwX04kz1lZ8aMTnmjbrb0wBuJB7n96tdEHXa2aR2zK8BZN/aQ+3uCDb+3yO1i+iom
         4kZgPV80YVITPmSTBN698vVs9qgDdaOo19Kl7KVtgKDIDZQsF4JZW683SZriD1duFjM2
         xhsmupjiJ0ezcg6SsLkFhw3rA1sQ+uVi9uckoKfcOJMIt9IUHmLE2ZVppS5/iXsrjMA9
         fVqopucDlDUBGYGaegg/7oRUaYci1tI2ngYTXB371VPey8nkEebj0AfjNFAnJuDe/viy
         FTKg==
X-Forwarded-Encrypted: i=1; AL+hErHktUWrm0sG4U5WJ6u7ObF75MhlFYn7g4Ujmz/WMZBy1gey82mtIJ4NENUzuaxA9QLSerXwTmQebUCBDsrC0g==@lists.linux.dev
X-Gm-Message-State: AB4q+uF0omornr0S69u0G9YSw/QEMLkp0E5Bor4KrJ5xnoq1qTHLm/fh
	DBS2DokY5/MFPIZwzT1Lguha01aaLbbiSDl6gT0MofIrw7J51vEkqwf7V28zKAFLGPvE
X-Gm-Gg: AZFdTZceF+X5XPZw2oC84mp6daZqVbiKZosQb4XqcMy47DM+tQhcq6cSxetxKIcQayx
	YBUSkj7h6VG9x8IY1Rwv3UJeTr1wfgjRrXg2SbgZ3Qudbt9QZyh/I1NHcUQfwYCisoZDsvA6ZuH
	uHHBWE4o/ApRLhRIb9thd2Ht+ejrKHZ7b7t5NaM5WmtS+CKjrF5B9lLB6CtV90u3z2WsQbybW4r
	6LckNfuFBAMC/FmofxdVxSwIBlh4a8eRvlwiy2Pyf1pwUdn331ozWuJHCQ0zIUj/hZcwjzkdUCR
	vz6ngRdBNrchavytMQ4gXA+3tqIw9s7KmsVlOYSqOJpxw/GCUVZKAhUOffyu10h11wOgPI0n3wU
	QcadUWoonDQ1PUwrh4PYCUIevOuLh4RZw7WKEncmwHIVfAEB6LQOK7ZZdRYtVRNu1u0V3uwejkp
	KsnsFkxcGCbt+YNRRpRz6Sp8iqOP12DANFfa4avDuV9ce3jSa+Bk0vtK2DXJ1fa9AxHik9F4hao
	JJwD6alSVu3J/QOvEVKYIfX3EF8GJaCJV8gOkIIUV3yMvEL+pRb46PPHUgh1PzYFPxwyL/GRJU6
	rxr6BTFXNZ73h/GnS6sNLGtzoSVfZa5RiW1gaeW67sSQNdfhOORe2357zmAgsDl6yle5LQZU75R
	fxxEECZSC9IDw3WctcppKAPjM19nUdgrBhTX3d6kWjTbEsKGz8LgKmjz27vRxg++vP8mmFkbSeE
	ct1v2UXUT0H5XiRyO1ELFwMxKlSnDlS3dC
X-Received: by 2002:a17:90a:1648:b0:3b9:b6a9:32dd with SMTP id 98e67ed59e1d1-3b9b6a93317mr399525a91.10.1797657052385;
        Fri, 18 Dec 2026 21:10:52 -0800 (PST)
Received: from gx81.localdomain ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd248besm1121897a91.2.2026.12.18.21.10.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:10:52 -0800 (PST)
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
Subject: [PATCH net v4 2/3] vsock: clamp SIOCINQ count to INT_MAX
Date: Sat, 19 Dec 2026 14:08:54 +0900
Message-ID: <20261219050855.188253-3-ryosuke@ikotaslabs.com>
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
