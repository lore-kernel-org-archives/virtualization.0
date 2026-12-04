Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.215.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796402150;
	b=EPHaWqOiS9dpGJyqCYphXq9dDn9kXBaIkD3rLu6c/PuqHkWMHRXqe1neHySqk1x34CO6
	 cIrrr2tJTYpGwiD+QeoKb4QH0O6zK+t/2dlH2ZqLMBLoFnWGN8bCQAmW0hYunXwNKEAQW
	 nbe4O9E/tKq0bfa24dmsKXwAQC5k7URh70WatvjrOQswAUkXmeJZ3YNHZ++8iGHmnwJNW
	 fGz7UXrGGtJqjBxoQeTVJq5qYk5ttloFYFS1tkZvnvJstSYOHFDQBKljIrk36sjmTyeUd
	 +UYva7Koph5vT7JXYbws2MwMhigv/LUjzlV0S0ZkJd+kNuLoSXyeh++oG90iRXFrcNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=+gD/CyMyEe2Z8imrKCvdE4wgEXSyM4BmfFtbDGJ8WJk=;
	b=bfcMdFVXrZEerR7W5gmDSWuKeNuVq1B3kFqORGxwsWATszlovJOzxbCJ+YzC0b1Mmr1r
	 8vwyEgWZFp9iLstj62Ba1qdN0Y/ploA3nmwhtWLtaB0vJ4GX6cE0H8e1+2iFpvLQIJ+kK
	 nNPiQCn8ScHIBJBaX3CTtijY6B/GeA7PDkarjmIN+a4Zo9FgmoKDpKvitrIFkns2yqLyl
	 QhCSD1yLZOdgNlfLyF1hS/Uy5N+XCcfM5T34cFHHj+aMBOnI5mA5Ocn8ljH2xqHo+BhUX
	 mp+pU7Lvv95Qk7gCnM9r2piqk2Azx9we0rpxe8mMhHndbBTyeKhXswlayoCkf71xMIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=iwcVOet9;
	arc=fail smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0CC1606A337
	for <virtualization@lists.linux.dev>; Fri,  4 Dec 2026 16:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0CC1606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=iwcVOet9
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cd69954c755so1105681a12.3
        for <virtualization@lists.linux.dev>; Fri, 04 Dec 2026 08:35:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796402149; cv=none;
        d=google.com; s=arc-20260327;
        b=cOlRxCVl+F7q0o0tt+ekS+GSv0IxHSBdOAHd6+VAIqiMdEHG4OBbeZ7BrEpJDoMmuF
         jm1JizyuI+jU9oqj8yQPJINSFROzf/xLysEKBQ45O/aX/Rvu/1VeNxuOEJ4Ed/QovEB8
         XLfMCqvhuMJORWFBxuc3H7A9vWL85it/htmRkRy5xPxsO+gogxRh5SvWrVEzLQUWtKm/
         jFjfbWH18lpp3cD2OrWxoqjzze1u9YyGe8PFx3LpFDXJNewKFa1TOdYPyiUg5+JqIPV/
         gk0ZTJnxIJIh5nO5/3mAMePgxrLUnKz8e5oUAsPIJiXaZHvoCg2bbTix5iAgXrryT13q
         DVMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=+gD/CyMyEe2Z8imrKCvdE4wgEXSyM4BmfFtbDGJ8WJk=;
        fh=5KtrZ/OdYDJ3lbQlP3I4oa9JRUbU53q8GkwsI+V1+No=;
        b=IIrjYtS8ozI7CzaGlcnO3wNdJUE3JINI8LXi9hqfTLkXLFUwwN7YQqwJdJiieod5Qq
         ausBs40q3n98oa5tMixEmZij/E9RyW/J51FuunRP35exJwX+JhWxol5EmrEqc7X5B/pi
         SbEYfqNmh4bP+65tmwufJhxujqbrT36uM7hS9hratZk/hG2dIoQ984GhK0LoSDKffQUH
         cDmdyJP8dEN01HygVH7iicQhuC9UQndN7Xq1njaJ1l4ic91LLkEJM8ErRSR3J41j7f8e
         WuEPthDeWqlVCDd49rVIKxxMuT7SLB3UX9UbbXUCrNrl655HG2pUVZsbFD+IxJQVZsCf
         NkNA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1796402149; x=1797006949; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+gD/CyMyEe2Z8imrKCvdE4wgEXSyM4BmfFtbDGJ8WJk=;
        b=iwcVOet9/i55NbVxZRZcDj8EDyLVij4NfzfjqLgknBTFGX5N6Ae6aJKvot2V4kLg/B
         zBi0+rYb/3TNBeLHT/HU9m4AJPUJnZSujrdbqZIKsjL5PneURY6LjSn5fVsa5cDCLAmz
         DF4pR67sdxlkQonrb5ZVOiyyYM4vMzv1hga7zWbIOdsjq2F7TKLQY+AyOJIRU4fnRKgp
         zwbEqtxX106rlz0r31V/gnMH/KHfNQVOdM9Mus98P2v6RlCaKo4QQCYlopAs6wt5G0v5
         tLYu2K5KJPHqBextE78MDFREGM6RSLDP0uuBIuy8B1WAcNHyWXPFd83YAFK2PHqZq5CO
         QRCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796402149; x=1797006949;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+gD/CyMyEe2Z8imrKCvdE4wgEXSyM4BmfFtbDGJ8WJk=;
        b=ddQPT5FHAf1qoZHZ/Rpq0yzT37F2eKmzoqlJzV2l6A8CR/FqA6wVKyx8zRHQaJ80Ce
         ROD5dTi2w7D7TGJ+u7oSP0T+KhEFVZL3WG8X37dg6V/rmbSBY9QHz5+N8M7atuV6xQT9
         Ddan3Tu9OldiClGt0j8c9qnLPbh5hnfY3WsogBrYFIdg0Pfw0CnxGrJMWQ3ZaRWVFzKE
         mP92V0y81s7/uMLeMPHMeloz3HEkEp1oyMGI8PMjUk+0XaEoEFHplbv7Fzn2uBzGcHR1
         EmfbRaQiAotdSZlOAH+IPg3fmX5fiJDyBDT6NaMO4rLeuAxrX3P+PiBIL8QuFZ+LdssI
         Ur9g==
