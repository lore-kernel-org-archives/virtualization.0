Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832813;
	b=VfEmEt8b66hIVGwYR2Ks11XTLenreIa1zznu9ra11Luem6rhygAfU2OJejbvhQ+T4EVA
	 f6OHVu+y0CS9QcOAcFcOOWw+5gCt+65ZMTuxEqp/ZG6Xr+15Tf69risz9hFCHQOelnGIu
	 1T1Xcm1jMfrFqFDzEc1fZudP6Tu9aCwwEwCTzMeWigXAgwzjp2pWo3o99MBsx7yAIYHlC
	 XggYtpnJM11C12HzatgEgUoEBRb8llVSZhPYZL94mvC8oLPOtk/i9g0l0s1F+vXb6x1zk
	 rvlUIrsqWPzx10UbeAoTx2shNmz8oUioDIF1Lq4yLvRgbbqZT9STHqX8fwKoX5MV1Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cj8RVelNpfzdwQXoWzh34nzNMBGWSf8uJjukmJFqYiM=;
	b=noYab06m1ImIkmxF/yEkQJrTsckCfBH4ievfqiKoe6ms0sxQOwenwZZboiSq9Z9fbQEe
	 EjJaKp0Nb25aXZ7Llbpvh/bHoCJsRzNZuLM2WNjuK6mNU+Ykit0iKZxO21wmjeRTEA4Ws
	 +WmZtYJHAxp2w5ZBYAjlHB+2RjO8jRsA6G5viDGZlAzD7jT5+N3Po69gG0EpJU2mrbRW7
	 etfBZqdyqG7Hi1HJP3VnU80sV3QvX6aqKaaTgbnPVjIvkXXrlri8XL/Ivkp152TkJVwvK
	 dAhZz6U2pK3AB/JItVpnTgniSJ5sTtTVFaQamGGnoANaGATTYgHZ/UxY0ohzRQxtUSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BaYuRI9d;
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB50606A684
	for <virtualization@lists.linux.dev>; Fri,  1 Jan 2027 19:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDB50606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BaYuRI9d
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3c3a4fd22deso69617241fa.3
        for <virtualization@lists.linux.dev>; Fri, 01 Jan 2027 11:46:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832811; x=1799437611; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cj8RVelNpfzdwQXoWzh34nzNMBGWSf8uJjukmJFqYiM=;
        b=BaYuRI9dchVBPwzASucfpVKwA6Xd2vdjfobuNxczonQwfUeQ3oo+iJxkniNRR9IrAh
         4NdiOuD0b4L9PwH7C4MrfzA4oa4k1ZaUQuMw4WiZgtHC8d8DxonGzazaHU2UFf9Ocxdw
         sg85KIBp+a79PIMmeBZXAD2KGnrvCJi1takPCVUhD8o0BgGOvuu25a2F4BR3V+bRuCUW
         sZBxink5dQ3UjqKYCXkBG2Yh/YnZo1Jlrsjd4waYxgpiFHP4xFTAeLW+Quku643ysgzw
         cbbu5qKnx26OoGdU/gxsj3jPeyjEUUPSEV7RWLOor5UXUsziSryA+W8D+qwVeqzLFndj
         CF5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832811; x=1799437611;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cj8RVelNpfzdwQXoWzh34nzNMBGWSf8uJjukmJFqYiM=;
        b=bVVUoIpnSYvETgieZMEOwzP00yA5Gu79+knpO9HKIBC/60EjG1CYcFGLDwQM0SnEPB
         WwiWXbM6bBSdpBGfyU5fiTPd7CbkscfugZw+2LYcCXTZlQGVv3hPT4LZpC4BIlgeeCsQ
         Lne6W/2xb565fJ95eUofJLm4oDYqAf9vxHjMpQFPUW3WhVIPBf0GlhcMs368E0Wz82GZ
         UorSx7QxT9gqV4vM4ACxCdtDP7wv60lqJwevyTA/IEVzbtG5LbYdEc2qvO/wkB6rMuR/
         ZOqmC0FbxvQbj5kQauhkl4NX7jB9aPzLBlmoM7e2EBe6YbSQxq/K2mmJqYiBSQdGTDav
         zATw==
X-Forwarded-Encrypted: i=1; AL+hErFwzA9c5ZpTrSEte/yQ9IdPkluit5i5mggnM60o5A5Y+J5xDFJy3n3ZGbOfYgVeuHxlZXWjFmX37yuSF1r5dg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEBxI5Plmlgi20F5frT0eLzKEHfaVB7i2gmXLDxQDneMnMB5hfI
	wToO8nj8lF9yIiixotNgQlLxo2wg/iF84JBEcAjvsz8Ovu+kVN/qDX3C
