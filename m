Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365557;
	b=DVLxe9KM632AVa16tNsVljASd9FMu8gEFQvu2wBL4j+c9LjRjN/3VoYuLxiSbFOMTFhA
	 wys96zZfW/BgUd3oPy+7d0J8qWXZh7JXW1zlZmM6VrGDrRuGGNOcPStpRF8ZdBRjjgcYY
	 ABjW14vnxmzl9KBTzIW5wiachaV4kO+My2BmDBGekjcIp9xOm690ce0ITU95kPqkaAjjl
	 CgDONjsaf9hyGm0SbnX5KK5d9vavaWD1ws30p3hSeWY6OqUfi4DxETCI6PDVhD48hBlzH
	 zk1zqHg05ZyI+f6onzanpsMhQw/8REdASYdwQFO9L3VZWqov6f8xbSjqyrbsOz2x+QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AW+qQSAbN3HZcEJSLaLId7wAStPIwKsublc761Yj+i4=;
	b=EPhA8QCHjauSsAoOBSRoLmm9BlLf92zlOOF1DvRM7bvpB+xbJb9g60r59dqc29xU8N9C
	 NE66kg0rfkLWJlnQo+bFfagQTuZFjERwnGY6zHj2KwL7yr6avi8pny8frC/FFT32JrRjY
	 mWXEmc5Hd3mVq+fxBMAC/ms/3qVR8Crtlgd49IJydxZghncUirnNtd3czMFZ+zWaemnWN
	 wIvGNhANl8vOQgbVT4X14/M3Ry4jLNY6+F+ok2CiFMTNQXABqGc3fCIYFKiuk3iz8bteP
	 vSH99VqTGX5nOKuPjWaUktUFUEBdEvP6a9O57+UIYV218vcLIIwCRTvskDgTnCiFGSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=loCRSEHv;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A59C606A31F
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 20:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A59C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=loCRSEHv
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso557271a12.2
        for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 12:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797365556; x=1797970356; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AW+qQSAbN3HZcEJSLaLId7wAStPIwKsublc761Yj+i4=;
        b=loCRSEHvOOkZwUwyncwSeEwCffxmTllNHTYYn7oxrrInmjn0b2Cpua9Du3I4evhDXS
         vM5baU+b4prrh5EEFuPBHYLK+nu9IUrRVL955+UGWtPCblLn2zBG8Zqffx6ae39NbKAT
         JlW5knlRa5X12DUWQ9W40dXBdjqTX7hpa04uhrFvvx6FVSC3P3Y8bYrDdEhHaGtpSrn7
         zPN0MyX4NZTC671n8S1e4ry6zEVvtYmE+3UHIPTnV9YUJZrcGIged/qHohwXDHJVd+pf
         xC5T41r43THoQTwIy1puvflPOKgZRvHpY15ZhJ1h2e1W6ZqODwDdAD/jlLWDtrWkvb0q
         5nhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365556; x=1797970356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AW+qQSAbN3HZcEJSLaLId7wAStPIwKsublc761Yj+i4=;
        b=YZLPirTOGZTMrfbz4Btbr9yoLxN7wqyu/MRhbxAjU/Pd74AEJt/tNlobiJPlbPTiEE
         Q02yQWEj0V1UJUMfZyZnyzEi+FXSbPpdKjiEwEfX4MM3Dxms2P0S1syAF11Bw7Rv5aj0
         dcP5xWQe9S0p+d7Pux2XnZYnma+jBXmKsJMn770E700GeLrbF1BwjB29l0HzpWjctMKP
         1q6f1yWmzAKfZxWOZSkVJSbW7/VcvQj+nB5SyFXFeNKEf9Z4JBjr0A9jvF4lfD8PSisx
         nXrMyEJj8oimpG/8bJZxCkt3Yyh57AZmeRlg4IaoAz3oDfVw5xDsqUyMNAzsS3ImH4DV
         ulkg==
X-Forwarded-Encrypted: i=1; AL+hErEe3ILS06BXaVnlbh5SVveh+WkJk/qztpK4FWwo0kyWAs5n7L8lFQAAMyR9M+WKTU6aneY+pBXq34w6rYGeog==@lists.linux.dev
X-Gm-Message-State: AB4q+uFk+tBaiFxhJu8vMKkn0c6sTXHsTV9qbUDyF/eslbmg2ZRqricB
	krkDcmwIAfRfdNMKGdLSB/e/xF+QoBrj+6JoFiuNxD6UslMwDsQZ9wp90BzgrcgsZr9+
X-Gm-Gg: AZFdTZdG14vV+53fhh7hqWAh+dQt3l7GGOQJoZhwlM3gjbJnM49aaHn6VNTjBE37fqg
	nd4dSPLtcBRQ5OnTn3kB2yEqT9+nlySvw+Llu+fGnMqx0IA93pR2SEOqTt4ZE9efFvkrmmmQ7zv
	EGGS5JltDBXE3tosSaHL5s/nMSODOosfamjtYFiRv6ocViYztPDiSYQYJbeOtE3/JuQo8Jjtok+
	BWVLZlmlLPX7AU8BEP7Yw4dMJ+uA/Olhgd4aM01UAuTx/xYvhRgFZZS11PNnUPme5fTsJ+JozOd
	cox/YAdCjnC1qDsaOOagqAqbxJpdbetKbm2HVcJcXvEHGuuSuUcEsnvlUHnWNxHlN3m5eYJ2jp5
	cjzFYw1Qa9FJjvgZ4mp/owJJCzWdaKQhrpja67mMoLSeqi4lCHkBwki+ycVpO3BRTxFka3dJej3
	i/gqEoIgfUb7g890E/WjWQzu06NQuYI+E/TB9OA7OvLLJEKJNWIXRrdyDJdflpqOykcE4dc6AQJ
	Ic5FDHQXS7jgrKNA02xQQwPynuQwjP3hYIqfQHTEP5ql24houpe8tnedm3BIukxkag3lmg+GoWp
	AfWiViBw+s48H5Col051PxcnOJ8jhosjm224Hr1oQg6fxk7pY0Z5Jgz/0UlGO6C/e9BtbpdSQWy
	uhH+wg+D7dhSnwjM9rzGMxGXut1+Vuzd/f0eI4NFacDETjX0hmPvD7qKI1UZxAq26BdHKO6eNBG
	Tb8plRgkm3+Q1tJ3aBCgFkZ2M19HuIdP7kqw==
X-Received: by 2002:a05:6a21:e105:b0:3e2:8c04:5f57 with SMTP id adf61e73a8af0-428316d7c4dmr329882637.73.1797365555627;
        Tue, 15 Dec 2026 12:12:35 -0800 (PST)
Received: from gx81.localdomain ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da589ae3sm268413a12.0.2026.12.15.12.12.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:12:35 -0800 (PST)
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
Subject: [PATCH net v2 2/3] vsock: clamp SIOCINQ count to INT_MAX
Date: Wed, 16 Dec 2026 05:11:42 +0900
Message-ID: <20261215201143.1215653-3-ryosuke@ikotaslabs.com>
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