X-Forwarded-Encrypted: i=1; AL+hErELSwY0bRftWIzB5+qYLfT0XBlYAtgI6Pxwn/VtaSQaC/XN+tGjEbCAVKZPhFaLA6LV3R9lvkhRwCvWlFwZcw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHmspOMuX3XY2kwvgaGoMipyYyiE5NqExUGwrRghTCqpca0olwe
	SHOBcGc57p05UsxoxM9Ok0+6caN2rZ40SkYKgB2231vMiavmFkRyYckGiX2u+9bgHRTkt+RJpcd
	yZF3pKYUuScMOuHamCsJdES8JLZ4nN2t5b4HAaE/SV4U=
X-Gm-Gg: AZFdTZcyfHRj/bXNoWPPS5YL65ywBj6SANsgDoALU1hqJIOHZelwtV2t33NVtx/7igO
	G2muHiL44ra1gDNtRuZ/bCIgPyxXAxjnfvCKN0KC8O2vnYLBRtZPOlXaJOLwF48IvhOuLa+f5rN
	aJC0Pe+kcchPUebP694Bt64k2el/Q1g3+T8pgMYPHqWRIjDXdVapJmITbYgeRZZVQRIqrWenp8+
	/Lr+PyMmwq014zh5x0m5UKLji2fEeabGPBi6fWAlLmR3bDCeTAG9V4IX/MCKDv0wLaJvSLy6kSK
	xMWJ+yOoUORZ7O3zK/bYYSN7uqMTGVR+T6XWo391nOIAzhiYOH3k2m95ileqQAehdu2EldB0BAs
	9XvKTBc4KevhrYkr9D6S2fqVK3ZJsY2JMOQZrEYGsQ60w1W/faf+nHO1LXjPWwwrfNgYeQq5OcU
	fZvHszOvuM1h6OTZmQ8jFPmDjFREskvalZd1/agslL5HjjCGCJnnhM
X-Received: by 2002:a17:90b:3f0c:b0:3b3:fc1f:a5ba with SMTP id
 98e67ed59e1d1-3b5e0694e09mr2321034a91.44.1796402148697; Fri, 04 Dec 2026
 08:35:48 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 4 Dec 2026 10:35:46 -0600
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 4 Dec 2026 10:35:36 -0600
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
Date: Fri, 4 Dec 2026 10:35:46 -0600
X-Gm-Features: Aa3M54rJG6KgIoEAYzy1v0UGuPhrAnvTXc5oNvBY3yZTr2PJmwu6VlZYcol6xb0
Message-ID: <CAN2NGG68dKx9L5sezmDhBNizJVAMGUPEnY0S78---NLRa-frUA@mail.gmail.com>
Subject: [PATCH net] vsock: avoid narrowing the receive queue length to int
To: sgarzare@redhat.com
Cc: bobbyeshleman@meta.com, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org, 
	arseny.krasnov@kaspersky.com
Content-Type: text/plain; charset="UTF-8"

For virtio stream sockets, vsock_connectible_has_data() returns the
number of queued bytes as an s64. If the receive queue grows beyond
INT_MAX, vsock_connectible_wait_data() can narrow that count to a
negative int. Its callers then report an error even though data is
available.

Both callers only test whether the return value is positive. Return
one when data is available, preserving the zero and error cases.

Fixes: b3f7fd54881b ("af_vsock: separate wait data loop")
Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
---
 net/vmw_vsock/af_vsock.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 1d7d53542724..3bfc0bf9bd1d 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -2468,7 +2468,7 @@ static int vsock_connectible_wait_data(struct sock *sk,
 	if (data < 0)
 		return -ENOMEM;

-	return data;
+	return data > 0;
 }

 static int __vsock_stream_recvmsg(struct sock *sk, struct msghdr *msg,