X-Gm-Gg: AZFdTZfloXKOQkfE3dXTI0IV4US4Fk/8da3pw1qpgKxCtWRyLCiCy9Bz/rQjxAlVwj2
	PIhYwvVNkzvi5KyOIME4s1ZPKSqoWWIS8nNpDeElN1IREnj6se1URXL/NpO0XzuelYo0eZF4Soy
	LtXT0Fvsw9rX0EhbT+j3kzG9EeiIu/I88tl+jnz7TwxUg+SkBjKl/cGDQe5MB/JdeWATdnFGO5N
	ZHEumOZ9sF0hC+ZJNG2aXZHYb62IPcQSKFtdaYwJEAiqZGvXY6oNwkqzps9MWuce0PEEaHlmu85
	cXMZI7MWyFRNkUXOFydBsN20kyWxLyOqcWSsNso/70BJm73n25fcIISrcdDOkXl2BWQhJwZ8soj
	hgJGO6Jn0PC5hTTD6FJLl/4bB0CklU8zKa1AVCqFIKcWPT5zas2O5PkPqiWlwCqsOTXccA2P/cZ
	pV7cuYepIPaqf/rv1/AaxsJtDb27fEB3fCmK6MXkBygEwQ2Fud1oBB1n4ULWVyZYQA9ReU10EIJ
	hFshG1mMcXp51g4k5jaV0y1MD23biVPrw6L95Os7W2e7DIMtjDnu/Yobmu08B3Qx5PNoyOfhirH
	NS1gadCOxrWfwd5IKj1+5z8Bu7I9zWn336dCbYLLBcD7z8Ry9/srOcD8+xX519st528E5NQfXj/
	oCEkNhnqmCJiCYNgQGbxEzNvcsGSUFVDP47ivB5v00ZHcq8rCIqIdddI8sMc5/4p5NKc=
X-Received: by 2002:ac2:51d6:0:b0:5c5:7a60:92ae with SMTP id 2adb3069b0e04-5c5a3d2fc3fmr6467953e87.43.1798832810846;
        Fri, 01 Jan 2027 11:46:50 -0800 (PST)
Received: from laptop.tail250202.ts.net ([2a03:ec00:b98a:f004:775e:56ca:ded0:5997])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c7785fcf61sm634446e87.56.2027.01.01.11.46.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:46:49 -0800 (PST)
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
Subject: [RFC PATCH net-next 1/8] xsk: remove DMA requirement on xsk_pool
Date: Fri,  1 Jan 2027 21:45:31 +0200
Message-ID: <20270101194538.934666-2-janislacis06@gmail.com>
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

Software devices like tun access UMEM without any DMA mappings.
pool->dma_pages requirement prevents such devices from supporting AF_XDP
zerocopy mode.

Remove this check and leave DMA mapping to the driver.

Signed-off-by: Janis Edvarts Lacis <janislacis06@gmail.com>
---

Instead of having an exception for software devices, to me it seems like
having DMA setup is the driver's responsibility and this check is
redundant. But I may be missing something, if so - please let me know.

There also was a conversation about this on the 2024 thread but it was
left undecided. Link:
    https://lore.kernel.org/netdev/75b6f7686c03519a1aaeb461618070747890143b.camel@redhat.com/
---
 net/xdp/xsk_buff_pool.c | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/net/xdp/xsk_buff_pool.c b/net/xdp/xsk_buff_pool.c
index a1951582e5f7..36e5985f25a0 100644
--- a/net/xdp/xsk_buff_pool.c
+++ b/net/xdp/xsk_buff_pool.c
@@ -262,17 +262,10 @@ int xp_assign_dev(struct xsk_buff_pool *pool,
 	if (err)
 		goto err_unreg_pool;
 
-	if (!pool->dma_pages) {
-		WARN(1, "Driver did not DMA map zero-copy buffers");
-		err = -EINVAL;
-		goto err_unreg_xsk;
-	}
 	pool->umem->zc = true;
 	pool->xdp_zc_max_segs = netdev->xdp_zc_max_segs;
 	return 0;
 
-err_unreg_xsk:
-	xp_disable_drv_zc(pool);
 err_unreg_pool:
 	if (!force_zc)
 		err = 0; /* fallback to copy mode */
-- 
2.43.0

